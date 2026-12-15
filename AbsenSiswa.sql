IF DB_ID('AbsenSiswa') IS NULL
    CREATE DATABASE AbsenSiswa;
GO

USE AbsenSiswa;
GO

DROP VIEW IF EXISTS vw_AbsenSiswa;
IF OBJECT_ID('Absen') IS NOT NULL DROP TABLE Absen;
IF OBJECT_ID('Siswa') IS NOT NULL DROP TABLE Siswa;
GO

CREATE TABLE Siswa (
    SiswaID VARCHAR(16) PRIMARY KEY,
    Nama VARCHAR(50) NOT NULL,
    Kelas VARCHAR(10),
    Asal VARCHAR(50)
);

CREATE TABLE Absen (
    AbsenID INT IDENTITY(1001,1) PRIMARY KEY,
    SiswaID VARCHAR(16) NOT NULL,
    Tanggal DATE NOT NULL,
    Status VARCHAR(10) NOT NULL
        CHECK (Status IN ('Hadir', 'Izin', 'Sakit', 'Alfa')),
    FOREIGN KEY (SiswaID) REFERENCES Siswa(SiswaID),
    UNIQUE (SiswaID, Tanggal)
);
GO

INSERT INTO Siswa (SiswaID, Nama, Kelas, Asal) VALUES
('P01', 'Abidin', '4B', 'Jakarta'),
('P02', 'Saiful', '4B', 'Jakarta'),
('P03', 'Izal', '5B', 'Padang'),
('P04', 'Asep', '5B', 'Bandung'),
('P05', 'Mocktar', '6B', 'Bekasi'),
('P06', 'Josep', '6B', 'Gunungkidul');

INSERT INTO Absen (SiswaID, Tanggal, Status) VALUES
('P01', '2026-12-08', 'Hadir'),
('P02', '2026-12-08', 'Izin'),
('P03', '2026-12-08', 'Hadir'),
('P04', '2026-12-08', 'Sakit'),
('P05', '2026-12-08', 'Hadir'),
('P06', '2026-12-08', 'Alfa');
GO

-- View gabungan siswa + absen
CREATE VIEW vw_AbsenSiswa AS
SELECT
    a.AbsenID,
    s.SiswaID,
    s.Nama,
    s.Kelas,
    s.Asal,
    a.Tanggal,
    a.Status
FROM Absen a
JOIN Siswa s ON s.SiswaID = a.SiswaID;
GO

-- Cek hasil
SELECT * FROM vw_AbsenSiswa
ORDER BY Tanggal, Nama;