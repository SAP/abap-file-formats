# Output Management Email Template File Format

## Object Type Information

Object Type | Description | Group
:--- | :--- | :---
SMTG  | Output Management Email Template | Others

## File Structure

File | Cardinality | Definition | Schema | Example
:--- | :--- | :--- | :--- | :---
`<name>.smtg.json` | 1 | [`zif_aff_smtg_v2.intf.abap`](./type/zif_aff_smtg_v2.intf.abap) | [`smtg-v2.json`](./smtg-v2.json) | [`multi_file_support_template.smtg.json`](./examples/multi_file_support_template.smtg.json)
`<name>.smtg.<lang>.html` | 0...n | | - | [`multi_file_support_template.smtg.en.html`](./examples/multi_file_support_template.smtg.en.html)
`<name>.smtg.<lang>.txt` | 0...n | | - | [`multi_file_support_template.smtg.en.txt`](./examples/multi_file_support_template.smtg.en.txt)

### Previous Versions

#### v1

File | Cardinality | Definition | Schema | Example
:--- | :--- | :--- | :--- | :---
`<name>.smtg.json` | 1 | [`zif_aff_smtg_v1.intf.abap`](./type/zif_aff_smtg_v1.intf.abap) | [`smtg-v1.json`](./smtg-v1.json)
