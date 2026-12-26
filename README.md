# Experience Tracker

A simple expense tracking web app built with Spring Boot, JSP and PostgreSQL. Users register, log in and manage their own expenses. Authentication is handled by Spring Security with a custom login page.

## Features

- User registration and login
- Add, view, update and delete expenses
- Users can update or delete only their own expenses
- BCrypt password hashing
- CSRF protection on all POST forms
- Session based authentication

## Tech Stack

| Layer | Technology |
|---|---|
| Language | Java 17 |
| Framework | Spring Boot 3.5.4 (Web MVC, Data JPA, Security) |
| View | JSP |
| Database | PostgreSQL |
| Build | Maven |
| Other | Lombok, DevTools |

## Architecture

```mermaid
flowchart TD
    B["Browser"] --> F["Spring Security Filter Chain"]
    F --> C["ExpenseTrackerController"]
    C --> S["Service Layer"]
    S --> R["Repository Layer (Spring Data JPA)"]
    R --> D[("PostgreSQL")]
    C --> V["JSP Views"]
    V --> B
    F --> U["CustomUserDetailsService"]
    U --> R
```

## Flows

### Registration

```mermaid
sequenceDiagram
    participant U as User
    participant C as Controller
    participant S as UserService
    participant DB as Database
    U->>C: POST /Register
    C->>S: Check email and username
    S->>DB: Query users
    alt Email or username exists
        C-->>U: Register page with error
    else New user
        S->>DB: Save user with BCrypt password
        C-->>U: Login page with success message
    end
```

### Login

```mermaid
sequenceDiagram
    participant U as User
    participant F as Security Filter
    participant D as CustomUserDetailsService
    participant DB as Database
    U->>F: POST /Login with CSRF token
    F->>D: loadUserByUsername
    D->>DB: Find user
    D-->>F: UserDetails
    F->>F: Match password with BCrypt
    alt Success
        F-->>U: Redirect to /Welcome
    else Failure
        F-->>U: Redirect to /?error
    end
```

### Expense Ownership Check

```mermaid
flowchart TD
    A["Update or delete request"] --> B["Find expense by id"]
    B --> C{"Found and owned by logged-in user?"}
    C -- Yes --> D["Perform the action"]
    C -- No --> E["Redirect to /ExpenseList"]
```

## Data Model

```mermaid
erDiagram
    USERS ||--o{ EXPENSE : owns
    USERS {
        int uid PK
        string name
        string username UK
        string email UK
        string password
        datetime created_date
        datetime update_date
    }
    EXPENSE {
        int eid PK
        string name
        string description
        double amount
        datetime created_date
        datetime updated_date
        int user_id FK
    }
```

## Endpoints

| Method | URL | Access | Purpose |
|---|---|---|---|
| GET | `/` | Public | Login page |
| GET, POST | `/Register` | Public | Registration |
| POST | `/Login` | Public | Login (handled by Spring Security) |
| POST | `/Logout` | Logged in | Logout (handled by Spring Security) |
| GET | `/Welcome` | Logged in | Home page |
| GET, POST | `/AddExpense` | Logged in | Add expense |
| GET | `/ExpenseList` | Logged in | List own expenses |
| GET, POST | `/UpdateExpense` | Owner | Update expense |
| POST | `/DeleteExpense` | Owner | Delete expense |

## Project Structure

```text
src/main/java/com/expense
  config/        SecurityConfig
  controller/    ExpenseTrackerController
  entity/        User, Expense
  exception/     AppExceptionHandler, ExpenseNotFound, UserNotFound
  repository/    UserReposiory, ExpenseTrackerRepository
  service/       Services and CustomUserDetailsService
src/main/webapp  JSP pages
src/main/resources/application.properties
```

## Getting Started

### Prerequisites

- JDK 17
- PostgreSQL

### Setup

1. Clone the repository.
2. Create a PostgreSQL database named `project`.
3. Set the `DB_PASSWORD` environment variable to your database password.
4. Run the app:

```bash
./mvnw spring-boot:run
```

On Windows use `mvnw.cmd spring-boot:run`.

5. Open `http://localhost:8080`.

Tables are created automatically by Hibernate.

## Known Limitations

- User input is not HTML escaped in the JSP pages yet (XSS risk). Fix this before any public deployment.

## Future Improvements

- Escape output in JSP pages
- Use DTOs and input validation
- Add tests for security rules
- Build a REST API version with JWT
