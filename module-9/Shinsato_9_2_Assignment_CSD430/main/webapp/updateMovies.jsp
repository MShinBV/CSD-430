<%-- Miles Shinsato, 12/06/2026, CSD430-306J_2273_DD, Assignment 8.2 --%>
<%-- This jsp is file is to allow users to select a movie out of the database to update --%>


<%@ page import="beans.MovieBean" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
  <title>Update a Movie</title>

  <!-- Link to the external CSS stylesheet -->
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<h1>Update a Movie</h1>

<p>Select a movie ID below to update its information in the database.</p>

<h2>Select a Movie ID</h2>

<%
  // Create a MovieBean and retrieve all movie IDs
  MovieBean movieBean = new MovieBean();
  List<Integer> movieIds = movieBean.getMovieIds();
%>

<!-- Form used to select the movie that will be updated -->
<form action="editMovie.jsp" method="get">

  <label for="movieId">Movie ID:</label>

  <select name="movieId" id="movieId" required>

    <%
      // Add each movie ID to the dropdown menu
      for (Integer id : movieIds) {
    %>

    <option value="<%= id %>"><%= id %></option>

    <%
      }
    %>

  </select>

  <!-- Submit the selected movie ID -->
  <button type="submit">Select Movie</button>

</form>

<!-- Link back to the main page -->
<p><a href="index.jsp">Back to Main Page</a></p>

</body>
</html>
