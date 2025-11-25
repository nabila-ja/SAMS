Database setup for Attendance System (XAMPP / MySQL)

This project expects a MySQL database named `attendance_system` with the tables used in the PHP files.   

Files created:
- `attendance_system.sql` — full SQL dump to create the database and tables.

How to import using phpMyAdmin (recommended for XAMPP beginners):
1. Start Apache and MySQL from the XAMPP Control Panel.
2. Open `http://localhost/phpmyadmin` in your browser.
3. Click the `Import` tab for the server or an existing database.
4. Click `Choose file` and select `attendance_system.sql` from the project folder `c:\xampp\htdocs\attendance_system`.
5. Click `Go`. phpMyAdmin will execute the SQL and create the `attendance_system` database and tables.

How to import using the MySQL CLI (Windows PowerShell / cmd):

- If `mysql` is on your PATH (rare on Windows), run:

```powershell
mysql -u root < 

"c:\xampp\htdocs\attendance_system\attendance_system.sql"
```

- Using XAMPP's bundled mysql client (recommended):

```powershell
"c:\xampp\mysql\bin\mysql.exe" -u root < "c:\xampp\htdocs\attendance_system\attendance_system.sql"
```

If your MySQL server uses a password for `root`, add `-p` and enter the password when prompted.

After import:
- Confirm `db.php` uses the same DB name (`attendance_system`) and credentials. The provided `db.php` already points to `attendance_system` and `root` with no password.
- Visit `http://localhost/attendance_system/admin_login.php` to create or login as admin.

Notes and small adjustments:
- The SQL uses InnoDB so foreign keys are enforced.
- `students.course` stores comma-separated course IDs because the frontend stores them that way; teacher-course relationships are stored in `teacher_courses`.
- If you prefer a clean set of seed data (sample admin/student/teacher), tell me which sample accounts you'd like and I can add them into the SQL (passwords will be hashed using bcrypt values — I can generate hashed placeholders).

If you want, I can also run the import for you (I can't access your local MySQL directly), or add sample seed accounts. Which would you like next?