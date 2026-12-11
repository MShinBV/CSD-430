<%-- Miles Shinsato, 12/06/2026, CSD430-306J_2273_DD, Assignment 8.2 --%>
<%-- This jsp is file allows users to edit all information, except the Movie ID, and save to the database --%>


<%@ page import="beans.MovieBean" %>
<%@ page import="java.util.Map" %>

<%
  // Get the selected movie ID from the previous page
  int movieId = Integer.parseInt(request.getParameter("movieId"));

  // Create a MovieBean and retrieve the selected movie
  MovieBean movieBean = new MovieBean();
  Map<String, String> movie = movieBean.getMovieDetails(movieId);

  // Check whether the selected movie exists
  if (movie.isEmpty()) {
    response.sendError(404, "Movie not found.");
    return;
  }
%>

<!DOCTYPE html>
<html>
<head>
  <title>Edit Movie</title>

  <!-- Link to the external CSS stylesheet -->
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<h1>Edit Movie</h1>

<p>Update the movie information using the fields below.</p>

<!-- Form used to submit the updated movie information -->
<form action="updateResult.jsp" method="post">

  <!-- Display the movie ID without allowing changes -->
  <label for="movieId">Movie ID:</label>
  <input type="number" id="movieId" name="movieId"
         value="<%= movieId %>" readonly>

  <!-- Movie title -->
  <label for="movie_title">Movie Title:</label>
  <input type="text" id="movie_title" name="movie_title"
         value="<%= movie.get("title") %>" required>

  <!-- Release year -->
  <label for="release_year">Release Year:</label>
  <input type="number" id="release_year" name="release_year"
         value="<%= movie.get("year") %>" required>

  <!-- Movie genre -->
  <label for="genre">Genre:</label>
  <input type="text" id="genre" name="genre"
         value="<%= movie.get("genre") %>" required>

  <!-- Movie rating -->
  <label for="rating">Rating (1-10):</label>
  <input type="number" id="rating" name="rating"
         value="<%= movie.get("rating") %>"
         min="1" max="10" step="0.1" required>

  <!-- Submit the updated movie information -->
  <button type="submit">Save Changes</button>

</form>

<!-- Link back to the update selection page -->
<p><a href="updateMovies.jsp">Back to Movie Selection</a></p>

</body>
</html>
