# Implementation and evidence status

| Component | Available here | Evidence boundary |
| --- | --- | --- |
| ADF orchestration | Five pipeline definitions, four datasets, five linked services and four execution screenshots | Owner-supplied ADF Monitor captures show a successful master run, all four child calls and source-to-silver inner processing; audit counts and incremental correctness still need reconciliation |
| Databricks processing | Six output-free notebooks and an ADF inner-pipeline run capture | Exported source plus successful Landing to Bronze and Bronze to Silver notebook activities; row-level results are not shown |
| STTM | Source-to-target workbook | Original workbook rebranded with provenance retained |
| Unity Catalog | Volume/table paths and setup guidance | Actual permissions and grants are workspace configuration, not proven by notebook paths |
| Metadata SQL | Reference DDL and eight configuration seeds | Reconstructed to match consumed fields; not a live-database export |
| Synthetic data | Tiny deterministic fixture | New reproduction aid; not the owner's historical processed volume |
| Logic Apps | Caller, JSON contract, setup instructions and successful ADF Send Email pipeline call | Actual delivered message, dynamic HTML content, daily schedule and live workflow export still need separate evidence |
| Daily scheduling | Setup instructions | No trigger export in the source main tree |
| Dashboards and Genie | Query pack, layout, instructions and three owner-supplied screenshots | Dashboard executive overview, Genie Agent answer/chart and Genie ONE answer/chart are visible; workspace exports, generated SQL and reconciled counts remain to be added |
| Validation | Structural checker and cloud validation queries/scenarios | Local checks can run; cloud results must be recorded separately |

Seven screenshots supplied on 2 December 2026 are linked in the [evidence gallery](../screenshots/README.md). The ADF captures show successful execution, while the consumption captures show displayed interfaces and outputs. They do not by themselves reconcile source/target counts, validate watermark behavior or prove generated SQL correctness. The consumption screenshots have not been linked to the visible master run ID.
