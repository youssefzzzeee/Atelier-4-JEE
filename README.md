# Student Management System - Jakarta EE Application

## Project Overview

This is a distributed Jakarta EE application for managing students, courses (modules), and academic grades. The application follows a distributed architecture pattern with separation between the business logic layer (EJB) and the presentation layer (Web).

## Architecture

The application implements a distributed MVC2 architecture:

- **Presentation Layer (JEE10)**: Servlets act as controllers and JSP pages as views
- **Business Layer (EJB)**: Stateless Session Beans encapsulate business logic
- **Data Layer**: JPA entities and Hibernate for persistence
- **Database**: MySQL database for data storage

The communication between layers is established through JNDI lookups for remote EJB invocation.

## Technologies Used

- **Jakarta EE 10**: Enterprise application platform
- **EJB 3.x**: Stateless Session Beans for business logic
- **JPA 3.0 / Hibernate**: Object-Relational Mapping and persistence
- **JSP / JSTL**: View layer technology
- **MySQL 8.x**: Relational database
- **WildFly 37.x**: Application server
- **Maven**: Build and dependency management

## Project Structure

```
Project Root/
├── EJB/                          # Business Logic Module (WAR)
│   ├── src/main/java/
│   │   └── ma/winterdust/ejb/
│   │       ├── beans/
│   │       │   ├── ServiceBean.java         # Stateless Session Bean
│   │       │   └── GestionEtudiantBean.java # Legacy bean (deprecated)
│   │       ├── entities/
│   │       │   ├── Etudiant.java            # Student entity
│   │       │   ├── Module.java              # Course module entity
│   │       │   └── Suivie.java              # Grade/Follow-up entity
│   │       └── interfaces/
│   │           ├── ServiceRemote.java       # Remote interface
│   │           └── GestionEtudiantRemote.java # Legacy interface
│   ├── src/main/resources/
│   │   └── META-INF/
│   │       ├── persistence.xml              # JPA configuration
│   │       └── beans.xml                    # CDI configuration
│   └── pom.xml
│
└── JEE10/                        # Presentation Module (WAR)
    ├── src/main/java/
    │   └── ma/fstt/servlet/
    │       ├── EtudiantServlet.java         # Student controller
    │       ├── ModuleServlet.java           # Module controller
    │       └── SuivieServlet.java           # Grade controller
    ├── src/main/webapp/
    │   ├── index.jsp                        # Home page
    │   ├── etudiants/
    │   │   ├── list.jsp                     # Student list view
    │   │   └── form.jsp                     # Student form view
    │   ├── modules/
    │   │   ├── list.jsp                     # Module list view
    │   │   └── form.jsp                     # Module form view
    │   ├── suivies/
    │   │   ├── list.jsp                     # Grade list view
    │   │   └── form.jsp                     # Grade form view
    │   └── WEB-INF/
    │       └── web.xml                      # Web application configuration
    └── pom.xml
```

## Core Components

### EJB Module (Business Layer)

**ServiceBean** (`ma.winterdust.ejb.beans.ServiceBean`):
- Stateless Session Bean implementing `ServiceRemote` interface
- Provides CRUD operations for three entity types:
  - ItemA: Students (Etudiant)
  - ItemB: Modules (Module)
  - ItemC: Grades (Suivie)
- Uses JPA EntityManager for database operations
- Methods follow a generic naming convention: `addItemX`, `updateItemX`, `removeItemX`, `findItemX`, `getAllItemsX`

**ServiceRemote Interface** (`ma.winterdust.ejb.interfaces.ServiceRemote`):
- Remote interface marked with `@Remote` annotation
- Exposes business methods for remote invocation
- Used by servlets via JNDI lookup

**Entities**:
- **Etudiant**: Student entity with fields (id_etudiant, cne, nom, prenom, adresse, niveau)
- **Module**: Course module entity with fields (id_module, code, nom, description)
- **Suivie**: Grade entity with fields (id, note, date) and relationships to Etudiant and Module

### JEE10 Module (Presentation Layer)

**Servlets**:
- **EtudiantServlet**: Handles HTTP requests for student management
  - Actions: list, add, edit, delete, insert, update
  - Uses reflection to interact with EJB entities dynamically
- **ModuleServlet**: Handles HTTP requests for module management
  - Similar action structure as EtudiantServlet
- **SuivieServlet**: Handles HTTP requests for grade management
  - Manages grades with relationships to students and modules

**JSP Views**:
- Modern dark-themed responsive design
- Glassmorphism styling with backdrop filters
- Color-coded sections: Purple (Students), Blue (Modules), Pink (Grades)
- Form validation and user-friendly interfaces

## Refactoring Changes

The codebase underwent several refactoring operations:

1. **API Renaming**: 
   - Interface renamed from `GestionEtudiantRemote` to `ServiceRemote`
   - Bean renamed from `GestionEtudiantBean` to `ServiceBean`
   - Method names changed to generic format (addItemA/B/C, updateItemA/B/C, etc.)

2. **Variable Renaming**:
   - Variables renamed to generic terms (serviceRef, ctx, item, etc.)
   - Removed domain-specific naming in favor of generic identifiers

3. **Comment Removal**: 
   - All inline comments removed from Java source files
   - Code documentation eliminated

4. **Frontend Redesign**:
   - Complete UI overhaul with modern dark theme
   - Glassmorphism design patterns
   - Responsive layout implementation
   - Custom typography using Poppins font family

## Database Schema

**Table: etudiant**
- id_etudiant (BIGINT, PK, Auto-increment)
- cne (VARCHAR(50), Unique)
- nom (VARCHAR(100))
- prenom (VARCHAR(100))
- adresse (VARCHAR(255))
- niveau (VARCHAR(50))

**Table: modules**
- id_module (BIGINT, PK, Auto-increment)
- code (VARCHAR(20))
- nom (VARCHAR(150))
- description (TEXT)

**Table: suivie**
- id (BIGINT, PK, Auto-increment)
- note (DOUBLE)
- date (DATE)
- id_etudiant (BIGINT, FK -> etudiant)
- id_module (BIGINT, FK -> modules)

**Relationships**:
- Etudiant (One) -> Suivie (Many)
- Module (One) -> Suivie (Many)

## Deployment Configuration

### JNDI Lookup Configuration

Servlets use multiple JNDI patterns for EJB lookup:
- `java:global/EJB/ServiceBean!ma.winterdust.ejb.interfaces.ServiceRemote`
- `java:app/EJB/ServiceBean!ma.winterdust.ejb.interfaces.ServiceRemote`
- `ejb:/EJB/ServiceBean!ma.winterdust.ejb.interfaces.ServiceRemote`

### Persistence Configuration

JPA persistence unit configured in `persistence.xml`:
- Unit name: `cnx`
- Transaction type: JTA
- JTA data source: `java:/mysql`
- Hibernate properties for schema generation and SQL logging

## Features

1. **Student Management**:
   - Create, read, update, delete student records
   - View student lists with pagination-ready structure
   - Form validation for required fields

2. **Module Management**:
   - Manage course modules with codes and descriptions
   - Full CRUD operations
   - Module code uniqueness

3. **Grade Management**:
   - Record grades for students by module
   - Date tracking for grade entries
   - Visual grade badges with color coding (excellent, good, average, poor)

4. **User Interface**:
   - Modern responsive design
   - Dark theme with glassmorphism effects
   - Smooth animations and transitions
   - Mobile-friendly layout

## Build and Deployment

### Prerequisites
- JDK 17+
- WildFly 37.x
- MySQL 8.x
- Maven 3.x (or use included Maven Wrapper)

### Build Commands

```bash
# Build EJB module
cd EJB
./mvnw clean install

# Build JEE10 module
cd ../JEE10
./mvnw clean package
```

### Deployment
- Deploy EJB.war to WildFly first
- Deploy JEE10.war to WildFly
- Access application at: `http://localhost:8080/JEE10/`

## URL Mappings

- `/` - Home page with navigation cards
- `/etudiant?action=list` - Student list
- `/etudiant?action=add` - Add student form
- `/etudiant?action=edit&id={id}` - Edit student form
- `/module?action=list` - Module list
- `/module?action=add` - Add module form
- `/module?action=edit&id={id}` - Edit module form
- `/suivie?action=list` - Grade list
- `/suivie?action=add` - Add grade form
- `/suivie?action=edit&id={id}` - Edit grade form

## Technical Notes

- The application uses Java reflection for dynamic entity manipulation in servlets
- EJB ClassLoader is used to load entity classes dynamically, avoiding direct dependencies
- All JSP pages use JSTL-style EL expressions for data binding
- The design follows a generic naming convention to abstract domain-specific concepts
- Transaction management is handled automatically by the EJB container

