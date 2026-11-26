================================================================================
TABLE AND DINE – RESTAURANT TABLE MANAGEMENT AND FOOD ORDERING SYSTEM
DBMS & Object-Oriented Programming (OOP) Academic Project
Technology Stack: Java (JDK 17) | Jakarta Servlets & JSP | JDBC | MySQL 8.0+ | Tomcat 10.1
================================================================================

Welcome to Table and Dine! This complete project was built specifically for college
demonstrations and viva voce examinations. It prioritizes clean code, beginner-friendly
architecture, and zero-headache setup in Eclipse IDE.

================================================================================
TABLE OF CONTENTS:
1. System Prerequisites
2. Database Setup in MySQL Workbench (Step-by-Step)
3. MySQL Password Configuration in Java
4. Importing the Project into Eclipse IDE
5. Configuring Apache Tomcat 10.1 in Eclipse
6. Running the Application (Run As -> Run on Server)
7. Default Login Credentials
8. Object-Oriented Programming (OOP) Concepts Implemented
9. Viva Voce Questions & Answers
================================================================================

--------------------------------------------------------------------------------
1. SYSTEM PREREQUISITES
--------------------------------------------------------------------------------
Make sure you have the following installed on your computer:
1. JDK 17 (Java Development Kit 17 - Oracle or OpenJDK)
2. Eclipse IDE for Enterprise Java and Web Developers (2022-09 or newer)
3. Apache Tomcat 10.1.x (Tomcat 10 uses Jakarta EE namespace: jakarta.servlet.*)
4. MySQL Server 8.0+ & MySQL Workbench

--------------------------------------------------------------------------------
2. DATABASE SETUP IN MYSQL WORKBENCH
--------------------------------------------------------------------------------
1. Open MySQL Workbench.
2. Connect to your Local MySQL instance (usually localhost:3306).
3. Click "File" -> "Open SQL Script..." from the top menu.
4. Select the "database.sql" file located in the root folder of this project.
5. Click the yellow Flash/Lightning icon (⚡ Execute) to run the script.
6. The script will:
   - Create the database `table_and_dine`
   - Create 6 tables: Users, Menu_Items, Restaurant_Tables, Reservations, Orders, Order_Items
   - Populate 16 authentic food items across 5 categories
   - Populate 10 restaurant dining tables with realistic seating capacities
   - Populate default Admin and Customer accounts
   - Populate sample reservations and past food orders
7. Refresh your schemas list in MySQL Workbench: You should see `table_and_dine` ready!

--------------------------------------------------------------------------------
3. MYSQL PASSWORD CONFIGURATION IN JAVA
--------------------------------------------------------------------------------
Open this file in Eclipse or a text editor:
src/main/java/com/tableanddine/util/DBConnection.java

Look for line 27:
private static final String PASSWORD = "root";

Change "root" to the password you set when you installed MySQL on your machine!
Example:
If your MySQL password is "admin", change it to:
private static final String PASSWORD = "admin";

If you have no password, leave it empty:
private static final String PASSWORD = "";

Save the file.

--------------------------------------------------------------------------------
4. IMPORTING THE PROJECT INTO ECLIPSE IDE
--------------------------------------------------------------------------------
1. Launch Eclipse IDE.
2. Select or create your workspace directory (e.g., C:\eclipse-workspace).
3. Click on "File" -> "Import..."
4. Expand the "Maven" folder and select "Existing Maven Projects", then click "Next".
   (Alternative: Expand "General" -> "Existing Projects into Workspace")
5. In "Root Directory", click "Browse..." and select the extracted "TableAndDine" folder.
6. Check the checkbox next to "/pom.xml com.tableanddine:TableAndDine:1.0.0:war".
7. Click "Finish".
8. Eclipse will automatically configure the build path and download dependencies
   (Jakarta Servlet API, JSTL, MySQL Connector/J). Wait a few seconds for the build to complete.

--------------------------------------------------------------------------------
5. CONFIGURING APACHE TOMCAT 10.1 IN ECLIPSE
--------------------------------------------------------------------------------
1. In Eclipse, look at the bottom panel and click the "Servers" tab.
   (If not visible: Click "Window" -> "Show View" -> "Other..." -> search "Servers").
2. Click "No servers are available. Click this link to create a new server..."
3. Expand "Apache" and choose "Tomcat v10.1 Server". Click "Next".
4. In "Tomcat installation directory", click "Browse..." and select your extracted
   Apache Tomcat 10.1 folder.
5. In "JRE", select "JavaSE-17".
6. In the "Add and Remove" screen, select "TableAndDine", click "Add >", and click "Finish".

--------------------------------------------------------------------------------
6. RUNNING THE APPLICATION
--------------------------------------------------------------------------------
To run the project:
1. In the Project Explorer on the left, right-click on the "TableAndDine" project folder.
2. Go to "Run As" -> "Run on Server".
3. Select "Apache Tomcat v10.1 Server" and check "Always use this server when running this project".
4. Click "Finish".
5. Tomcat will compile the classes, deploy the WAR, and start the application.
6. Open your web browser (Google Chrome, Edge, Firefox) and navigate to:

   http://localhost:8080/TableAndDine/

--------------------------------------------------------------------------------
7. DEFAULT LOGIN CREDENTIALS
--------------------------------------------------------------------------------
For quick demonstration during your viva or presentation, you can use these accounts:

A. RESTAURANT ADMINISTRATOR:
   Email:    admin@tableanddine.com
   Password: admin123
   Privilege: Can add/edit/delete dishes, toggle food availability, manage tables,
              view all customer bookings, confirm/cancel reservations, and update order statuses.

B. SAMPLE CUSTOMER:
   Email:    rahul@gmail.com
   Password: customer123
   Privilege: Can browse the menu, add to cart, customize quantities, checkout,
              view previous orders, select and book tables, and cancel bookings.

(Note: On the login page, there are two quick buttons "Admin" and "Customer" that
automatically fill in these details for 1-click testing!)

--------------------------------------------------------------------------------
8. OBJECT-ORIENTED PROGRAMMING (OOP) CONCEPTS IMPLEMENTED
--------------------------------------------------------------------------------
Your examiner may ask you how OOP was used in this project. Here are your answers:

1. ENCAPSULATION:
   All model entities (`User`, `Customer`, `Admin`, `MenuItem`, `RestaurantTable`,
   `Reservation`, `Order`, `OrderItem`, `CartItem`) declare their attributes as `private`.
   Access is strictly provided via public getter and setter methods. This safeguards
   data integrity and encapsulates validation logic.

2. INHERITANCE:
   The abstract superclass `User.java` contains common fields (`userId`, `name`, `email`,
   `phone`, `password`, `role`). `Customer.java` and `Admin.java` extend `User.java`
   using the `extends` keyword, achieving code reuse and representing the 'is-a' relationship.

3. POLYMORPHISM:
   - Dynamic Polymorphism (Method Overriding): The abstract method `getRoleTitle()` and
     `hasAdminAccess()` defined in `User.java` are overridden uniquely by `Customer.java`
     (returns false) and `Admin.java` (returns true). At runtime during login, `UserDAO`
     polymorphically instantiates either subclass based on the role stored in MySQL.
   - Static Polymorphism (Method Overloading): `MenuItemDAO` provides overloaded methods:
     `getAllMenuItems()` vs `getMenuItemsByCategory(String category)`.
     Constructors in model classes are overloaded (Default vs Parameterized).

4. ABSTRACTION:
   - `User.java` is an abstract class that hides internal role mechanics and defines
     a clean interface for the user entity.
   - The DAO Pattern (`UserDAO`, `MenuItemDAO`, `TableDAO`, `ReservationDAO`, `OrderDAO`)
     abstracts database SQL queries, result set mappings, and JDBC connections away from
     the presentation servlets and JSPs.

--------------------------------------------------------------------------------
9. TOP 10 VIVA VOCE QUESTIONS & ANSWERS FOR STUDENTS
--------------------------------------------------------------------------------
Q1: Why did you use Tomcat 10.1 instead of Tomcat 9?
A: Tomcat 10.1 implements the modern Jakarta EE 10 specifications (using the `jakarta.*`
   namespace such as `jakarta.servlet.*`), which is the current industry standard.

Q2: How does the application prevent double booking of restaurant tables?
A: In `ReservationDAO.java`, the method `isTableDoubleBooked()` queries the `Reservations`
   table. It checks if the requested table already has a 'CONFIRMED' or 'PENDING' booking
   on the same date within a 90-minute window of the requested time:
   `ABS(TIMESTAMPDIFF(MINUTE, reservation_time, ?)) < 90`.

Q3: How are passwords stored securely?
A: We use SHA-256 cryptographic hashing in `PasswordUtil.java`. When a customer registers,
   their password is hashed before being saved in MySQL. During login, the entered password
   is hashed and matched against the hash in the database.

Q4: What is the DAO Pattern?
A: DAO stands for Data Access Object. It separates business logic from database operations,
   providing clean methods (CRUD) and making the system modular and maintainable.

Q5: How does the Shopping Cart work?
A: The cart is maintained in the user's `HttpSession` via `CartServlet.java` as a list of
   `CartItem` objects. This allows items to persist across page navigations without requiring
   temporary database tables until the user confirms checkout.

Q6: How does Checkout guarantee database consistency?
A: In `OrderDAO.createOrder()`, we use a JDBC transaction. We call `conn.setAutoCommit(false)`.
   If the order header and all order line items are inserted successfully, we call
   `conn.commit()`. If any error occurs, `conn.rollback()` ensures no corrupted partial order
   remains in the database.

Q7: What happens if a user books a table with more guests than its capacity?
A: In `ReservationServlet.java`, the system verifies `guests > table.getCapacity()`. If true,
   an error message is displayed and the reservation is rejected.

Q8: How does the admin dashboard maintain security?
A: Admin servlets inspect `session.getAttribute("user")`. If null or if `!user.hasAdminAccess()`,
   the user is redirected to the login page with an error.

Q9: What is JSTL?
A: JavaServer Pages Standard Tag Library. It provides tags for conditionals and loops in JSP
   without writing messy scriptlets.

Q10: Where is the database connection managed?
A: In `com.tableanddine.util.DBConnection.java`, using the MySQL Connector/J driver and
   `DriverManager.getConnection()`.

================================================================================
Congratulations! You are all set to ace your project demo and examination.
================================================================================
