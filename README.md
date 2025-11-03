**Spotify Music Data Analysis Using SQL**

---

## **Introduction**

This project focuses on analyzing the **Spotify track dataset** to uncover insights about music popularity, artist performance, and genre trends. Using SQL, the analysis explored how different attributes such as **popularity, duration, explicit content, and genre distribution** interact to reveal patterns in user preferences and music success.
The project demonstrates proficiency in **data extraction, transformation, and insight generation** using SQL queries of increasing complexity—from simple aggregations to advanced analytical window functions.

---

## **Relevance**

In today’s streaming-driven music industry, platforms like Spotify generate massive volumes of data that help artists, producers, and marketers understand listener behavior.
This project simulates the role of a **data analyst** in a real-world scenario, applying SQL to:

* Identify **top-performing artists and songs**.
* Examine **genre-level trends**.
* Explore **correlations between song features and popularity**.
* Utilize **window functions** and **CTEs** for advanced analytics.

Through this project, the objective was to strengthen **SQL querying, data interpretation, and storytelling skills**—all critical for data analyst and business intelligence roles.

---

## **Queries Used**

The analysis covered SQL tasks across multiple difficulty levels:

* Retrieve sample data and count unique genres.
* Identify explicit songs and average popularity.
* Count number of songs per genre.
* Find top popular songs and artists by average score.
* Compare explicit vs. non-explicit song distribution per genre.
* Identify the most popular song and album per category.
* Use **CTEs and Window Functions** (`RANK()`, `AVG() OVER()`) to rank songs by genre.
* Detect **multi-genre artists** and **most explicit genres**.
* Compute **artist averages above overall popularity** using subqueries.
* Extract **frequent words in song names** for title trend analysis.

---

## **Insights and Observations**

1. **Genre Performance:**
   Pop and acoustic genres dominated the dataset, reflecting their broad listener appeal.
   Hip-hop and EDM genres had higher proportions of explicit tracks, aligning with global streaming trends.

2. **Artist Popularity:**
   Several artists consistently maintained popularity scores well above the overall average, indicating a loyal listener base.
   Ranking queries helped identify top artists per genre—useful for marketing and playlist recommendations.

3. **Song Duration Trends:**
   Average track duration varied across genres; acoustic and instrumental songs tended to be shorter.

4. **Explicit Content Distribution:**
   Approximately one-fourth of the songs were marked as explicit, with higher prevalence in modern genres like hip-hop.

5. **Window Function Learnings:**
   Using **RANK()** provided deeper insights without losing row-level details.
   **SUM() OVER()** and **AVG() OVER()** enabled cumulative and comparative analysis—key takeaways for analytical SQL usage.

6. **Learnings from the Project:**

   * Improved understanding of **window functions**, **CTEs**, and **aggregate operations**.
   * Gained experience translating analytical objectives into SQL logic.
   * Enhanced ability to structure data-driven insights for real-world reporting.

---

## **Conclusion**

The Spotify SQL Analysis Project highlights how **SQL can transform raw data into actionable insights**. By applying analytical queries, the project uncovered patterns in song performance, listener preferences, and artist influence across genres.
It not only strengthened technical expertise in SQL but also built a strong foundation in **data-driven storytelling**, which is vital for any data analyst role.
