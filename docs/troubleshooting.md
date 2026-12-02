# Troubleshooting

| Symptom | Check |
| --- | --- |
| ADF notebook not found | Import folder and notebook names must match the updated `/Shared/rizvi-hospitals-data-platform/adb` paths |
| Volume permission or location conflict | Landing external location must not overlap managed table storage; verify execution identity and UC grants |
| Bronze has no new batch | Compare ADF landing folder timestamp with notebook widgets; check source path and copied files |
| PostgreSQL query fails | Configured source_table_name should contain the table only; this snapshot builds `PUBLIC.<table>` |
| MERGE multiple-match or wrong version | Check source/target key uniqueness; choose newest updates deterministically before merge |
| Green master but missing fresh data | Inspect audit rows by master run ID; Gold currently runs after upstream completion, including failure |
| Email contains fixed test text | Bind email fields to the Logic Apps trigger and Compose outputs; see the email setup guide |
| Email subject reports success incorrectly | Confirm SQL `Count` alias matches `firstRow.Count` and verify the supplied parent run ID |
| Calendar table missing | Run prepare_calendar; existing notebooks use the spelling `silver.calender` |
| No first-run data | Seed watermarks to the initial boundary and test first-create/empty-batch behavior |

If a signed Logic Apps callback was committed in the working ADF repository, regenerate the signature in Azure and remove exposed history as appropriate. Sanitizing this portfolio does not revoke an earlier exposed callback.
