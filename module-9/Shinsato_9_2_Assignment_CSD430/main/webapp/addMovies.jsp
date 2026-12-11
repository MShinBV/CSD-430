<%-- Miles Shinsato, 11/29/2026, CSD430-306J_2273_DD, Assignment 7.2 --%>
<%-- This jsp is file is to allow users to add new movies to the database --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
  <title>Add a Movie</title>

  <!-- Link to the external CSS stylesheet -->
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<h1>Add a Movie</h1>

<p>Enter the movie details below to add a new record to the database.</p>

<!-- Form for entering a new movie -->
<form action="tableReadMovies.jsp" method="post">

  <!-- Movie title -->
  <label for="movie_title">Movie Title:</label>
  <input type="text" id="movie_title" name="movie_title" required>

  <!-- Release year -->
  <label for="release_year">Release Year:</label>
  <input type="number" id="release_year" name="release_year" required>

  <!-- Movie genre -->
  <label for="genre">Genre:</label>
  <input type="text" id="genre" name="genre" required>

  <!-- Movie rating -->
  <label for="rating">Rating (1-10):</label>
  <input type="number" id="rating" name="rating"
         min="1" max="10" step="0.1" required>

  <!-- Submit the form -->
  <button type="submit">Add Movie</button>

</form>

<!-- Link back to the main page -->
<p><a href="index.jsp">Back to Main Page</a></p>

</body>
</html>
