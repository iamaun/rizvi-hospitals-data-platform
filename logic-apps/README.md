# Run-status email with Azure Logic Apps

The ADF caller is included in `adf/pipeline/PL_SEND_EMAIL.json`. The [workflow designer screenshot](../screenshots/logic-app-workflow.webp) shows the HTTP trigger, Create HTML table, Compose and Gmail Send email (V2) actions. A [received status email](../screenshots/daily-status-email.webp) shows a dynamic HTML audit summary linked to the master run. This folder provides the matching request contract and reference designer instructions; a sanitized deployed JSON definition has not yet been supplied.

## Build the reference workflow

1. Use **When an HTTP request is received** and paste `request-schema.json` as the request body schema.
2. Add **Create HTML table**, with From set to `@triggerBody()?['status_table']`. Choose the columns you want to display from the audit records.
3. Add **Compose**, combining the header, the HTML table and the footer. See `expressions.txt` for the reference expression. Make sure the action names match before pasting expressions.
4. Add your connected email provider's send-email action. Bind recipient to `email_receipients`, subject to `subject`, and HTML body to the Compose output. Do not leave a fixed test body in the action.
5. Optionally return a Response after successful dispatch. Test using `sample-request.json`, then run the ADF notification pipeline with an actual parent run ID.

The spelling **`email_receipients`** is intentional compatibility with the ADF envelope. Changing it requires updating both sides.

## Schedule and callback handling

The master pipeline calls email after completion, including failure paths. Daily email requires a daily ADF trigger; the Logic App's HTTP trigger itself does not define a daily schedule. Use your intended timezone and execution time.

The callback URL contains an authentication signature. Store/resolve it securely in the deployed environment and keep it out of public commits and screenshots. A placeholder is used in this repository. Export a sanitized workflow from your own Logic App when available, removing connection identifiers and callback signatures.
