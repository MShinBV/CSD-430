<%-- Miles Shinsato, 12/11/2026, CSD430-306J_2273_DD, Assignment 9.2 --%>
<%-- This jsp file will be used to show the results after deleting selected movie data and allow the user to delete additional movie data--%>


<%@ page import="beans.MovieBean" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %>

<%
  // Create a MovieBean and retrive movie IDs
  MovieBean movieBean = new MovieBean();

  // Retrieve the movie ID submitted from deleteMovies.jsp
  String selectedId = request.getParameter("movieId");

  // Check that a movie ID was provided before attempting deletion
  if (selectedId != null && !selectedId.isEmpty()) {

    // Convert the selected ID from a String to an integer
    int movieId = Integer.parseInt(selectedId);

    // Delete the selected movie record from the database
    movieBean.deleteMovie(movieId);
  }

  // Retrieve the IDs that still exist after the deletion
  List<Integer> movieIds = movieBean.getMovieIds();
%>

<!DOCTYPE html>
<html>
<head>
  <title>Movie Deletion Results</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<h1>Movie Deletion Results</h1>

<p>The selected movie record has been removed from the database.</p>

<p>Below are the movie records that currently remain in the database.</p>

<h2>Remaining Movie Records</h2>

<%-- Display all remaining movie records in an HTML table --%>
<table>
  <thead>
  <tr>
    <th>Movie ID</th>
    <th>Movie Title</th>
    <th>Release Year</th>
    <th>Genre</th>
    <th>Rating</th>
  </tr>
  </thead>

  <tbody>
  <%
    // Retrieve and showing all remaining movie records
    String sql = "SELECT id, movie_title, release_year, genre, rating " +
            "FROM miles_movies_data ORDER BY id";
    try (Connection connection = movieBean.getConnection();
         Statement statement = connection.createStatement();
         ResultSet results = statement.executeQuery(sql)) {
      while (results.next()) {
  %>
  <tr>

    <%-- Display each field from the current movie record --%>
    <td><%= results.getInt("id") %></td>
    <td><%= results.getString("movie_title") %></td>
    <td><%= results.getInt("release_year") %></td>
    <td><%= results.getString("genre") %></td>
    <td><%= results.getDouble("rating") %>/10</td>
  </tr>
  <%
      }
    }
  %>
  </tbody>
</table>

<h2>Delete Another Movie</h2>

<%-- Submit another selected movie ID to this same JSP page --%>
<form action="deleteResult.jsp" method="post">

  <label for="movieId">Movie ID:</label>

  <select name="movieId" id="movieId" required>
    <%
      // Populate the dropdown using only the IDs that still exist
      for (Integer id : movieIds) {
    %>
    <option value="<%= id %>"><%= id %></option>
    <%
      }
    %>
  </select>

  <%-- Disable the delete button when the database contains no remaining records --%>
  <button type="submit" <%= movieIds.isEmpty() ? "disabled" : "" %>>
    Delete Selected Movie
  </button>
</form>

<%
  // Display a message when all movie records have been deleted
  if (movieIds.isEmpty()) {
%>
<p>There are currently no movie records remaining in the database.</p>
<%
  }
%>

<%-- Provide navigation back to the deleteMovies.jso and index.jsp--%>
<p><a href="deleteMovies.jsp">Return to Delete Movies</a></p>
<p><a href="index.jsp">Back to Main Page</a></p>

</body>
</html>
