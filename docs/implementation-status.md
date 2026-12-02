# Implementation and evidence status

| Component | Available here | Evidence boundary |
| --- | --- | --- |
| ADF orchestration | Five pipeline definitions, four datasets, five linked services | Static configuration inspected; no cloud run performed during assembly |
| Databricks processing | Six output-free notebooks | Actual working-repository exports, renamed for portfolio navigation |
| STTM | Source-to-target workbook | Original workbook rebranded with provenance retained |
| Unity Catalog | Volume/table paths and setup guidance | Actual permissions and grants are workspace configuration, not proven by notebook paths |
| Metadata SQL | Reference DDL and eight configuration seeds | Reconstructed to match consumed fields; not a live-database export |
| Synthetic data | Tiny deterministic fixture | New reproduction aid; not the owner's historical processed volume |
| Logic Apps | Caller, JSON contract and setup instructions | Owner reports daily email; live Logic App export and email screenshot still needed |
| Daily scheduling | Setup instructions | No trigger export in the source main tree |
| Dashboards and Genie | Query pack, layout, instructions and three owner-supplied screenshots | Dashboard executive overview, Genie Agent answer/chart and Genie ONE answer/chart are visible; workspace exports, generated SQL and reconciled counts remain to be added |
| Validation | Structural checker and cloud validation queries/scenarios | Local checks can run; cloud results must be recorded separately |

The three consumption screenshots were supplied on 2 December 2026 and are linked in the [evidence gallery](../screenshots/README.md). They show the interfaces and displayed outputs; they do not independently establish end-to-end ingestion success or correctness of generated SQL.
