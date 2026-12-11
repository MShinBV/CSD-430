<%-- Miles Shinsato, 11/29/2026, CSD430-306J_2273_DD, Assignment 7.2 --%>
<%-- This jsp is to allow the entire movie database to show as a table --%>

<%@ page import="beans.MovieBean" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>

<%
    // Create a MovieBean to connect to the database
    MovieBean movieBean = new MovieBean();

    // Check whether the form was submitted
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        // Get the movie details entered in the form
        String title = request.getParameter("movie_title");
        String yearText = request.getParameter("release_year");
        String genre = request.getParameter("genre");
        String ratingText = request.getParameter("rating");

        // Convert the year and rating into numbers
        int year = Integer.parseInt(yearText);
        double rating = Double.parseDouble(ratingText);

        // Add the new movie to the database
        movieBean.addMovie(title, year, genre, rating);

        // Redirect to prevent the form from being submitted again on refresh
        response.sendRedirect("readMovies.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Movie Database - All Records</title>

    <!-- Link to the external CSS stylesheet -->
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<h1>Movie Database</h1>

<h2>All Movie Records</h2>

<p>The following table displays all movie records currently stored in the CSD430 database.</p>

<!-- Table displaying all movie records -->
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
        // SQL query to retrieve all movie records
        String sql = "SELECT id, movie_title, release_year, genre, rating " +
                "FROM miles_movies_data ORDER BY id";

        // Connect to the database and retrieve the records
        try (Connection connection = movieBean.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet results = statement.executeQuery()) {

            // Display each movie record in the table
            while (results.next()) {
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
    %>
    </tbody>
</table>

<!-- Links to other project pages -->
<p><a href="addMovies.jsp">Add Another Movie</a></br>
<a href="readMovies.jsp">Back to Movie List</a></br>
<a href="index.jsp">Back to Main Page</a></p>

</body>
</html>
