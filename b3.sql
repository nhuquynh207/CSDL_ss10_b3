-- Bảng Khoa
CREATE TABLE Departments (
Dept_ID INT PRIMARY KEY,
Dept_Name VARCHAR(100)

);

-- Bảng Hóa đơn 
CREATE TABLE Invoices (
Invoice_ID INT PRIMARY KEY,
Patient_ID INT,
Dept_ID INT,
Amount DECIMAL(10, 2)

);
-- bảng patient
CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

-- Chèn dữ liệu mâu
INSERT INTO Departments VALUES 
(1, 'Nội' ),
(2, 'Ngoại' );

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00),
(103,3,2,1000.00);

INSERT INTO Patients VALUES 
(1, 'Minh Thu'),
(2, 'Hong Van'),
(3, 'Cao Cuong');

CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name,
    COUNT(i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
LEFT JOIN Patients p ON i.Patient_ID = p.Patient_ID
GROUP BY d.Dept_ID, d.Dept_Name;

-- kiểm thử
SELECT * FROM Department_Revenue_View;
UPDATE Department_Revenue_View
SET Total_Revenue = 44
WHERE Dept_Name = 'Noi';