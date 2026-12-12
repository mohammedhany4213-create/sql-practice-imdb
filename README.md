<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:F5C518,100:121212&height=200&section=header&text=SQL%20Practice%20on%20IMDb&fontSize=42&fontColor=ffffff&fontAlignY=38" width="100%" alt="SQL Practice on IMDb"/>

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge&logo=databricks&logoColor=white)
![IMDb](https://img.shields.io/badge/Data-IMDb-F5C518?style=for-the-badge&logo=imdb&logoColor=black)

![Exercises](https://img.shields.io/badge/Exercises-150-8A2BE2?style=flat-square)
![Topics](https://img.shields.io/badge/Topics-20-00B894?style=flat-square)
![Status](https://img.shields.io/badge/Status-In%20Progress-FF8C00?style=flat-square)

**Learning T-SQL on IMDb data: from the first `SELECT` to window functions and indexes.**

</div>

---

## 🗺️ Roadmap

| Level | Topics |
|:---:|---|
| 🟢 **Basics** | `SELECT` · `WHERE` · `ORDER BY` · `LIKE` · `NULL` · Aggregates |
| 🟡 **Intermediate** | `GROUP BY` · `JOIN` · `CASE` · Strings · Subqueries · CTEs · Set operators |
| 🔴 **Advanced** | Window functions · Transactions · Views & Procedures · Indexes |

## 🧩 Database Schema

```mermaid
erDiagram
    Movies ||--o| Ratings : has
    Movies ||--o{ MovieGenres : has
    Genres ||--o{ MovieGenres : labels
    Movies {
        varchar tconst
        nvarchar title
        smallint startYear
        int runtimeMinutes
        nvarchar genres
    }
    Ratings {
        varchar tconst
        decimal averageRating
        int numVotes
    }
    Genres {
        int Id PK
        nvarchar Name
    }
    MovieGenres {
        varchar tconst PK
        int GenreId PK
    }
```

## 📂 Files

| File | Description |
|---|---|
| 🛠️ `imdb_load.sql` | Creates the `Imdb` database and loads the data |
| 📘 `imdb_sql_basics.sql` | Lessons with examples |
| 🏋️ `imdb_exercises.sql` | 150 exercises |
| `scripts.sql` | Solution for the exercises |

## 🚀 Getting Started

1. Download `title.basics.tsv.gz` and `title.ratings.tsv.gz` from [IMDb datasets](https://datasets.imdbws.com/)
2. Extract them to `C:\imdb\` (or change the path in `imdb_load.sql`)
3. Run `imdb_load.sql` in SSMS (SQL Server 2019 or later)
4. Run **part 0** of `imdb_exercises.sql`

> 📌 The data files are not included in this repository.

---

<div align="center">

<sub>Information courtesy of IMDb (https://www.imdb.com). Used with permission.</sub>

</div>
