USE Imdb ;
GO

/* ================= 1) SELECT & TOP Solutions ================= */
--1
--SELECT TOP 10 * FROM Movies ;

--2
--SELECT TOP 25 title , startYear FROM Movies ;

--3
--SELECT title , CAST(runtimeMinutes / 60.0 AS decimal(6 , 2)) AS Hours FROM Movies ;

--4
--SELECT CONCAT(title , '(' , startYear , ')') AS TitleWithYear FROM Movies ;

--5
--SELECT title , YEAR(GETDaTE()) - startYear AS Age FROM Movies ;

--6
--SELECT TOP 1 PERCENT * FROM Ratings
--ORDER BY averageRating DESC, numVotes DESC;

/*================End of excercise (1) ==============*/



/* ================= 2) WHERE Solutions ================= */

--7
--SELECT * FROM Movies
--WHERE startYear = 2010 ;

--8
--SELECT * FROM Movies
--WHERE startYear BETWEEN 1950 AND 1960;

--9
--SELECT * FROM Movies
--WHERE runtimeMinutes > 200 ;

--10
--SELECT * FROM Movies
--WHERE startYear IN(1994, 1999, 2008);

--11
--SELECT * FROM Movies
--WHERE startYear > 2000 AND runtimeMinutes BETWEEN 80 AND 100 ;

--12
--SELECT * FROM Movies
--WHERE startYear NOT BETWEEN 1900 AND 2000 ;

--13
--SELECT * FROM Ratings
--WHERE averageRating >= 9 AND numVotes >= 1000 ;

--14
--SELECT * FROM Movies
--WHERE startYear IN(2020 , 2021) AND runtimeMinutes < 60 ;


/*================End of excercise (2) ==============*/

/* ================= 3) ORDER BY و DISTINCT Solution ================= */

--15
--SELECT TOP 20 * FROM Movies 
--ORDER BY runtimeMinutes DESC ;

--16
--SELECT TOP 20 * FROM Movies
--WHERE runtimeMinutes IS NOT NULL 
--ORDER BY runtimeMinutes ASC ;

--17
--SELECT * FROM Movies
--ORDER BY title ASC , startYear DESC ;

--18
--SELECT TOP 10 m.title , r.numVotes
--FROM Movies m 
--JOIN Ratings r ON r.tconst = m.tconst 
--ORDER BY r.numVotes DESC ;

--19
--SELECT DISTINCT startYear FROM Movies 
--ORDER BY startYear  ;

--20
--SELECT DISTINCT averageRating FROM Ratings
--ORDER BY averageRating ;

--21
--DECLARE @Page int = 3, @PageSize int = 20;
--SELECT * FROM Movies
--ORDER BY title , tconst
--OFFSET (@Page - 1 ) * @PageSize ROWS
--FETCH NEXT @PageSize ROWS ONLY ;

/*================End of excercise (3) ==============*/

/* ================= 4) LIKE Solution ================= */

--22
--SELECT * FROM Movies
--WHERE title LIKE '*%' ;

--23
--SELECT * FROM Movies
--WHERE title LIKE '%Man' ;

--24
--SELECT * FROM Movies
--WHERE title LIKE '%night%' ;

--25
--SELECT * FROM Movies
--WHERE LEN(title) = 4;

--26
--SELECT * FROM Movies
--WHERE title LIKE '[0-9]%' ;

--27
--SELECT * FROM Movies
--WHERE title LIKE '[A-C]%' ;

--28
--SELECT * FROM Movies
--WHERE title LIKE '%[%]%' ;

/*================End of excercise (4) ==============*/

/* ================= 5) NULL Solution ================= */

--29
--SELECT COUNT(*) AS filmWithNORunTime FROM Movies
--WHERE runtimeMinutes IS NULL ;

--30
--SELECT COUNT(*) AS filmWithNoGenres FROM Movies
--WHERE genres IS NULL ;

--31
--SELECT title, ISNULL(runtimeMinutes , 0) AS runtimeMinutes
--FROM Movies ;

--32
--SELECT title,COALESCE(runtimeMinutes, 0) AS runtimeMinutes
--FROM Movies;

--33
--SELECT * FROM Movies 
--WHERE startYear IS NOT NULL 
--AND runtimeMinutes IS NULL ;

--34
--SELECT COUNT(*) AS NumFilms FROM Movies  ; --754357
--SELECT COUNT(runtimeMinutes) AS NumFilmsWithRuntime FROM Movies --486630  ;

--35
--SELECT AVG(runtimeMinutes * 1.0) AS AverageRuntime FROM Movies ; --90.013829
--SELECT AVG(ISNULL(runtimeMinutes , 0) * 1.0) AS AverageRuntimeAfterISNULL FROM Movies ; --58.067241
--The AVG Before ISNULL skips the film with NULL runtime but after set the it to 0 it calculates the total over the real number

/*================End of excercise (5) ==============*/

/* ================= 6) Aggregates Solution ================= */

--36
--SELECT COUNT(*) AS NumFilms FROM Movies

--37
--SELECT MAX(runtimeMinutes) AS LongestRuntime FROM Movies;
--SELECT MIN(runtimeMinutes) AS ShortestRunTime FROM Movies;

--38
--SELECT CAST(AVG(averageRating * 1.0) AS decimal(10 , 2) ) AS AverageRating
--FROM Ratings ;

--39
--SELECT SUM(CAST(numVotes AS BIGINT)) AS NumberOfVotes FROM Ratings ;

--40
--SELECT COUNT(DISTINCT startYear) AS DistinctYearsNum 
--FROM Movies;

--41
--SELECT COUNT(*) AS FilmsOf2015,
--CAST(AVG(runtimeMinutes * 1.0) AS DECIMAL(10, 2)) AS AverageRunTime
--FROM Movies
--WHERE startYear = 2015;


/*================End of excercise (6) ==============*/