DROP TABLE Bed;
DROP TABLE Timecard;
DROP TABLE Patient;
DROP TABLE Nurse;
DROP TABLE Physician;

CREATE TABLE Physician (
    ID CHAR(3) NOT NULL PRIMARY KEY,
    Name VARCHAR(21),
    Specialty VARCHAR(21)
);

CREATE TABLE Timecard (
    PhysicianID CHAR(3) NOT NULL,
    CardDate DATE,
    Hours NUMBER(2),
    CONSTRAINT TimecardFk FOREIGN KEY (PhysicianID) REFERENCES Physician(ID)
);

CREATE TABLE Patient (
    PatientNumber CHAR(3) NOT NULL PRIMARY KEY,
    Name VARCHAR(21),
    Age NUMBER(3),
    PhysicianID CHAR(3),
    CONSTRAINT PatientFk FOREIGN KEY (PhysicianID) REFERENCES Physician(ID)
);

CREATE TABLE Nurse (
    ID CHAR(3) NOT NULL PRIMARY KEY,
    Name VARCHAR(21),
    Salary NUMBER(6),
    SupervisorID CHAR(3)
);

CREATE TABLE Bed (
    BedNumber CHAR(3) NOT NULL PRIMARY KEY,
    RoomNumber NUMBER(4),
    Unit CHAR(21),
    PatientNumber CHAR(3),
    NurseID CHAR(3),
    CONSTRAINT BedFkPatient FOREIGN KEY (PatientNumber) REFERENCES Patient(PatientNumber),
    CONSTRAINT BedFkNurse FOREIGN KEY (NurseID) REFERENCES Nurse(ID)
);

INSERT INTO physician VALUES ('D01', 'Anthony Mackie', 'Dermatology');
INSERT INTO physician VALUES ('D02', 'Margot Robbie', 'Anesthesiology');
INSERT INTO physician VALUES ('D03', 'Ryan Gosling', 'Family Medicine');
INSERT INTO physician VALUES ('D04', 'Dwayne Johnson', 'Surgery');
INSERT INTO physician VALUES ('D05', 'Emma Stone', 'Internal Medicine');
INSERT INTO physician VALUES ('D06', 'Tom Hanks', 'Dermatology');
INSERT INTO physician VALUES ('D07', 'Idris Elba', 'Anesthesiology');
INSERT INTO physician VALUES ('D08', 'Gal Gadot', 'Family Medicine');
INSERT INTO physician VALUES ('D09', 'Will Ferrell', 'Internal Medicine');
INSERT INTO physician VALUES ('D10', 'Chris Evans', 'Dermatology');
INSERT INTO physician VALUES ('D11', 'Jamie Foxx', 'Surgery');
INSERT INTO physician VALUES ('D12', 'Tom Hardy', 'Anesthesiology');
INSERT INTO physician VALUES ('D13', 'Rami Malek', 'Psychiatry');
INSERT INTO physician VALUES ('D14', 'Vin Diesel', 'Psychiatry');
INSERT INTO physician VALUES ('D15', 'Adam Driver', 'Cardiology');
INSERT INTO physician VALUES ('D16', 'Scarlett Johansson', 'Family Medicine');
INSERT INTO physician VALUES ('D17', 'Miles Teller', 'Cardiology');
INSERT INTO physician VALUES ('D18', 'Salma Hayek', 'Psychiatry');
INSERT INTO physician VALUES ('D19', 'Russell Crowe', 'Family Medicine');
INSERT INTO physician VALUES ('D20', 'Ewan McGregor', 'Surgery');
INSERT INTO physician VALUES ('D21', 'Ryan Reynolds', 'Family Medicine');
INSERT INTO physician VALUES ('D22', 'Tom Cruise', 'Dermatology');
INSERT INTO physician VALUES ('D23', 'Natalie Portman', 'Family Medicine');

COMMIT;


INSERT INTO nurse VALUES ('N01', 'Kathy Johnson', 120000, NULL);
INSERT INTO nurse VALUES ('N13', 'Vassil Roussev', 92000, 'N01');
INSERT INTO nurse VALUES ('N03', 'Chris Summa', 88000, 'N01');
INSERT INTO nurse VALUES ('N05', 'Mahdi Abdeguerfi', 90000, 'N01');
INSERT INTO nurse VALUES ('N09', 'Tamjid Hoque', 88000, 'N01');
INSERT INTO nurse VALUES ('N02', 'James Wagner', 75000, 'N05');
INSERT INTO nurse VALUES ('N04', 'Ben Samuel', 79000, 'N03');
INSERT INTO nurse VALUES ('N06', 'Allen Toussaint', 82000, 'N03');
INSERT INTO nurse VALUES ('N07', 'Ted Holmberg', 81000, 'N05');
INSERT INTO nurse VALUES ('N08', 'David Pace', 80000, 'N09');
INSERT INTO nurse VALUES ('N10', 'Dr. John', 80000, 'N09');
INSERT INTO nurse VALUES ('N11', 'Joe Sylve', 78000, 'N05');
INSERT INTO nurse VALUES ('N12', 'Redwan Newaz', 82000, 'N13');
INSERT INTO nurse VALUES ('N14', 'Shreya Banerjee', 83000, 'N13');
INSERT INTO nurse VALUES ('N15', 'Yasin Nur', 77000, 'N13');
INSERT INTO nurse VALUES ('N16', 'Adlai DePano', 89000, 'N01');

COMMIT;

INSERT INTO patient VALUES ('P01', 'Taylor Swift', 37, 'D01');
INSERT INTO patient VALUES ('P02', 'Bruno Mars', 31, 'D04');
INSERT INTO patient VALUES ('P03', 'Justin Bieber', 29, 'D07');
INSERT INTO patient VALUES ('P04', 'Adele', 34, 'D10');
INSERT INTO patient VALUES ('P05', 'Lady Gaga', 35, 'D02');
INSERT INTO patient VALUES ('P06', 'Katy Perry', 40, 'D05');
INSERT INTO patient VALUES ('P07', 'Rihanna', 39, 'D08');
INSERT INTO patient VALUES ('P08', 'Chappell Roan', 27, 'D11');
INSERT INTO patient VALUES ('P09', 'Ariana Grande', 32, 'D12');
INSERT INTO patient VALUES ('P10', 'Alicia Keys', 36, 'D01');
INSERT INTO patient VALUES ('P11', 'Post Malone', 29, 'D02');
INSERT INTO patient VALUES ('P12', 'Beyonce', 37, 'D05');
INSERT INTO patient VALUES ('P13', 'Britney Spears', 38, 'D08');
INSERT INTO patient VALUES ('P14', 'Drake', 45, 'D23');
INSERT INTO patient VALUES ('P15', 'Doja Cat', 23, 'D19');
INSERT INTO patient VALUES ('P16', 'Harry Styles', 33, 'D13');
INSERT INTO patient VALUES ('P17', 'Dua Lipa', 28, 'D04');
INSERT INTO patient VALUES ('P18', 'Lizzo', 29, 'D12');
INSERT INTO patient VALUES ('P19', 'Kendrick Lamar', 38, 'D11');
INSERT INTO patient VALUES ('P20', 'Miley Cyrus', 48, 'D02');
INSERT INTO patient VALUES ('P21', 'Ozzy Osbourne', 19, 'D05');
INSERT INTO patient VALUES ('P22', 'Shakira', 44, 'D15');
INSERT INTO patient VALUES ('P23', 'Kermit Ruffins', 42, 'D06');
INSERT INTO patient VALUES ('P24', 'Eminem', 60, 'D17');
INSERT INTO patient VALUES ('P25', 'Rob Zombie', 70, 'D14');
INSERT INTO patient VALUES ('P26', 'Axl Rose', 66, 'D22');
INSERT INTO patient VALUES ('P27', 'Billy Corgan', 58, 'D16');
INSERT INTO patient VALUES ('P28', 'Justin Timberlake', 49, 'D18');
INSERT INTO patient VALUES ('P29', 'Karen O', 47, 'D23');
INSERT INTO patient VALUES ('P30', 'Cardi B', 33, 'D08');

COMMIT;

INSERT INTO timecard VALUES ('D01', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D02', '30-Jan-23', 7);
INSERT INTO timecard VALUES ('D03', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D04', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D05', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D06', '30-Jan-23', 4);
INSERT INTO timecard VALUES ('D07', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D08', '30-Jan-23', 2);
INSERT INTO timecard VALUES ('D09', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D10', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D11', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D12', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D13', '30-Jan-23', 10);
INSERT INTO timecard VALUES ('D14', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D15', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D16', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D17', '30-Jan-23', 12);
INSERT INTO timecard VALUES ('D19', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D20', '30-Jan-23', 1);
INSERT INTO timecard VALUES ('D21', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D23', '30-Jan-23', 8);
INSERT INTO timecard VALUES ('D01', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D02', '31-Jan-23', 4);
INSERT INTO timecard VALUES ('D03', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D04', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D05', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D06', '31-Jan-23', 6);
INSERT INTO timecard VALUES ('D07', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D08', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D10', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D11', '31-Jan-23', 10);
INSERT INTO timecard VALUES ('D13', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D14', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D15', '31-Jan-23', 11);
INSERT INTO timecard VALUES ('D17', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D18', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D19', '31-Jan-23', 3);
INSERT INTO timecard VALUES ('D20', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D21', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D22', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D23', '31-Jan-23', 8);
INSERT INTO timecard VALUES ('D01', '01-Feb-23', 9);
INSERT INTO timecard VALUES ('D02', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D03', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D04', '01-Feb-23', 5);
INSERT INTO timecard VALUES ('D05', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D06', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D07', '01-Feb-23', 7);
INSERT INTO timecard VALUES ('D08', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D09', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D10', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D11', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D12', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D13', '01-Feb-23', 10);
INSERT INTO timecard VALUES ('D14', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D15', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D16', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D17', '01-Feb-23', 1);
INSERT INTO timecard VALUES ('D18', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D19', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D20', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D21', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D22', '01-Feb-23', 4);
INSERT INTO timecard VALUES ('D23', '01-Feb-23', 8);
INSERT INTO timecard VALUES ('D02', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D03', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D04', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D05', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D06', '02-Feb-23', 3);
INSERT INTO timecard VALUES ('D07', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D08', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D10', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D11', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D12', '02-Feb-23', 9);
INSERT INTO timecard VALUES ('D13', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D15', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D16', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D18', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D19', '02-Feb-23', 6);
INSERT INTO timecard VALUES ('D20', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D21', '02-Feb-23', 8);
INSERT INTO timecard VALUES ('D22', '02-Feb-23', 12);
INSERT INTO timecard VALUES ('D01', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D03', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D04', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D05', '03-Feb-23', 11);
INSERT INTO timecard VALUES ('D06', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D08', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D09', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D10', '03-Feb-23', 3);
INSERT INTO timecard VALUES ('D11', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D13', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D14', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D15', '03-Feb-23', 6);
INSERT INTO timecard VALUES ('D16', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D17', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D18', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D20', '03-Feb-23', 4);
INSERT INTO timecard VALUES ('D21', '03-Feb-23', 8);
INSERT INTO timecard VALUES ('D23', '03-Feb-23', 8);

COMMIT;

INSERT INTO bed VALUES ('B01', 101, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B02', 102, 'Intensive Care Unit', 'P11', 'N06');
INSERT INTO bed VALUES ('B03', 103, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B04', 104, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B05', 105, 'Intensive Care Unit', 'P02', 'N04');
INSERT INTO bed VALUES ('B06', 106, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B07', 107, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B08', 108, 'Intensive Care Unit', 'P19', 'N04');
INSERT INTO bed VALUES ('B09', 109, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B10', 110, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B11', 101, 'Intensive Care Unit', 'P14', 'N01');
INSERT INTO bed VALUES ('B12', 102, 'Intensive Care Unit', 'P24', 'N09');
INSERT INTO bed VALUES ('B13', 104, 'Intensive Care Unit', 'P26', 'N06');
INSERT INTO bed VALUES ('B14', 106, 'Intensive Care Unit', 'P23', 'N16');
INSERT INTO bed VALUES ('B15', 108, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B16', 110, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B17', 111, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B18', 112, 'Intensive Care Unit', 'P07', 'N01');
INSERT INTO bed VALUES ('B19', 113, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B20', 114, 'Intensive Care Unit', NULL, NULL);
INSERT INTO bed VALUES ('B21', 201, 'Surgery', 'P01', 'N11');
INSERT INTO bed VALUES ('B22', 202, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B23', 203, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B24', 204, 'Surgery', 'P22', 'N15');
INSERT INTO bed VALUES ('B25', 205, 'Surgery', 'P27', 'N04');
INSERT INTO bed VALUES ('B26', 206, 'Surgery', 'P05', 'N06');
INSERT INTO bed VALUES ('B27', 207, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B28', 208, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B29', 209, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B30', 201, 'Surgery', 'P17', 'N02');
INSERT INTO bed VALUES ('B31', 203, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B32', 205, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B33', 207, 'Surgery', 'P20', 'N08');
INSERT INTO bed VALUES ('B34', 209, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B35', 210, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B36', 211, 'Surgery', 'P10', 'N09');
INSERT INTO bed VALUES ('B37', 212, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B38', 213, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B39', 214, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B40', 215, 'Surgery', NULL, NULL);
INSERT INTO bed VALUES ('B41', 1001, 'Rehabilitation', NULL, NULL);
INSERT INTO bed VALUES ('B42', 1002, 'Rehabilitation', NULL, NULL);
INSERT INTO bed VALUES ('B43', 1003, 'Rehabilitation', 'P04', 'N11');
INSERT INTO bed VALUES ('B44', 1003, 'Rehabilitation', 'P29', 'N15');
INSERT INTO bed VALUES ('B45', 1004, 'Rehabilitation', NULL, NULL);
INSERT INTO bed VALUES ('B46', 1004, 'Rehabilitation', NULL, NULL);
INSERT INTO bed VALUES ('B47', 1005, 'Rehabilitation', NULL, NULL);
INSERT INTO bed VALUES ('B48', 1006, 'Rehabilitation', 'P13', 'N02');
INSERT INTO bed VALUES ('B49', 1007, 'Rehabilitation', NULL, NULL);
INSERT INTO bed VALUES ('B50', 1008, 'Rehabilitation', NULL, NULL);
INSERT INTO bed VALUES ('B51', 1203, 'Long-Term Care', NULL, NULL);
INSERT INTO bed VALUES ('B52', 1212, 'Long-Term Care', NULL, NULL);
INSERT INTO bed VALUES ('B53', 1224, 'Long-Term Care', 'P08', 'N08');
INSERT INTO bed VALUES ('B54', 1233, 'Long-Term Care', NULL, NULL);
INSERT INTO bed VALUES ('B55', 1250, 'Long-Term Care', 'P30', 'N15');
INSERT INTO bed VALUES ('B56', 1203, 'Long-Term Care', NULL, NULL);
INSERT INTO bed VALUES ('B57', 1212, 'Long-Term Care', NULL, NULL);
INSERT INTO bed VALUES ('B58', 1224, 'Long-Term Care', 'P16', 'N14');
INSERT INTO bed VALUES ('B59', 1233, 'Long-Term Care', NULL, NULL);
INSERT INTO bed VALUES ('B60', 1250, 'Long-Term Care', NULL, NULL);

COMMIT;


SELECT 'Bed: '|| COUNT(*) AS Cnt FROM Bed
UNION
SELECT 'Nurse: '|| COUNT (*) AS Cnt FROM Nurse
UNION
SELECT 'Patient: '|| COUNT (*) AS Cnt FROM Patient
UNION
SELECT 'Physician: '|| COUNT (*) AS Cnt FROM Physician
UNION
SELECT 'Timecard: '|| COUNT (*) AS Cnt FROM Timecard;