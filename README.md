# Automation Test Demo — Swag Labs

[![Robot Framework](https://img.shields.io/badge/Robot%20Framework-7.x-00C1A2?logo=robotframework&logoColor=white)](https://robotframework.org/)
[![Selenium](https://img.shields.io/badge/Selenium-WebDriver-43B02A?logo=selenium&logoColor=white)](https://www.selenium.dev/)
[![Python](https://img.shields.io/badge/Python-3.8%2B-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Tests](https://img.shields.io/badge/Tests-9%20passing-brightgreen)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

End-to-end **UI test automation** for the [Swag Labs](https://www.saucedemo.com/) e-commerce demo, built with **Robot Framework** + **SeleniumLibrary** + **Python**. Implements the **Page Object pattern** by separating Test Cases, Reusable Keywords, and Variables — the same structure used in production QA at most companies.

> **Author:** Sarawut Kongsuchart
> **Stack:** Robot Framework · SeleniumLibrary · Python 3 · Chrome WebDriver
> **Status:** v1.0 — all 9 test cases passing

---

## What's tested

| # | Test Case | Coverage |
|---|---|---|
| 1 | **Login Test** | Successful login with `standard_user` / `secret_sauce`, verify Swag Labs page title |
| 2 | **Logout Test** | Logout via side menu, verify return to login page |
| 3 | **Add To Cart Test** | Add 6 products to cart, verify cart icon is interactive |
| 4 | **Verify Cart Count Test** | Add items, verify cart badge displays correct count |
| 5 | **Buy Test** | Full checkout flow with shipping form, verify "Thank you" confirmation |
| 6 | **Dropdown Sort Test** | Sort products by Price (Low → High), capture screenshot evidence |
| 7 | **Verify Price Total Test** | Validates **Item Total + Tax = Total** via regex-extracted floats |
| 8 | **Contact Test** | Multi-window handling — clicks Twitter / Facebook / LinkedIn icons, switches tabs, verifies destination URLs |

**9 test cases · 100% pass rate**

## Architecture (Page Object Pattern)

The project is **modular** — separating Test Cases from the underlying implementation. This makes tests easy to read, maintain, and extend.

```
tests/
├── Test_Suite.robot       ← Test Cases (high-level "what" to test)
├── Testcase_Sauce.robot   ← Reusable Keywords (the "how")
└── VRB.robot              ← Page Variables (selectors, URLs, button locators)
```

| File | Role | Example |
|---|---|---|
| **Test_Suite.robot** | Calls keywords | `Login Web` → `Add Order To Cart` → `Verify Cart` |
| **Testcase_Sauce.robot** | Implements keywords | Builds the Chrome driver, fills fields, asserts |
| **VRB.robot** | Stores locators | `${Login_Button}    id=login-button` |

**Why this matters:** If Swag Labs changes a button's `id`, you only update **one line in VRB.robot** — not every test. This is exactly how QA teams structure real automation projects.

## Techniques used

- **Page Object pattern** — separated concerns across 3 files
- **Data-driven testing** — parameterized checkout (First Name, Last Name, Postal Code)
- **Dynamic assertion** — regex extraction of prices, arithmetic verification (`Item + Tax = Total`)
- **Multi-window automation** — switching between main app and external social media tabs
- **Custom Chrome options** — suppress password-save popups, disable leak detection
- **Screenshot evidence** — every critical test captures a PNG for the report
- **HTML report generation** — Robot Framework auto-creates `log.html` and `report.html`

## Sample evidence

A few screenshots auto-captured during test runs (see `screenshots/` folder):

| Screenshot | Test |
|---|---|
| `cart_count_3.png` | Cart badge showing 3 items |
| `price_total.png` | Price calculation verification |
| `order_complete.png` | Checkout confirmation page |
| `sort_lohi.png` / `sort_hilo.png` | Product sort order |
| `twitter.png` / `facebook.png` / `linkedin.png` | Social media tab handoffs |

The complete run report is committed in `results/report.html` — open it in a browser to see the full test execution log with timings, screenshots, and pass/fail details.

## Tech stack

| Layer | Tool |
|---|---|
| Test framework | **Robot Framework** 7.x |
| Browser automation | **SeleniumLibrary** (Selenium WebDriver 4) |
| Browser | **Google Chrome** + ChromeDriver |
| Language | **Python** 3.8+ |
| Reporting | Robot Framework HTML reports |

## How to run

### 1. Prerequisites

```bash
# Python 3.8 or later
python3 --version

# pip
pip3 --version
```

### 2. Install dependencies

```bash
pip install robotframework
pip install robotframework-seleniumlibrary
pip install selenium
```

### 3. Make sure ChromeDriver is available

```bash
# Option A: Selenium Manager will auto-download (Selenium 4.6+)
# Option B: Install manually and add to PATH
```

### 4. Run the test suite

```bash
# From the repository root
cd tests

robot Test_Suite.robot
```

This will:
- Open Chrome
- Navigate to https://www.saucedemo.com/
- Execute all 9 test cases in sequence
- Generate `log.html`, `report.html`, `output.xml` in the current directory
- Save screenshots for any test that uses `Capture Page Screenshot`

### 5. View results

Open `report.html` in a browser for the full test report:
- Pass/fail counter
- Execution time per test
- Inline screenshots
- Detailed keyword trace for any failures

## Repository structure

```
automation-test-demo/
├── ChromeOptions.py            # Python helper for Chrome configuration
├── tests/                      # Test source code
│   ├── Test_Suite.robot        # Test case definitions
│   ├── Testcase_Sauce.robot    # Reusable keywords (Login Web, Add Order, etc.)
│   └── VRB.robot               # Locators and variables
├── screenshots/                # Auto-captured PNGs from test runs
│   ├── cart_count_3.png
│   ├── price_total.png
│   ├── order_complete.png
│   └── ...
├── results/                    # Robot Framework execution reports (committed as evidence)
│   ├── report.html             # Summary report
│   ├── log.html                # Detailed execution log
│   └── output.xml              # Machine-readable results
└── README.md                   # You are here
```

## What this project demonstrates

For a **Junior QA / Automation Tester** role, this project shows that the author can:

- Translate user journeys into automated test cases
- Apply the **Page Object pattern** for maintainable test code
- Use Selenium WebDriver with a higher-level framework (Robot Framework)
- Handle real-world challenges: multi-window flows, dynamic data, regex parsing
- Capture and organize evidence (screenshots + HTML reports)
- Configure browser options for clean, repeatable runs
- Document a test project professionally

## Related portfolio projects

This is part of a 3-repo QA portfolio:

- 🤖 **[automation-test-demo](https://github.com/SarawutTT45/automation-test-demo)** (this repo) — UI Automation with Selenium + Robot Framework
- 🔌 **[jsonplaceholder-api-testing](https://github.com/SarawutTT45/jsonplaceholder-api-testing)** — API Testing with Postman + Newman
- 📋 **[orangehrm-manual-testing](https://github.com/SarawutTT45/orangehrm-manual-testing)** — Manual Testing artifacts (Test Plan + 54 Test Cases + Bug Reports)

## License

MIT — see [LICENSE](LICENSE) file.

---

**Contact:** teamsarawut45@gmail.com · [GitHub @SarawutTT45](https://github.com/SarawutTT45)
