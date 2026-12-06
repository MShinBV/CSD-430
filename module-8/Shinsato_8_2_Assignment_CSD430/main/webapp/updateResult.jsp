<%-- Miles Shinsato, 12/06/2026, CSD430-306J_2273_DD, Assignment 8.2 --%>
<%-- This jsp is file shows the updated information that the user input on editMovie.jsp --%>


<%@ page import="beans.MovieBean" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>

<%
  // Get the updated movie information from the form
  int movieId = Integer.parseInt(request.getParameter("movieId"));
  String title = request.getParameter("movie_title");
  int year = Integer.parseInt(request.getParameter("release_year"));
  String genre = request.getParameter("genre");
  double rating = Double.parseDouble(request.getParameter("rating"));

  // Create a MovieBean to update the database
  MovieBean movieBean = new MovieBean();

  // Save the updated movie information
  movieBean.updateMovie(movieId, title, year, genre, rating);
%>

<!DOCTYPE html>
<html>
<head>
  <title>Updated Movie Results</title>

  <!-- Link to the external CSS stylesheet -->
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<h1>Movie Successfully Updated</h1>

<p>The following movie record has been updated in the CSD430 database.</p>

<h2>Updated Movie Details</h2>

<!-- Table displaying the updated movie record -->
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
    // SQL query to retrieve the updated movie
    String sql = "SELECT id, movie_title, release_year, genre, rating " +
            "FROM miles_movies_data WHERE id = ?";

    // Connect to the database and retrieve the updated record
    try (Connection connection = movieBean.getConnection();
         PreparedStatement statement = connection.prepareStatement(sql)) {

      // Set the selected movie ID in the query
      statement.setInt(1, movieId);

      // Run the query
      try (ResultSet results = statement.executeQuery()) {

        // Display the updated movie information
        if (results.next()) {
  %>

  <tr>
    <td><%= results.getInt("id") %></td>
    <td><%= results.getString("movie_title") %></td>
    <td><%= results.getInt("release_year") %></td>
    <td><%= results.getString("genre") %></td>
    <td><%= results.getDouble("rating") %>/10</td>
  </tr>

  <%
        }
      }
    }
  %>
  </tbody>
</table>

<!-- Links to other project pages -->
<p><a href="updateMovies.jsp">Update Another Movie</a></p>
<p><a href="index.jsp">Back to Main Page</a></p>

</body>
</html>
