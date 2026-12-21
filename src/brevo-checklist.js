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
  const post = (path, body) => fetch(BREVO_API + path, {
    method: "POST",
    headers: { "content-type": "application/json", "api-key": env.BREVO_API_KEY },
    redirect: "error",
    signal: AbortSignal.timeout(5000),
    body: JSON.stringify(body),
  });

  const consent = await post("/events", {
    event_name: "portfolio_checklist_consent",
    event_date: lead.received_at,
    identifiers: { email_id: lead.email },
    event_properties: { given: true, version: lead.consent.version, page: lead.consent.page },
  });
  if (!consent.ok) throw new Error("Brevo consent event was rejected");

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
  throw new Error("Brevo checklist email was rejected");
}
