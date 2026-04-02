~ ~ ~ APs Password Manager ~ ~ ~

A fun and simple password manager project in Rust and Mysql.

______________________________________
INSTALLATION INSTRUCTIONS
______________________________________


1. Download mysql to your local machine (assumes Linux)
sudo apt update
sudo apt install mysql-server -y

2. Start, verify mysql 
sudo systemctl start mysql
sudo systemctl status mysql

3. Log in as root, set a password
sudo mysql
>ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'Y O U R P A S S W O R D';
FLUSH PRIVILEGES;
EXIT;

4. Create the .env file
- navigate to /password_api
- create .env file
- add the following to .env:
    # Database connection URL
DATABASE_URL=mysql://root:Y O U R   P A S S W O R D@localhost:3306/password_manager
- save the file

5. Instantiate the database
- navigate to root of project
- run the database creation file with:
sudo mysql -u root -p < setup_db.sql

6. RUN THE PROGRAM
- navigate to /password_api
cargo build
cargo run

In a separate terminal
- navigate to /src
cargo build
cargo run
The program will be running.

