# Azure Data Factory

The native ADF object folders are preserved beneath `adf/`. If this repository is connected to ADF Git integration, select **`/adf` as the root folder**. This repository is primarily a portfolio snapshot; changing an existing factory's Git configuration is not required to view it.

| Pipeline | Responsibility |
| --- | --- |
| PL_MASTER | Starts PostgreSQL and CSV processing, then Gold and email |
| PL_SOURCE_TO_SILVER_MAIN | Reads active configurations and loops over source tables |
| PL_SourcetoSilverInner | Reads watermarks, copies data, runs Bronze/Silver notebooks and updates audit/state |
| PL_SILVER_TO_GOLD | Reads Gold configurations, executes corresponding notebooks and audits results |
| PL_SEND_EMAIL | Reads run audit status, assembles the email payload and calls Logic Apps |

There are four datasets and five linked services. Factory parameters include `email_recipient`, `env` and `logic_apps_url`.

## Configure before publishing

Replace `YOUR_*` placeholders in linked services with your own resource values. Supply the metadata SQL user and database and PostgreSQL host/user/database. Create Key Vault secrets named `adb-token`, `metadata-db-password` and `postgres-password` and grant ADF access. Configure managed identity storage permissions and Databricks compute access.

Do not commit a signed callback URL. Resolve the Logic Apps URL from a secure deployment setting or Key Vault at runtime. The public factory parameter intentionally points to `example.invalid`; `PL_SEND_EMAIL` reads the global parameter rather than duplicating it inline. Its Web activity uses secure input/output. Replace the placeholder in the deployed environment only, and avoid saving the live value back into public Git.

The snapshot has no daily trigger export. Configure the schedule in ADF using the intended timezone, then export a sanitized trigger if you want to version it. For overlapping runs, coordinate watermark state before scheduling concurrency.

Read the [walkthrough](../docs/pipeline-walkthrough.md) and [limitations](../docs/limitations.md) before running.
