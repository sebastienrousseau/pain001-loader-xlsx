<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->

# Migration guide

This guide covers migrating Excel-based payment export workflows to
`pain001-loader-xlsx` and upgrading across `0.0.x` suite releases.

## Migrating from manual Excel-to-CSV export

Manual "Save As CSV" steps in spreadsheet software routinely strip leading
zeros from numeric account identifiers, convert long IBAN digits into
scientific notation, or reformat ISO-8601 execution dates according to the
operator's desktop locale. Moving directly to `pain001-loader-xlsx` eliminates
the intermediate CSV export:

1. **Install the plugin alongside `pain001`:**

   ```bash
   python -m pip install pain001 pain001-loader-xlsx
   ```

2. **Format identifier and date columns as Text at source:**

   - `debtor_account_IBAN`, `creditor_account_IBAN`, `charge_account_IBAN` and
     BIC columns must hold text values. Numeric IBAN cells are refused with
     column-specific guidance so silent truncation never reaches XML output.
   - Execution dates (`date`, `requested_execution_date`) must be ISO-8601 text
     strings rather than Excel serial date objects.

3. **Pass the `.xlsx` or `.xlsm` path directly to `pain001`:**

   ```bash
   pain001 -t pain.001.001.03 -d payments.xlsx -o output
   ```

## Migrating from raw `openpyxl` or `pandas.read_excel` scripts

Custom scripts reading payment sheets with `pandas.read_excel` or default
`openpyxl.load_workbook` coerce numeric-looking strings by default and leave
OOXML `_xHHHH_` escape sequences undecoded. `XlsxLoader`:

- Opens workbooks with `read_only=True, data_only=True` (never evaluating
  formulas or VBA macros, and always closing handles on error).
- Decodes OOXML `_xHHHH_` escapes and rejects control characters that XML 1.0
  cannot represent, naming the column, row and code point.
- Supports bounded-memory chunked iteration via
  `XlsxLoader().load_streaming(path, chunk_size=1000)`.

## Release-to-release upgrades (`0.0.x`)

`pain001-loader-xlsx` versions advance in `0.0.1` lockstep with `pain001`:

- Upgrade `pain001-loader-xlsx` and `pain001` together.
- Any change to cell coercion guards, OOXML escape decoding or `LoaderResult`
  behaviour is recorded as a breaking change in
  [`CHANGELOG.md`](../CHANGELOG.md).
