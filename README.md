# Bank of England GBP Foreign Exchange Spot Rates

This macro fetches British Pound Sterling (GBP) foreign exchange spot rates from the [Bank of England (BoE) Statistical Interactive Database](https://www.bankofengland.co.uk/boeapps/database/) for a specified period, rate type, and list of currencies.

![Macro Process](Resources/Macro.png)

## Table of Contents <!-- omit in toc -->

1. [Installation](#installation)
2. [Usage](#usage)
   1. [Configuration](#configuration)
   2. [Output](#output)
   3. [Example](#example)
3. [Notes](#notes)
4. [Dependencies](#dependencies)

## Installation

1. Download the latest `.yxi` package from the [Releases](https://github.com/akaizoku/alteryx-boe-fx-rates/releases) page.
2. Double-click the `.yxi` file to open it with **Alteryx Designer Desktop** and follow the installer prompts.
3. Once installed, the **BoE Spot Rates** tool appears in the **Connectors** tool category.

![Macro Installation](Resources/Installation.png)

## Usage

### Configuration

- **Inputs**: None — this macro acts as a standalone connector that queries the public Bank of England database directly.
- **Prerequisites**: Outbound HTTPS access to `www.bankofengland.co.uk`.

Configure the macro under the **Parameters** tab:

| Parameter | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| **Latest (daily)** | Radio button | `True` | Fetches the most recent published UK working-day spot rates across all active currencies (or the selected subset). |
| **Specific period** | Radio button | `False` | Fetches historical rates between **Start date** and **End date** (earliest supported date: `1975-01-02`). |
| **Start date** | Date | `2026-11-01` | Inclusive start date when **Specific period** is selected. Must be on or after `1975-01-02` and on or before today. |
| **End date** | Date | `2026-11-30` | Inclusive end date when **Specific period** is selected. Must be on or after **Start date**. |
| **Rate type** | Drop-down | `Daily` | Aggregation series to retrieve in **Specific period** mode: `Daily`, `Month average`, `End month`, `Quarterly average`, `End quarter`, `Annual average`, or `End year`. |
| **Select specific currencies** | Check box | `False` | When unchecked, returns all currencies with published rates for the requested period. When checked, filters to the currencies chosen in **Select currencies**. |
| **Select currencies** | Multi-select list box | `EUR`, `USD` | Currencies to include when **Select specific currencies** is checked (15 active currencies plus 11 historical pre-Euro currencies). |
| **Add GBP entry** | Check box | `False` | Adds a dedicated `1:1` `GBP` row for each returned date to facilitate multi-currency lookups. |

![Macro Configuration](Resources/Configuration.png)

Supported currencies:

- **Active currencies (15)**:
  - Australian Dollar (`AUD`)
  - Canadian Dollar (`CAD`)
  - Swiss Franc (`CHF`)
  - Danish Krone (`DKK`)
  - Euro (`EUR`)
  - Hong Kong Dollar (`HKD`)
  - Japanese Yen (`JPY`)
  - Norwegian Krone (`NOK`)
  - New Zealand Dollar (`NZD`)
  - Saudi Riyal (`SAR`)
  - Swedish Krona (`SEK`)
  - Singapore Dollar (`SGD`)
  - Taiwan Dollar (`TWD`)
  - United States Dollar (`USD`)
  - South African Rand (`ZAR`)
- **Historical pre-Euro currencies (11)**:
  - Austrian Schilling (`ATS`)
  - Belgian Franc (`BEF`)
  - Deutschemark (`DEM`)
  - Spanish Peseta (`ESP`)
  - Finnish Markka (`FIM`)
  - French Franc (`FRF`)
  - Greek Drachma (`GRD`)
  - Irish Punt (`IEP`)
  - Italian Lira (`ITL`)
  - Netherlands Guilder (`NLG`)
  - Portuguese Escudo (`PTE`)

### Output

The macro outputs a tidy table sorted chronologically by `Date` and alphabetically by `Currency`:

| Column | Type | Description |
| :--- | :--- | :--- |
| `Date` | `Date` | Date of the exchange rate observation (ISO 8601). |
| `Currency` | `String (3)` | ISO 4217 3-letter currency code (for example, `EUR`, `USD`, `GBP`). |
| `Rate` | `Double` | Exchange rate of the currency against 1 British Pound Sterling (`GBP`). |

### Example

After installing the `.yxi`, open the bundled sample workflow from Alteryx Designer:

**Help > Sample Workflows > Macros > `BoE Spot Rates Example Workflow`**

The sample workflow fetches the latest Bank of England spot rates (with the `1:1` `GBP` entry enabled) and joins them against a sample multi-currency invoice table to convert each invoice into `GBP`.

![Macro Example](Resources/Example.png)

## Notes

1. The macro relies on public data from the [Bank of England Statistical Interactive Database](https://www.bankofengland.co.uk/boeapps/database/) and is free to use.
2. Daily spot exchange rates are published on UK working days (usually around 16:00 UK time). In **Latest (daily)** mode, the macro queries a rolling 14-day window and returns the most recent published business day so it works reliably over weekends and bank holidays.

## Dependencies

- **Runtime**: None — uses native Alteryx Designer Desktop tools only (zero external macro dependencies).
- **Packaging**: [PSAYX](https://www.powershellgallery.com/packages/PSAYX) PowerShell module (PowerShell 7 / `pwsh`) to rebuild the `.yxi` installer via `Resources/Build-YXI.ps1`.
