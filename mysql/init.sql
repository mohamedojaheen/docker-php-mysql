CREATE TABLE student (
    ID VARCHAR(12) PRIMARY KEY,
    Name TEXT,
    Age INT(2),
    CGPA FLOAT,
    Department TEXT
);

INSERT INTO `student` (`ID`, `Name`, `Age`, `CGPA`, `Department`) VALUES ('S001', 'Student One', '20', '3.26', 'Cyber security');
INSERT INTO `student` (`ID`, `Name`, `Age`, `CGPA`, `Department`) VALUES ('S002', 'Student Two', '20', '3.75', 'Cyber security');
INSERT INTO `student` (`ID`, `Name`, `Age`, `CGPA`, `Department`) VALUES ('S003', 'Student Three', '20', '3.66', 'Cyber security');
INSERT INTO `student` (`ID`, `Name`, `Age`, `CGPA`, `Department`) VALUES ('S004', 'Student Four', '20', '3.49', 'Cyber security');
INSERT INTO `student` (`ID`, `Name`, `Age`, `CGPA`, `Department`) VALUES ('S005', 'Student Five', '20', '3.37', 'Cyber security');
