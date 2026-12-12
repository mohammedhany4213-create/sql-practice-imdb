/* قبل التشغيل: حمّل title.basics.tsv.gz و title.ratings.tsv.gz
   من https://datasets.imdbws.com/ وفكهم في C:\imdb\   */
IF DB_ID('Imdb') IS NULL CREATE DATABASE Imdb;
GO
USE Imdb;
GO
DROP TABLE IF EXISTS Movies, Ratings, StagingBasics;

/* جدول مؤقت: كله نص، لأن الملف بيكتب \N مكان القيمة الفاضية */
CREATE TABLE StagingBasics (
    tconst         nvarchar(20),
    titleType      nvarchar(50),
    primaryTitle   nvarchar(2000),
    originalTitle  nvarchar(2000),
    isAdult        nvarchar(20),
    startYear      nvarchar(20),
    endYear        nvarchar(20),
    runtimeMinutes nvarchar(20),
    genres         nvarchar(200)
);

CREATE TABLE Ratings (
    tconst        varchar(12)  NOT NULL,
    averageRating decimal(3,1) NOT NULL,
    numVotes      int          NOT NULL
);
GO

BULK INSERT StagingBasics FROM 'C:\imdb\title.basics.tsv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '\t', ROWTERMINATOR = '0x0a',
      CODEPAGE = '65001', TABLOCK);

BULK INSERT Ratings FROM 'C:\imdb\title.ratings.tsv'
WITH (FIRSTROW = 2, FIELDTERMINATOR = '\t', ROWTERMINATOR = '0x0a',
      CODEPAGE = '65001', TABLOCK);
GO

/* بناخد الأفلام بس عشان الداتا تبقى أصغر */
SELECT CAST(tconst AS varchar(12))             AS tconst,
       CAST(primaryTitle AS nvarchar(500))     AS title,
       TRY_CAST(startYear AS smallint)         AS startYear,
       TRY_CAST(runtimeMinutes AS int)         AS runtimeMinutes,
       CAST(NULLIF(genres, '\N') AS nvarchar(200)) AS genres
INTO Movies
FROM StagingBasics
WHERE titleType = 'movie' AND isAdult = '0';

DROP TABLE StagingBasics;
GO

/* من غير indexes عن قصد، عشان تعملهم إنت وتشوف الفرق */
SELECT TOP 20 m.title, m.startYear, r.averageRating, r.numVotes
FROM Movies m
JOIN Ratings r ON r.tconst = m.tconst
WHERE r.numVotes > 100000
ORDER BY r.averageRating DESC;
