/* =====================================================
   أساسيات SQL على داتا IMDb (بعد ما تشغّل imdb_load.sql)
   حدد query واحدة ودوس F5. افهم المثال وبعدين حل التمرين.
   ===================================================== */
USE Imdb;
GO

/* ---------- 1) SELECT و TOP ---------- */
-- اختار الأعمدة اللي محتاجها بس، لأن * بيقرا ويبعت داتا زيادة
SELECT TOP 10 title, startYear FROM Movies;
-- تمرين: هات أول 20 فيلم باسمه ومدته.


/* ---------- 2) WHERE ---------- */
-- بيفلتر الصفوف. AND / OR / BETWEEN / IN
SELECT title, startYear FROM Movies
WHERE startYear BETWEEN 1990 AND 1999 AND runtimeMinutes > 180;
-- تمرين: أفلام 2000 أو 2010 أو 2020 اللي أقل من 90 دقيقة.


/* ---------- 3) ORDER BY ---------- */
-- من غيره الترتيب مش مضمون أبدًا
SELECT TOP 10 title, runtimeMinutes FROM Movies
ORDER BY runtimeMinutes DESC;
-- تمرين: أقدم 10 أفلام (استبعد اللي سنته NULL).


/* ---------- 4) LIKE و DISTINCT ---------- */
SELECT title FROM Movies WHERE title LIKE 'The %';   -- % يعني أي عدد حروف
SELECT DISTINCT startYear FROM Movies ORDER BY startYear;  -- من غير تكرار
-- تمرين: الأفلام اللي في اسمها كلمة Love.


/* ---------- 5) NULL ---------- */
-- NULL يعني "مش معروف"، فـ = NULL مابترجعش حاجة، استخدم IS NULL
SELECT COUNT(*) FROM Movies WHERE runtimeMinutes IS NULL;
SELECT TOP 10 title, ISNULL(genres, 'Unknown') AS genres FROM Movies;
-- تمرين: كام فيلم مالوش سنة إنتاج؟


/* ---------- 6) Aggregate Functions ---------- */
-- بتلخص صفوف كتير في قيمة واحدة، وبتتجاهل الـ NULL
SELECT COUNT(*) AS total, AVG(runtimeMinutes) AS avgRuntime,
       MIN(startYear) AS firstYear, MAX(startYear) AS lastYear
FROM Movies;
-- تمرين: متوسط التقييم وأعلى عدد أصوات من Ratings.


/* ---------- 7) GROUP BY و HAVING ---------- */
-- WHERE بيفلتر الصفوف قبل التجميع، و HAVING بيفلتر المجموعات بعده
SELECT startYear, COUNT(*) AS movies
FROM Movies
WHERE startYear >= 2000
GROUP BY startYear
HAVING COUNT(*) > 5000
ORDER BY startYear;
-- تمرين: متوسط مدة الأفلام لكل سنة من 1980.


/* ---------- 8) JOIN ---------- */
-- INNER JOIN: اللي ليه مقابل في الجدولين بس
SELECT TOP 10 m.title, r.averageRating, r.numVotes
FROM Movies m
JOIN Ratings r ON r.tconst = m.tconst
ORDER BY r.numVotes DESC;

-- LEFT JOIN: كل الأفلام، حتى اللي مالهاش تقييم (هيطلع NULL)
SELECT COUNT(*) AS unrated
FROM Movies m
LEFT JOIN Ratings r ON r.tconst = m.tconst
WHERE r.tconst IS NULL;
-- تمرين: أعلى 10 أفلام تقييمًا من سنة 2020 وعليها أكتر من 50 ألف صوت.


/* ---------- 9) CASE ---------- */
-- if / else جوه الـ query
SELECT TOP 20 title, runtimeMinutes,
       CASE WHEN runtimeMinutes IS NULL THEN 'Unknown'
            WHEN runtimeMinutes < 90  THEN 'Short'
            WHEN runtimeMinutes <= 150 THEN 'Normal'
            ELSE 'Long' END AS lengthType
FROM Movies;
-- تمرين: قسّم التقييمات لـ Bad / Good / Great واعد كل قسم.


/* ---------- 10) Subquery و CTE ---------- */
-- query جوه query
SELECT COUNT(*) FROM Ratings
WHERE averageRating > (SELECT AVG(averageRating) FROM Ratings);

-- CTE: بتدي للـ query اسم عشان الكود يتقري أسهل
WITH Popular AS (
    SELECT tconst, averageRating FROM Ratings WHERE numVotes > 100000
)
SELECT TOP 10 m.title, p.averageRating
FROM Popular p
JOIN Movies m ON m.tconst = p.tconst
ORDER BY p.averageRating DESC;
-- تمرين: الأفلام اللي مدتها أطول من المتوسط.


/* ---------- 11) Window Functions ---------- */
-- بتحسب على مجموعة من غير ما تضم الصفوف زي GROUP BY
WITH Ranked AS (
    SELECT m.title, m.startYear, r.averageRating,
           ROW_NUMBER() OVER (PARTITION BY m.startYear
                              ORDER BY r.averageRating DESC) AS rn
    FROM Movies m
    JOIN Ratings r ON r.tconst = m.tconst
    WHERE r.numVotes > 50000
)
SELECT title, startYear, averageRating FROM Ranked
WHERE rn = 1 ORDER BY startYear;
-- تمرين: أعلى 3 أفلام من حيث الأصوات في كل سنة من 2015.


/* ---------- 12) STRING_SPLIT ---------- */
-- genres متخزنة 'Action,Drama' وده تصميم مش كويس، فبنفكها
SELECT g.value AS genre, COUNT(*) AS movies
FROM Movies m
CROSS APPLY STRING_SPLIT(m.genres, ',') g
GROUP BY g.value
ORDER BY movies DESC;
-- تمرين: متوسط التقييم لكل genre.


/* ---------- 13) CREATE TABLE و Constraints ---------- */
-- القيود بتخلي الـ database نفسها ترفض الداتا الغلط
CREATE TABLE Watchlist (
    Id      int IDENTITY PRIMARY KEY,
    Title   nvarchar(500) NOT NULL,
    Watched bit NOT NULL DEFAULT 0,
    MyScore int NULL CHECK (MyScore BETWEEN 1 AND 10)
);
CREATE TABLE WatchNotes (
    Id          int IDENTITY PRIMARY KEY,
    WatchlistId int NOT NULL REFERENCES Watchlist(Id),  -- Foreign Key
    Note        nvarchar(500) NOT NULL
);
GO


/* ---------- 14) INSERT / UPDATE / DELETE ---------- */
INSERT INTO Watchlist (Title)
SELECT TOP 5 m.title FROM Movies m
JOIN Ratings r ON r.tconst = m.tconst
ORDER BY r.numVotes DESC;

UPDATE Watchlist SET Watched = 1, MyScore = 9 WHERE Id = 1;
DELETE FROM Watchlist WHERE Id = 2;
SELECT * FROM Watchlist;
-- مهم: UPDATE أو DELETE من غير WHERE بيأثر على الجدول كله
-- تمرين: جرّب تحط MyScore = 20 واقرا الـ error.


/* ---------- 15) Transaction ---------- */
-- يا كل الخطوات تتنفذ يا ولا واحدة
BEGIN TRANSACTION;
    DELETE FROM Watchlist;
    SELECT COUNT(*) FROM Watchlist;   -- صفر
ROLLBACK;                             -- رجّع كل حاجة (COMMIT بيثبّت)
SELECT COUNT(*) FROM Watchlist;
GO


/* ---------- 16) View ---------- */
-- query محفوظة باسم
CREATE OR ALTER VIEW RatedMovies AS
SELECT m.tconst, m.title, m.startYear, r.averageRating, r.numVotes
FROM Movies m
JOIN Ratings r ON r.tconst = m.tconst;
GO
SELECT TOP 10 * FROM RatedMovies ORDER BY numVotes DESC;


/* ---------- 17) Indexes ---------- */
SET STATISTICS IO ON;
SELECT title FROM Movies WHERE startYear = 1994;
GO
CREATE INDEX IX_Movies_Year ON Movies(startYear) INCLUDE (title);
GO
SELECT title FROM Movies WHERE startYear = 1994;
-- قارن الـ logical reads: الأول قرا الجدول كله، والتاني راح لسنة 1994 على طول
-- (لو عملت الـ index ده قبل كده، امسح سطر CREATE)
