# Local verification

The repository checker was run during portfolio assembly on 2 December 2026 using Python 3. It passed checks for JSON parsing, ADF object references, notebook path targets, Python-cell syntax, removed notebook outputs, local documentation links, signed callback/token patterns and synthetic fixture counts and reference keys.

Reproduce with:

```bash
python scripts/validate_repository.py
```

These checks establish local repository consistency. They do not verify Azure credentials or permissions, T-SQL execution, Spark runtime behavior, ADF scheduling, email delivery or dashboard/Genie answers. Cloud scenarios and their acceptance criteria are documented separately in `README.md` in this folder.
