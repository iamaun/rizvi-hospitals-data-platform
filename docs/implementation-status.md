# Implementation and evidence status

| Component | Available here | Evidence boundary |
| --- | --- | --- |
| ADF orchestration | Five pipeline definitions, four datasets, five linked services and four execution screenshots | Owner-supplied ADF Monitor captures show a successful master run, all four child calls and source-to-silver inner processing; matching Azure SQL audit rows show eight SUCCESS records; source/target reconciliation and incremental correctness still need before/after checks |
| Databricks processing | Six output-free notebooks and an ADF inner-pipeline run capture | Exported source plus successful Landing to Bronze and Bronze to Silver notebook activities; row-level results are not shown |
| STTM | Source-to-target workbook | Original workbook rebranded with provenance retained |
| Unity Catalog | Volume/table paths and setup guidance | Actual permissions and grants are workspace configuration, not proven by notebook paths |
| Metadata SQL | Reference DDL, configuration seeds and actual audit-log screenshot | Eight SUCCESS audit rows are filtered by the same master run ID as ADF Monitor and the delivered email; setup DDL remains a reconstructed reference |
| Synthetic data | Tiny deterministic fixture | New reproduction aid; not the owner's historical processed volume |
| Logic Apps | Caller, contract, instructions, designer screenshot and received HTML status email | Workflow structure and dynamic email receipt are shown; the email references the same master run ID; daily trigger and sanitized workflow export remain pending |
| Daily scheduling | Setup instructions | No trigger export in the source main tree |
| Dashboards and Genie | Query pack, layout, instructions, four dashboard screenshots and two Genie screenshots | All four dashboard pages, Genie Agent answer/chart and Genie ONE answer/chart are visible; workspace exports, generated SQL and reconciled counts remain to be added |
| Validation | Structural checker and cloud validation queries/scenarios | Local checks can run; cloud results must be recorded separately |

Thirteen screenshots supplied on 2 December 2026 are linked in the [evidence gallery](../screenshots/README.md). ADF Monitor, the Azure SQL audit query and the received email share master run ID `f22b54e4-83bf-4d3b-9060-1100236ee27b`. The consumption captures show displayed interfaces and outputs. They do not by themselves reconcile source/target counts, validate watermark behavior or prove generated SQL correctness. The consumption screenshots have not been linked to the visible master run ID.
