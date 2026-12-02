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
| Dashboards and Genie | Query pack, layout and example instructions | Owner reports completion; original workspace exports/screenshots still needed |
| Validation | Structural checker and cloud validation queries/scenarios | Local checks can run; cloud results must be recorded separately |

The owner's reported implementation includes dashboards, Genie Agents and Genie ONE. Their absence as exports does not establish that they were not built; it limits what a reader can verify from GitHub today.
