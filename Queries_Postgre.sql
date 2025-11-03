

SELECT * FROM spotify;


-- Find the top 10 most popular tracks on Spotify
SELECT popularity,name,album FROM spotify ORDER BY popularity DESC LIMIT 10;

-- Find the number of unique genres in the dataset
SELECT DISTINCT genre FROM spotify;

-- List all songs that are marked as explicit.
SELECT name,album FROM spotify WHERE explicit='TRUE';

-- Count how many songs exist for each genre
SELECT DISTINCT genre,COUNT(*) as Total_No_of_songs FROM spotify 
	GROUP BY genre
	ORDER BY Total_No_of_songs DESC;

-- Find the average song popularity across the entire dataset
SELECT AVG(popularity) FROM spotify;

-- Find the top 5 artists with the highest average popularity
SELECT DISTINCT artists, AVG(popularity) as AvgPopularity FROM spotify 
	 GROUP BY artists 
		  ORDER BY AvgPopularity DESC LIMIT 5;
          
 -- Calculate the average song duration (in minutes) by genre
 SELECT DISTINCT genre, ROUND(AVG((duration_ms/1000)/60),2) as AVGDuration_mins FROM spotify
	 GROUP BY genre;

--  Find the number of explicit vs. non-explicit songs per genre
SELECT genre, 
	   SUM(CASE WHEN explicit='TRUE' then 1 else 0 END) as EXPLICIT, 
       SUM(CASE WHEN explicit='FALSE' then 1 else 0 END) as NON_EXPLICIT 
       FROM spotify
       GROUP BY genre
       ORDER BY EXPLICIT;

-- Retrieve the most popular song per genre
SELECT s.genre,s.name,s.artists,s.popularity FROM spotify s
		INNER JOIN (
			SELECT genre,MAX(popularity) as Max_POP FROM spotify GROUP BY genre
		)m
		ON s.genre=m.genre AND s.popularity=m.Max_POP;

-- Identify artists who have more than 10 songs
SELECT artists, COUNT(*) AS No_of_songs FROM spotify 
		GROUP By artists HAVING COUNT(*)>10
		ORDER BY No_of_songs DESC;

--  Find the album with the highest average popularity
SELECT album, ROUND(AVG(popularity),2) as Avg_pop FROM spotify 
		GROUP BY album
		ORDER BY Avg_pop DESC LIMIT 1;

-- Find the top 3 genres with the highest average popularity.
SELECT genre, ROUND(AVG(popularity),2) as Avg_pop FROM spotify
		GROUP BY genre
		ORDER BY Avg_pop DESC LIMIT 3;

-- Identify the longest and shortest songs
SELECT name,artists, duration_ms FROM spotify 
			WHERE duration_ms=(SELECT MAX(duration_ms) FROM spotify)
			OR
			duration_ms=(SELECT MIN(duration_ms) FROM spotify);

--  Find artists who have songs in more than 3 genres.
SELECT artists, COUNT(DISTINCT genre) as genre_count FROM spotify
		GROUP BY artists HAVING COUNT(DISTINCT genre)>3;

-- Determine the genre with the highest percentage of explicit songs.
SELECT genre,ROUND((100*SUM(CASE WHEN explicit='TRUE' THEN 1 ELSE 0 END))/COUNT(*)) AS Exp_percent 
		FROM spotify 
		GROUp BY genre
		ORDER BY Exp_percent DESC LIMIT 1;

-- Find the most common words in song names.
SELECT word,COUNT(*) AS frequency FROM (SELECT UNNEST(STRING_TO_ARRAY(LOWER(name),''))AS word FROM spotify)words
		GROUP BY word ORDER BY frequency DESC LIMIT 10;

-- Rank songs within each genre by popularity.
SELECT name,artists, genre,popularity, RANK() OVER (
		PARTITION BY genre ORDER BY popularity DESC
		) AS genre_rank
		FROM spotify;

-- Identify artists whose average popularity is above overall average
WITH avg_all AS (
    SELECT AVG(popularity) AS overall_avg
    FROM spotify
)
SELECT 
    s.artists,
    ROUND(AVG(s.popularity), 2) AS artist_avg
FROM spotify s
GROUP BY s.artists
HAVING AVG(s.popularity) > (SELECT overall_avg FROM avg_all)
ORDER BY artist_avg DESC;


		