# Genie answer checks

Use the untouched reference fixture only. These are **expected fixture results**, not a transcript of cloud or Genie execution.

| Question | Expected answer |
| --- | --- |
| How many patients are there? | 3 |
| Which state has the most patients? | West Bengal, 2 |
| How many laboratory tests are recorded? | 4 |
| Which hospital has the most tests? | Demo Hospital East, 3 |
| How many abnormal and critical results are recorded? | 1 abnormal and 1 critical; they are separate statuses |
| What is the January Glucose abnormal rate? | 50% |
| What is the February Glucose abnormal rate? | 0%; the critical result is counted separately |

For each answer, retain the generated SQL, compare it with a direct SQL result and record whether the answer respected the intended grain. Do not use these sample numbers as measured full-project volume.
