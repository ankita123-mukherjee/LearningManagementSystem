# 🎓 Learning Management System (LMS)

[![Java](https://img.shields.io/badge/Java-17-orange.svg)](https://www.oracle.com/java/)
[![Hibernate](https://img.shields.io/badge/Hibernate-6.4.4.Final-blue.svg)](https://hibernate.org/orm/)
[![JPA](https://img.shields.io/badge/JPA-Jakarta--EE-green.svg)](https://jakarta.ee/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-14%2B-blue.svg)](https://www.postgresql.org/)
[![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3-purple.svg)](https://getbootstrap.com/)
[![Tomcat](https://img.shields.io/badge/Apache--Tomcat-10%2B-yellow.svg)](https://tomcat.apache.org/)

An enterprise-grade **Learning Management System (LMS)** developed with **Java 17**, **Hibernate 6 ORM**, **JPA**, **PostgreSQL**, **Jakarta Servlets**, **JSP**, and **Bootstrap 5**. Designed for managing Students, Trainers, Courses, Enrollments, Assignments, and Daily Attendance with role-based access control and responsive glassmorphism UI.

---

## 🚀 Key Features & Core Modules

### 🔐 1. User Authentication & Security
* Role-Based Access Control (**Admin**, **Trainer**, **Student**).
* Secure password hashing using **BCrypt**.
* Session management & security interceptor via `AuthFilter`.

### 👨‍🎓 2. Student Management
* Complete CRUD operations (Create, Read, Update, Delete) for student profiles.
* Link student profiles to system user accounts for portal login.
* Track registration dates and contact information.

### 👨‍🏫 3. Trainer Management
* CRUD operations for trainers and instructors.
* Track trainer specializations and course assignments.
* Automatic binding with user accounts for trainer portal access.

### 📚 4. Course Management
* Manage course catalog (Title, Description, Duration in weeks).
* Assign primary trainers to courses.
* Cascade management with enrollments, assignments, and attendance logs.

### 🔗 5. Course Enrollment
* Register students into courses with status tracking (`ACTIVE`, `COMPLETED`, `DROPPED`).
* Assign final course grades (A+, A, B, C...).
* Enforce unique constraint checks to prevent duplicate student-course enrollments.

### 📝 6. Assignment Management
* Publish assignments per course with instructions, due dates, and max score points.
* Real-time student assignment view.

### 📅 7. Attendance Management
* Mark daily attendance for students per course (`PRESENT`, `ABSENT`, `LATE`).
* Log attendance remarks (e.g. Traffic delay, Medical leave).

### 📊 8. Dashboard & Analytics
* Overview metric counters (Total Students, Active Trainers, Courses, Enrollments).
* Quick list of active courses and recent enrollment activity.

---

## 🛠️ Technology Stack

| Layer | Technology Used |
| :--- | :--- |
| **Language** | Java 17 |
| **ORM / Persistence** | Hibernate ORM 6.4.4.Final & JPA (Jakarta Persistence 3.0) |
| **Database** | PostgreSQL (Production) / H2 In-Memory (Dev/Testing Fallback) |
| **Build Tool** | Apache Maven 3.9+ |
| **Web Container** | Jakarta Servlet 6.0 & JSP 3.1 |
| **Frontend UI** | HTML5, CSS3, Bootstrap 5.3, FontAwesome 6 |
| **App Server** | Apache Tomcat 10+ |
| **Security** | BCrypt Password Hashing (`jbcrypt`) |
| **Version Control** | Git & GitHub |

---

## 🗄️ Database Architecture & Entity Relationships

The system maps relational schema using JPA annotations:

```mermaid
erDiagram
    USER ||--o| STUDENT : "has account"
    USER ||--o| TRAINER : "has account"
    TRAINER ||--o{ COURSE : "teaches"
    STUDENT ||--o{ ENROLLMENT : "enrolls in"
    COURSE ||--o{ ENROLLMENT : "has student"
    COURSE ||--o{ ASSIGNMENT : "contains"
    STUDENT ||--o{ ATTENDANCE : "logs"
    COURSE ||--o{ ATTENDANCE : "tracks"

    USER {
        bigint id PK
        string username UK
        string password
        string email UK
        enum role
    }
    STUDENT {
        bigint id PK
        string first_name
        string last_name
        string email UK
        date enrollment_date
    }
    TRAINER {
        bigint id PK
        string first_name
        string last_name
        string specialization
    }
    COURSE {
        bigint id PK
        string title
        text description
        int duration_weeks
    }
    ENROLLMENT {
        bigint id PK
        date enrollment_date
        string status
        string grade
    }
    ASSIGNMENT {
        bigint id PK
        string title
        date due_date
        int max_score
    }
    ATTENDANCE {
        bigint id PK
        date attendance_date
        string status
    }
```

---

## ⚙️ Setup & Installation Guide

### Prerequisites
1. **Java JDK 17** or higher.
2. **Apache Maven 3.8+**.
3. **PostgreSQL Database** (or run seamlessly with auto-injected H2 in-memory DB).
4. **Apache Tomcat 10+** (Servlet 6.0 compatible).

---

### Step 1: Database Setup (PostgreSQL)

1. Start PostgreSQL server and create a database named `lms_db`:
```sql
CREATE DATABASE lms_db;
```

2. Run the database initialization DDL script located at `src/main/resources/db_schema.sql`:
```bash
psql -U postgres -d lms_db -f src/main/resources/db_schema.sql
```

*(Note: If PostgreSQL is unreachable, `JPAUtil` will automatically fall back to the H2 in-memory database mode for frictionless local evaluation.)*

---

### Step 2: Build the Application with Maven

Clone the repository and build the WAR package:

```bash
# Clone the repository
git clone https://github.com/ankita123-mukherjee/LearningManagementSystem.git
cd LearningManagementSystem

# Build and package WAR file
mvn clean package
```

Upon a successful build, the deployment artifact `lms.war` will be created in the `target/` directory:
```
target/lms.war
```

---

### Step 3: Deploy on Apache Tomcat

1. Copy `target/lms.war` to your Tomcat `webapps/` directory:
   ```bash
   cp target/lms.war /path/to/apache-tomcat-10.x/webapps/
   ```
2. Start Apache Tomcat:
   * **Windows**: `bin\startup.bat`
   * **Linux/macOS**: `bin/startup.sh`
3. Open your browser and navigate to:
   ```
   http://localhost:8080/lms
   ```

---

## 🔑 Demo Login Credentials

The database automatically seeds initial accounts for evaluation:

| Role | Username | Password | Email |
| :--- | :--- | :--- | :--- |
| **Admin** | `admin` | `admin123` | admin@lms.com |
| **Trainer** | `trainer_alex` | `admin123` | alex.rivera@lms.com |
| **Student** | `student_john` | `admin123` | john.doe@lms.com |

---

## 📂 Directory Layout

```
LearningManagementSystem/
├── pom.xml
├── README.md
└── src/
    ├── main/
    │   ├── java/com/lms/
    │   │   ├── controller/      # Servlet Handlers
    │   │   ├── dao/             # Generic & Specific DAOs
    │   │   ├── entity/          # JPA Annotations (@Entity)
    │   │   ├── service/         # Business Logic Layer
    │   │   ├── util/            # JPAUtil, PasswordUtil, DBInitializer
    │   │   └── web/filter/      # AuthFilter & Servlet Listeners
    │   ├── resources/
    │   │   ├── META-INF/persistence.xml
    │   │   └── db_schema.sql    # DDL & Seed Script
    │   └── webapp/
    │       ├── assets/
    │       │   ├── css/style.css
    │       │   └── js/main.js
    │       └── WEB-INF/
    │           ├── web.xml
    │           └── views/       # JSP Views (login, dashboard, students...)
    └── test/                    # JUnit 5 Service Tests
```

---

## 🌐 Application Routes & Endpoints

| URL Path | HTTP Method | Description |
| :--- | :--- | :--- |
| `/login` | GET / POST | User authentication & session setup |
| `/logout` | GET | Invalidate session & return to login |
| `/dashboard` | GET | Overview statistics and recent activity |
| `/students` | GET / POST | Student CRUD management |
| `/trainers` | GET / POST | Trainer CRUD management |
| `/courses` | GET / POST | Course management & trainer assignment |
| `/enrollments` | GET / POST | Student course enrollment & grading |
| `/assignments` | GET / POST | Course assignment publishing |
| `/attendance` | GET / POST | Daily attendance tracking |

---

## 📄 License
This project is licensed under the MIT License.
