"""Check published wiring, notebook hygiene, local links and synthetic fixtures.

Uses only Python's standard library. Does not execute Azure or Spark workloads.
"""
from pathlib import Path
import ast
import csv
import json
import re
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
errors = []
checks = 0


def check(condition, message):
    global checks
    checks += 1
    if not condition:
        errors.append(message)


def walk(value):
    if isinstance(value, dict):
        yield value
        for item in value.values():
            yield from walk(item)
    elif isinstance(value, list):
        for item in value:
            yield from walk(item)


json_objects = {}
for path in sorted(ROOT.rglob('*.json')):
    try:
        json_objects[path] = json.loads(path.read_text())
        check(True, str(path))
    except Exception as exc:
        check(False, f'{path.relative_to(ROOT)}: invalid JSON: {exc}')

for path in sorted((ROOT / 'adb').glob('*.ipynb')):
    notebook = json.loads(path.read_text())
    for index, cell in enumerate(notebook['cells']):
        if cell['cell_type'] != 'code':
            continue
        check(not cell.get('outputs'), f'{path.name}: cell {index} has saved outputs')
        check(cell.get('execution_count') is None, f'{path.name}: saved execution count')
        source = ''.join(cell['source'])
        language = notebook.get('metadata', {}).get('language_info', {}).get('name')
        if language == 'python' and source.strip() and not source.lstrip().startswith('%'):
            try:
                ast.parse(source)
                check(True, str(path))
            except SyntaxError as exc:
                check(False, f'{path.name}: cell {index} Python syntax: {exc}')
check(len(list((ROOT / 'adb').glob('*.ipynb'))) == 6, 'Expected six consolidated notebooks')

adf_objects = {}
for path, obj in json_objects.items():
    if path.parent.parent == ROOT / 'adf':
        adf_objects[(path.parent.name, obj.get('name'))] = obj
ref_types = {'PipelineReference':'pipeline', 'DatasetReference':'dataset',
             'LinkedServiceReference':'linkedService'}
for path, obj in json_objects.items():
    if ROOT / 'adf' not in path.parents:
        continue
    for node in walk(obj):
        if node.get('type') in ref_types and 'referenceName' in node:
            key = (ref_types[node['type']], node['referenceName'])
            check(key in adf_objects, f'{path.name}: unresolved ADF reference {key}')
        if 'notebookPath' in node:
            target = node['notebookPath']
            target = target.get('value') if isinstance(target, dict) else target
            if '@{item().gold_table_name}' in target:
                for name in ('patient_360','hospital_daily_summary','lab_test_trends'):
                    check((ROOT/'adb'/f'gold_{name}.ipynb').is_file(), f'Missing Gold notebook {name}')
            else:
                check((ROOT/'adb'/(target.rsplit('/',1)[-1]+'.ipynb')).is_file(),
                      f'{path.name}: missing notebook target {target}')

for path in ROOT.rglob('*'):
    if not path.is_file() or '.git' in path.parts or path.suffix.lower() in {'.xlsx', '.webp', '.png', '.jpg', '.jpeg'}:
        continue
    text = path.read_text()
    check(not re.search(r'[?&]sig=[A-Za-z0-9_%+/-]{8,}', text),
          f'{path.relative_to(ROOT)}: signed callback value detected')
    check(not re.search(r'\bdapi[a-f0-9]{20,}\b', text),
          f'{path.relative_to(ROOT)}: possible Databricks token')
    if path.suffix == '.md':
        for link in re.findall(r'\]\(([^)]+)\)', text):
            if re.match(r'^[a-z]+:',link) or link.startswith('#'):
                continue
            local = link.split('#',1)[0]
            check((path.parent/local).exists(), f'{path.relative_to(ROOT)}: broken link {link}')

tables = {}
expected = {'hospitals':2,'doctors':2,'patients':3,'insurance_providers':2,'lab_results':4}
keys = {'hospitals':'hospital_id','doctors':'doctor_id','patients':'patient_id',
        'insurance_providers':'insurance_provider_id','lab_results':'lab_result_id'}
for name, count in expected.items():
    with (ROOT/'data'/'sample'/f'{name}.csv').open(newline='') as handle:
        tables[name] = list(csv.DictReader(handle))
    rows = tables[name]
    check(len(rows)==count, f'{name}: unexpected synthetic fixture row count')
    check(len({r[keys[name]] for r in rows})==len(rows), f'{name}: duplicate fixture key')
for row in tables['lab_results']:
    for field, parent in [('patient_id','patients'),('doctor_id','doctors'),('hospital_id','hospitals')]:
        check(row[field] in {r[field] for r in tables[parent]}, f'Fixture orphan: {field}')
for row in tables['patients']:
    check(row['registered_hospital_id'] in {r['hospital_id'] for r in tables['hospitals']}, 'Patient hospital missing')
    check(row['insurance_provider_id'] in {r['insurance_provider_id'] for r in tables['insurance_providers']}, 'Patient insurer missing')
ET.parse(ROOT/'docs'/'architecture.svg')
check(True,'SVG parsed')
if errors:
    print('\n'.join('FAIL: '+error for error in errors))
    print(f'{len(errors)} failure(s) across {checks} checks')
    sys.exit(1)
print(f'PASS: {checks} structural, hygiene, reference and fixture checks')
print('No Azure, Spark, database or email execution was performed.')
