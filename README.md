# Gym Management System

A Java-based web application developed during an internship at **REGEX Technologies** to simplify gym operations through member management, attendance tracking, payment management, diet planning, and workout scheduling.

## About the Project

The Gym Management System is a web-based application designed to manage essential gym activities through a centralized platform.

The project focuses on simplifying administrative tasks and providing users with access to gym-related services, including account management, attendance records, payment information, and personalized fitness plans.

It was developed as an internship project to gain practical experience in Java web development, database connectivity, MVC-based application development, and full-stack software engineering.

## Features

- **User Registration & Login:** User account creation and authentication.
- **Member Management:** Manage gym member information.
- **Attendance Management:** Mark and view attendance records.
- **Payment Management:** Handle payment-related operations and display payment information.
- **Diet Planning:** Provide diet-related plans and food information.
- **Workout Planning:** Access workout schedules and fitness plans.
- **User Profile:** View and manage user-related information.
- **Email Integration:** Support for email-related functionality.
- **Responsive Web Interface:** JSP-based pages with HTML, CSS, Bootstrap, and JavaScript.

## Technology Stack

| Category | Technologies |
|---|---|
| Programming Language | Java |
| Backend | Java Servlets, JSP |
| Frontend | HTML, CSS, Bootstrap, JavaScript |
| Database | MySQL |
| Database Connectivity | JDBC |
| Architecture | MVC |
| Development Environment | Eclipse IDE |
| Local Server | Apache Tomcat |
| Database Environment | XAMPP |

## Project Architecture

The application follows an MVC-oriented structure to separate application responsibilities.

- **Model:** JavaBeans and data-related classes.
- **View:** JSP pages responsible for the user interface.
- **Controller:** Java Servlets responsible for handling requests and application operations.
- **Database:** MySQL for storing application information.

## Project Structure

```text
Gym-Management-System/
│
├── JSP Pages/
│   ├── home.jsp
│   ├── login.jsp
│   ├── signin.jsp
│   ├── profile.jsp
│   ├── attendance.jsp
│   ├── payment.jsp
│   ├── dietplan.jsp
│   ├── workout_plan.jsp
│   └── ...
│
├── Java Source Files/
│   ├── LoginServlet.java
│   ├── LogoutServlet.java
│   ├── SignupServlet.java
│   ├── AttendanceMarkServlet.java
│   ├── DisplayAttendanceServlet.java
│   ├── PaymentServlet.java
│   ├── PaymentInsertServlet.java
│   ├── DietPlanServlet.java
│   ├── PlanInsertServlet.java
│   ├── gymbean.java
│   ├── gymdao.java
│   └── connection.java
│
├── Libraries/
│   └── Required project dependencies
│
├── .gitignore
└── README.md
```

*Note: This is a simplified logical representation of the project structure.*

## Getting Started

### Prerequisites

Install the following software before running the project:

- Java JDK
- Eclipse IDE for Enterprise Java and Web Development
- Apache Tomcat Server
- MySQL Database
- XAMPP (if using its MySQL service)

### Installation

**1. Clone the repository**

```bash
git clone https://github.com/omravindrayadav96/Gym-Management-System.git
```

**2. Import the project into Eclipse**

- Open Eclipse IDE.
- Select File → Import.
- Import the project as an existing Eclipse project.
- Configure Apache Tomcat as the application server.

**3. Configure the database**

- Start MySQL.
- Create the required database.
- Configure the database connection in the connection class.
- Set the appropriate database username and password.

**4. Configure dependencies**

Ensure the required MySQL JDBC and JavaMail dependencies are available in the project build path.

**5. Run the application**

- Deploy the project on Apache Tomcat.
- Start the server.
- Open the application in your browser using the configured local Tomcat URL.

*Note: The exact database name, SQL schema, Tomcat version, and configuration may need to be confirmed from the original project files before setup instructions can be considered complete.*

## Learning Outcomes

Through this project, I gained practical experience in:

- Java web application development.
- Java Servlets and JSP.
- JDBC and MySQL database connectivity.
- MVC-oriented application design.
- Frontend and backend integration.
- CRUD operations and database management.
- Debugging and application development workflows.

## Future Enhancements

- Improved dashboard and user experience.
- Enhanced security and authentication.
- Advanced membership and subscription management.
- Automated payment notifications.
- Fitness progress tracking.
- Improved reporting and analytics.

## Project Information

**Project:** Gym Management System  
**Development:** Internship Project  
**Organization:** REGEX Technologies  
**Repository:** [Gym-Management-System](https://github.com/omravindrayadav96/Gym-Management-System)

## Developer

**Om Ravindra Yadav**

Computer Engineering Student | Software Developer

GitHub: [@omravindrayadav96](https://github.com/omravindrayadav96)
