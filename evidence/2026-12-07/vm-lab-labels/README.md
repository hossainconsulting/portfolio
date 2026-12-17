# Six VM lab status labels

7 December 2026, Australia/Sydney. Hemayet requested correcting the portfolio's two Active versus four Set up VM labels and deploying the update. Starting main: 4e9546c9d3d58e3ad4d0f0975af0e970963aaec3.

Changed only the Home lab section: all six cards now say Active lab; explanatory copy distinguishes an active practice workspace from live power state and completed delivery. Existing OS descriptions, project limitations and certification disclaimers preserved. The six established labs are salesforce-dev, paperclip-dev, agency-dev, rhce-dev, fde-dev and oscp-dev. User-requested status correction; no fresh VM availability or editor verification claimed. No VM settings, power state or files changed.

Validation: source assertion found six Active lab badges in the Home lab section. npm run check and staged whitespace check passed. The private companion prompt comparison remains skipped because its specification is absent. Existing five dependency advisories from the preceding release remain unresolved. No runtime/chat/Salesforce tests needed or performed for this copy change. Public content reviewed for private data; no screenshots or credentials included. Deployment and live results recorded after execution.

## Deployment verified

PR #46 merged at 5f19b395a3446aa5de5dcf3da5930ad2fcbb5220. Deployed clean main checkout with NODE_USE_SYSTEM_CA=1 and npx wrangler deploy, exit 0. Only /index.html changed among static assets. Cloudflare version f3210f69-b335-4de1-a7fb-48916f3b20b3.

Opened https://portfolio.hossainconsulting.com/#home-lab in the browser after deployment. Live DOM returns exactly six Active lab badges; visually inspected the section introduction and card styling. This verifies public content delivery, not VM runtime or editor state. No VM session was opened or altered. No fresh mobile or chat functional test performed for this text-only change.
