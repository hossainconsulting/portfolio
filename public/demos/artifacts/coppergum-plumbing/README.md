# Coppergum Plumbing — Salesforce sample

Demo project / fictional client: built for portfolio demonstration.

This is source for a reviewer to read. It is not a Salesforce org, and it was not deployed while this page was prepared. `npm run check` in the portfolio repository does not compile Apex.

Coppergum Plumbing is an invented Marrickville plumber. The sample creates **internal Tasks** for the record owner. It does not send email, SMS or callouts, and it has no scheduled Apex.

A private Developer Edition rehearsal of a similar internal-task pattern reported 11 passing tests on 8 December 2026. That rehearsal is not this package, sent nothing to a customer, and is not republished here (no org id, no username, no workspace URL).

If you deploy it, use your own scratch org or sandbox and an explicit target org. Do not point it at a production org. Suggested check, after you choose a target:

```bash
sf project deploy start --dry-run --source-dir force-app --target-org <your-sandbox-alias> --test-level RunSpecifiedTests --tests CG_ReminderServiceTest
```

The draft Flow `CG_Set_New_Due` is status **Draft**, so a deploy does not activate it. It sets a raw four-hour offset. It does not skip evenings, weekends or NSW public holidays.
