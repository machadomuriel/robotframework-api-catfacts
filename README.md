# Robot Framework API – Cat Facts /breeds Endpoint

## Introduction

This project contains automated API tests for the **GET `/breeds`** endpoint of the public [Cat Facts API](https://catfact.ninja/), built using [Robot Framework](https://robotframework.org/).

The tests cover happy path scenarios, unhappy/edge-case scenarios, and API contract validation through JSON Schema.

---

## API Under Test

**Base URL:** `https://catfact.ninja`  
**Endpoint:** `GET /breeds`  
**Documentation:** [https://catfact.ninja/#/Breeds/getBreeds](https://catfact.ninja/#/Breeds/getBreeds)

The endpoint returns a paginated list of cat breeds. Each breed object contains:

| Field     | Type   | Description              |
|-----------|--------|--------------------------|
| `breed`   | string | Name of the breed        |
| `country` | string | Country of origin        |
| `origin`  | string | Origin type              |
| `coat`    | string | Coat type                |
| `pattern` | string | Coat pattern             |

---

## Test Cases

| ID     | Type         | Description                                                        |
|--------|--------------|--------------------------------------------------------------------|
| TC-001 | Happy Path   | GET /breeds with `limit=5` returns 5 well-formed breed objects     |
| TC-002 | Unhappy Path | GET /breeds with `limit=-1` returns an error 404                   |
| TC-003 | Unhappy Path | GET /breeds with `limit=abc` does not return breed data array      |
| TC-004 | Contract     | Full response matches the JSON Schema contract in `data/json_schema.json` |

---

## Project Architecture

```
robotframework-api-catfacts/
│
├── tests/
│   └── breeds/
│       ├── get_breeds_happy_path.robot     # TC-001 – happy path
│       ├── get_breeds_unhappy_path.robot   # TC-002 and TC-003 – unhappy paths
│       └── get_breeds_contract.robot       # TC-004 – contract test
│
├── resources/
│   └── breeds.resource                    # Reusable keywords for /breeds
│
├── common/
│   ├── constants.resource                 # Global variables and endpoints
│   └── hooks.resource                     # Suite setup / teardown keywords
│
├── data/
│   └── json_schema.json                   # JSON Schema contract for /breeds
│
├── libraries/
│   └── BreedValidator.py                  # Custom Python library
│
├── requirements.txt
├── .gitignore
└── README.md
```

### Folder Responsibilities

- **`tests/`** – Robot Framework test suites organised by endpoint and scenario type.
- **`resources/`** – Reusable keywords that encapsulate HTTP calls and assertions for the `/breeds` endpoint.
- **`common/`** – Shared infrastructure: constants (URLs, headers, test data) and suite hooks (setup/teardown).
- **`data/`** – JSON Schema file used as the API contract in the contract test.
- **`libraries/`** – Custom Python library extending Robot Framework with domain-specific keywords.

---

## Libraries Used

| Library | Purpose |
|---|---|
| [RequestsLibrary](https://github.com/bulkan/robotframework-requests) | HTTP calls to the API |
| [JSONLibrary](https://github.com/robotframework-thailand/robotframework-jsonlibrary) | JSON Schema validation |
| [Collections](https://robotframework.org/robotframework/latest/libraries/Collections.html) | Dictionary and list operations |
| `BreedValidator` (custom) | Validates required fields on all breed objects |

---

## Custom Library: BreedValidator

Located at `libraries/BreedValidator.py`.

Provides the keyword **`All Breeds Should Contain Required Fields`**, which:

1. Accepts the `data` list from the API response.
2. Iterates over every breed object.
3. Asserts that each object contains all required fields: `breed`, `country`, `origin`, `coat`, `pattern`.
4. Asserts that each field value is of type `string`.
5. Collects and reports all validation errors in a single failure message.

---

## Naming Conventions

| Element | Convention | Example |
|---|---|---|
| Files / Folders | `snake_case` | `get_breeds_happy_path.robot` |
| Test Cases | `PascalCase` or spaced | `TC-001 – Retrieve Breeds With A Valid Limit` |
| Keywords | `Title Case` | `Get Breeds With Limit` |
| Variables | `${UPPER_SNAKE_CASE}` | `${BASE_URL}`, `${VALID_LIMIT}` |

---

## Project Setup

### Prerequisites

- Python 3.9+

### Steps

1. Clone the repository and navigate to the project folder:
   ```bash
   git clone git@github.com:machadomuriel/robotframework-api-catfacts.git
   cd robotframework-api-catfacts
   ```

2. (Optional) Create and activate a virtual environment:
   ```bash
   python3 -m venv .venv
   source .venv/bin/activate      # Linux / macOS
   .venv\Scripts\activate         # Windows
   ```

3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

---

## Running the Tests

### Run all tests and save logs to the `log/` folder:
```bash
robot -d log .
```

### Run only a specific suite:
```bash
robot -d log tests/breeds/get_breeds_happy_path.robot
robot -d log tests/breeds/get_breeds_unhappy_path.robot
robot -d log tests/breeds/get_breeds_contract.robot
```

### Filter by tag:
```bash
robot -d log -i happy_path .
robot -d log -i unhappy_path .
robot -d log -i contract .
```

After execution, open `log/report.html` in a browser to view the full test report.

---

## Contact

For questions or suggestions, reach out via [LinkedIn](https://www.linkedin.com/in/murielmachado).
