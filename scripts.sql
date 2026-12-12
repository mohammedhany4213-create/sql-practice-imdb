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

