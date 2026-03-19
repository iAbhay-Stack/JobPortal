# 🚀 Job Portal Web Application

A full-stack web application built using **Java (JSP/Servlet), JDBC, and MySQL** that simulates a real-world job portal system with role-based access for users and administrators.

---

## 📌 Features

### 👤 User Module

* User Registration & Login
* Session-based Authentication
* View Available Jobs
* Apply for Jobs
* View Applied Jobs (My Applications)

### 👨‍💼 Admin Module

* Admin Login
* Add Job Listings
* View All Jobs
* Delete Jobs
* Role-based Access Control

---

## 🛠️ Technologies Used

* **Frontend:** HTML, CSS, Bootstrap
* **Backend:** Java (JSP, Servlet)
* **Database:** MySQL
* **Connectivity:** JDBC
* **Architecture:** MVC (Model-View-Controller)

---

## 🧠 Concepts Implemented

* DAO (Data Access Object) Pattern
* Session Management
* Role-Based Authentication (User & Admin)
* CRUD Operations
* SQL JOIN (for application tracking)

---

## 🗂️ Project Structure

```
JobPortal/
│
├── src/
│   ├── dao/
│   ├── model/
│   ├── servlet/
│   └── db/
│
├── web/
│   ├── login.jsp
│   ├── adminLogin.jsp
│   ├── home.jsp
│   ├── adminDashboard.jsp
│   ├── addJob.jsp
│   ├── viewJobs.jsp
│   ├── myApplications.jsp
│   └── navbar.jsp
│
└── README.md
```

---

## ⚙️ Setup Instructions

1. Clone the repository:

```
git clone https://github.com/iAbhay-Stack/JobPortal.git
```

2. Open project in NetBeans / Eclipse

3. Configure database:

* Create MySQL database
* Import tables:

  * users
  * admin
  * jobs
  * applications

4. Update DB connection in:

```
DBConnection.java
```

5. Run the project on Apache Tomcat server

---

## 🔐 Default Admin Credentials

```
Email: admin@gmail.com
Password: admin123
```

---

## 📸 Screenshots (Optional)

*Add screenshots of your project UI here*

---

## 🚀 Future Enhancements

* Edit/Update Job Feature
* Password Hashing (Security Improvement)
* Responsive UI Improvements
* Email Notifications
* Advanced Search & Filters

---

## 🙋‍♂️ Author

**Abhay Singh Rajawat**

---

## ⭐ If you like this project

Give it a ⭐ on GitHub and feel free to contribute!
