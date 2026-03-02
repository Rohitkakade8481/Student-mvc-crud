# Student Management System (Spring MVC CRUD)

This is a Student Management CRUD project built using Spring Boot MVC.

## Technology Used

- Java 17
- Spring Boot
- Spring MVC
- Spring Data JPA
- MySQL
- JSP
- Maven

## Features

- Add Student
- View Students
- Update Student
- Delete Student

## Project Structure

- Model → Student
- Controller → StudentController
- Service → StudentService
- Repository → StudentRepository
- View → JSP pages

## Database

Create database in MySQL:

CREATE DATABASE studentdb;

Update application.properties:

.-spring.datasource.url=jdbc:mysql://localhost:3306/studentdb.
-spring.datasource.username={your username}
-spring.datasource.password={your password}

## How to Run Project

1. Import project in Eclipse / STS
2. Update database in application.properties
3. Run StudentMvcApplication.java
4. Open browser

http://localhost:8080/

