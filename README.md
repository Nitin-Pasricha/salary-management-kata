# Incubyte Salary Management Kata

A Rails API-only application for managing employees, calculating salary deductions, and providing salary metrics.

## Setup

### Prerequisites

- Ruby 3.2.0
- Bundler

### Installation

```bash
bundle install
rails db:create db:migrate
```

### Running the Server

```bash
rails server
```

### Running the Test Suite

```bash
bundle exec rspec
```

## API Endpoints

### 1. Employee CRUD

| Method | Endpoint             | Description             |
|--------|----------------------|-------------------------|
| POST   | `/employees`         | Create a new employee   |
| GET    | `/employees`         | List all employees      |
| GET    | `/employees/:id`     | Get employee by ID      |
| PUT    | `/employees/:id`     | Update employee by ID   |
| DELETE | `/employees/:id`     | Delete employee by ID   |

**Request body (POST/PUT):**

```json
{
  "employee": {
    "full_name": "Nitin Pasricha",
    "job_title": "Software Engineer",
    "country": "India",
    "salary": 100000
  }
}
```

`country` and `job_title` are normalized to lowercase before saving for consistent querying. Salary must be a non-negative number.

### 2. Salary Calculation

**POST** `/salary_calculations`

Calculates net salary after TDS deductions for a given employee.

```json
{
  "employee_id": 1,
  "gross_salary": 100000
}
```

`gross_salary` is optional — if omitted, the employee's stored salary is used.

**Deduction rules:**

| Country       | TDS Rate |
|---------------|----------|
| India         | 10%      |
| United States | 12%      |
| All others    | 0%       |

**Response:**

```json
{
  "employee_id": 1,
  "country": "india",
  "gross": 100000.0,
  "tds": 10000.0,
  "net": 90000.0
}
```

### 3. Salary Metrics

**GET** `/salary_metrics`

Accepts `country` or `job_title` as a query parameter.

**By country** — returns min, max, and average salary:

```
GET /salary_metrics?country=india
```

```json
{
  "country": "india",
  "min": 80000.0,
  "max": 120000.0,
  "avg": 100000.0
}
```

**By job title** — returns average salary across all countries:

```
GET /salary_metrics?job_title=software engineer
```

```json
{
  "job_title": "software engineer",
  "avg": 116666.67
}
```

Returns 422 if neither parameter is provided.

## Design Decisions

- **Service objects** (`SalaryCalculator`, `SalaryMetrics`) keep business logic out of models and controllers, following the single responsibility principle. `SalaryCalculator` uses instance methods because it holds state (country + gross salary) shared across methods. `SalaryMetrics` uses class methods since each query is stateless and self-contained.
- **Lowercase normalization** via a `before_save` callback on the `Employee` model ensures consistent lookups for `country` and `job_title` without requiring case-insensitive queries.
- **SQLite** is used for persistence as specified in the exercise requirements.
- **Separate controllers** for salary calculations and salary metrics maintain clear separation of concerns.

## Test Structure

Tests follow TDD (red-green-refactor) and the commit history reflects this workflow.

```
spec/
  models/
    employee_spec.rb        # Model existence, persistence, validations
  services/
    salary_calculator_spec.rb  # TDS deductions by country, fallback to stored salary
    salary_metrics_spec.rb     # Min/max/avg by country, avg by job title
  requests/
    employees_spec.rb          # Full CRUD API contract
    salary_calculations_spec.rb # Calculation endpoint with edge cases
    salary_metrics_spec.rb     # Metrics endpoint with edge cases
```

## Future Improvements

- Pagination for `GET /employees` index endpoint
- Combined country + job_title filtering on the metrics endpoint
- Database-level constraints mirroring model validations
- Extended normalized database schema — an initial design was explored with separate tables for `address` (area, city, state, country, pincode), `ctc` (basic, hra, gross), and `salary` (basic, hra, gross, net, paid_on, month, year) linked to `employee` via foreign keys. This was simplified to a flat `employees` table for the kata scope, but the richer schema would support payroll history, address management, and salary breakdowns in a production system

## Implementation Details

### My Contributions

- **Architecture and design decisions**: Chose service objects over model-level business logic to maintain single responsibility. Designed the salary metrics endpoint as a single `GET /salary_metrics` with composable query params (`country`, `job_title`) instead of separate routes. Decided on lowercase normalization for consistent querying.
- **TDD discipline**: Drove the entire development through strict red-green-refactor cycles with incremental commits at each step. Each test was reviewed and adjusted for correctness before proceeding.
- **Edge case thinking**: Identified and handled cases like missing params (400/422), negative salary validation, invalid gross_salary datatype, BigDecimal serialization inconsistencies, and the cascading impact of lowercase normalization on existing tests and TDS lookup keys.
- **API contract design**: Made deliberate choices on HTTP status codes, response shapes, and error messages for a consistent developer experience across all endpoints.

### AI Usage

Built using **Cursor IDE with Claude**. AI assisted with:

- Drafting boilerplate (test structure, controller scaffolding)
- Diagnosing test failures and suggesting fixes

All code was reviewed and validated through passing tests before committing.
