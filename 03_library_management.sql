CREATE DATABASE IF NOT EXISTS library_management;
USE library_management;

CREATE TABLE Books (
  book_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  author VARCHAR(100) NOT NULL,
  category VARCHAR(60),
  total_copies INT NOT NULL DEFAULT 1 CHECK (total_copies >= 0),
  available_copies INT NOT NULL DEFAULT 1 CHECK (available_copies >= 0)
);

CREATE TABLE Members (
  member_id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(120) UNIQUE,
  phone VARCHAR(20)
);

CREATE TABLE Issues (
  issue_id INT AUTO_INCREMENT PRIMARY KEY,
  book_id INT NOT NULL,
  member_id INT NOT NULL,
  issue_date DATE NOT NULL,
  due_date DATE NOT NULL,
  return_date DATE NULL,
  CONSTRAINT fk_issue_book FOREIGN KEY (book_id) REFERENCES Books(book_id),
  CONSTRAINT fk_issue_member FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

INSERT INTO Books (title, author, category, total_copies, available_copies) VALUES
('Database System Concepts','Abraham Silberschatz','Database',4,4),
('Computer Networks','Andrew S. Tanenbaum','Networking',3,3),
('Operating System Concepts','Abraham Silberschatz','Operating Systems',2,2),
('Clean Code','Robert C. Martin','Programming',2,2),
('Let Us C','Yashavant Kanetkar','Programming',5,5);

INSERT INTO Members (full_name,email,phone) VALUES
('Aarav Sharma','aarav@example.com','9876500001'),
('Meera Singh','meera@example.com','9876500002'),
('Kabir Verma','kabir@example.com','9876500003');

-- Sample issue transaction
INSERT INTO Issues (book_id,member_id,issue_date,due_date)
VALUES (1,1,CURDATE(),DATE_ADD(CURDATE(), INTERVAL 14 DAY));

-- View all books
SELECT * FROM Books;

-- Currently issued books
SELECT i.issue_id, b.title, m.full_name, i.issue_date, i.due_date
FROM Issues i
JOIN Books b ON i.book_id=b.book_id
JOIN Members m ON i.member_id=m.member_id
WHERE i.return_date IS NULL;

-- Overdue books
SELECT i.issue_id, b.title, m.full_name, i.due_date
FROM Issues i
JOIN Books b ON i.book_id=b.book_id
JOIN Members m ON i.member_id=m.member_id
WHERE i.return_date IS NULL AND i.due_date < CURDATE();

-- Mark an issue as returned (replace 1 with the required issue_id)
-- UPDATE Issues SET return_date=CURDATE() WHERE issue_id=1;
