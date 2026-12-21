const BREVO_API = "https://api.brevo.com/v3";
const CHECKLIST_PDF = "https://portfolio.hossainconsulting.com/downloads/enquiry-leak-checklist.pdf";

async function deliveryKey(email, version) {
  const input = new TextEncoder().encode(JSON.stringify(["portfolio-checklist", version, email]));
  const bytes = new Uint8Array(await crypto.subtle.digest("SHA-256", input)).slice(0, 16);
  bytes[6] = (bytes[6] & 0x0f) | 0x80;
  bytes[8] = (bytes[8] & 0x3f) | 0x80;
  const hex = Array.from(bytes, (byte) => byte.toString(16).padStart(2, "0")).join("");
  return [hex.slice(0, 8), hex.slice(8, 12), hex.slice(12, 16), hex.slice(16, 20), hex.slice(20)].join("-");
}

export async function deliverBrevoChecklist(lead, env) {
  const apiKey = env.BREVO_API_KEY.trim();
  if (!/^xkeysib-[A-Za-z0-9_-]+$/.test(apiKey)) throw new Error("Brevo API credential format invalid");
  const post = async (path, body) => {
    const controller = new AbortController();
    const timeout = setTimeout(() => controller.abort(), 5000);
    try {
      const options = {
        method: "POST",
        headers: { "content-type": "application/json", "api-key": apiKey },
        redirect: "manual",
        signal: controller.signal,
        body: JSON.stringify(body),
      };
      const url = new URL(BREVO_API + path);
      const response = await fetch(url, options);
      if (response.status < 300 || response.status >= 400) return response;
      const location = response.headers.get("location");
      const target = location ? new URL(location, url) : null;
      if (!target || target.origin !== url.origin || target.username || target.password) {
        console.error("Brevo redirect blocked: destination is not the original HTTPS origin");
        return response;
      }
      return await fetch(target, options);
    } catch (err) {
      const stage = path === "/events" ? "consent event" : "checklist email";
      const kind = controller.signal.aborted ? "timeout" : /redirect/i.test(err?.message ?? "") ? "redirect" : /header/i.test(err?.message ?? "") ? "header" : err instanceof TypeError ? "type" : "other";
      throw new Error("Brevo " + stage + " transport failed: " + kind);
    } finally {
      clearTimeout(timeout);
    }
  };

  const consent = await post("/events", {
    event_name: "portfolio_checklist_consent",
    event_date: lead.received_at,
    identifiers: { email_id: lead.email },
    event_properties: { given: true, version: lead.consent.version, page: lead.consent.page },
  });
  if (!consent.ok) throw new Error("Brevo consent event was rejected: HTTP " + consent.status);

  const key = await deliveryKey(lead.email, lead.consent.version);
  const send = () => post("/smtp/email", {
    sender: { name: "Hossain Consulting", email: env.CONTACT_EMAIL },
    subject: "Your enquiry-leak checklist",
    textContent: "Here is the checklist you requested: " + CHECKLIST_PDF +
      "\n\nHossain Consulting, Sydney NSW. Unsubscribe: https://hossainconsulting.com/unsubscribe",
    headers: { idempotencyKey: key },
    messageVersions: [{ to: [{ email: lead.email }] }],
  });
  let message;
  try {
    message = await send();
  } catch {
    message = await send();
  }
  if (message.status >= 500) {
    message = await send();
  }
  if (message.ok) return;
  const error = await message.json().catch(() => null);
  if (error?.code === "duplicate_parameter" && /idempotency/i.test(error.message ?? "")) return;
  throw new Error("Brevo checklist email was rejected: HTTP " + message.status);
}
