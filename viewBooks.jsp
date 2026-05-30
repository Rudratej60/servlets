<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*,com.library.Book" %>

<%@ page import="java.util.*,com.library.Book" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Books</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: Arial, sans-serif;
}

body{
    background: linear-gradient(135deg,#4facfe,#00f2fe);
    min-height:100vh;
    padding:40px;
}

.container{
    width:90%;
    max-width:900px;
    margin:auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:#333;
    margin-bottom:25px;
}

table{
    width:100%;
    border-collapse:collapse;
}

table th{
    background:#4facfe;
    color:white;
    padding:15px;
    font-size:18px;
}

table td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

table tr:nth-child(even){
    background:#f5f5f5;
}

table tr:hover{
    background:#e8f4ff;
    transition:0.3s;
}

.home-btn{
    display:block;
    width:180px;
    margin:25px auto 0;
    text-align:center;
    text-decoration:none;
    background:#4facfe;
    color:white;
    padding:12px;
    border-radius:8px;
    font-size:16px;
    font-weight:bold;
    transition:0.3s;
}

.home-btn:hover{
    background:#007bff;
}

.empty{
    text-align:center;
    color:red;
    font-size:18px;
    margin-top:20px;
}
</style>

</head>
<body>

<div class="container">

    <h2>Library Book List</h2>

    <table>
        <tr>
            <th>Book ID</th>
            <th>Book Name</th>
            <th>Author</th>
        </tr>

        <%
        ArrayList<Book> books =
        (ArrayList<Book>)request.getAttribute("books");

        if(books != null && !books.isEmpty()){
            for(Book b : books){
        %>

        <tr>
            <td><%= b.getId() %></td>
            <td><%= b.getName() %></td>
            <td><%= b.getAuthor() %></td>
        </tr>

        <%
            }
        } else {
        %>

        <tr>
            <td colspan="3" class="empty">
                No Books Available
            </td>
        </tr>

        <%
        }
        %>

    </table>

    <a href="index.jsp" class="home-btn">
         Back to Home
    </a>

</div>

</body>
</html>