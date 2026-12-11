<%-- Miles Shinsato, 12/11/2026, CSD430-306J_2273_DD, Assignment 9.2 --%>
<%-- This jsp file will be used to allow a user to delete movie data for a selected movie ID --%>


<%@ page import="beans.MovieBean" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.Statement" %>
<%@ page import="java.sql.ResultSet" %>

<%
    // Create a MovieBean and retrieve the movie IDs
    MovieBean movieBean = new MovieBean();
    List<Integer> movieIds = movieBean.getMovieIds();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Delete Movies</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<h1>Delete Movie Records</h1>

<p>Select a movie ID from the dropdown to remove that record from the database.</p>

<h2>Current Movie Records</h2>


<%-- Display the current database records in an HTML table --%>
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
            // Retrieve and display all movie records
            String sql = "SELECT id, movie_title, release_year, genre, rating " +
                         "FROM miles_movies_data ORDER BY id";
            try (Connection connection = movieBean.getConnection();
                 Statement statement = connection.createStatement();
                 ResultSet results = statement.executeQuery(sql)) {
                while (results.next()) {
        %>
        <tr>

            <%-- Display the values from the current database record --%>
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

<h2>Select a Movie to Delete</h2>

<%-- Send the selected movie ID to deleteResult.jsp for processing --%>
<form action="deleteResult.jsp" method="post">
    <label for="movieId">Movie ID:</label>

    <select name="movieId" id="movieId" required>
        <%
            // Populate the dropdown with the remaining movie IDs
            for (Integer id : movieIds) {
        %>
        <option value="<%= id %>"><%= id %></option>
        <%
            }
        %>
    </select>

    <%-- Disable the button when no movie records remain to be deleted --%>
    <button type="submit" <%= movieIds.isEmpty() ? "disabled" : "" %>>
        Delete Selected Movie
    </button>
</form>

<%-- Linking back to index.jsp --%>
<p><a href="index.jsp">Back to Main Page</a></p>

</body>
</html>
