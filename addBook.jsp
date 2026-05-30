<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Book</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family: Arial, sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: linear-gradient(135deg,#4facfe,#00f2fe);
}

.container{
    width:400px;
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

.input-group{
    margin-bottom:15px;
}

label{
    display:block;
    margin-bottom:5px;
    font-weight:bold;
    color:#555;
}

input{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;
}

input:focus{
    outline:none;
    border-color:#4facfe;
    box-shadow:0 0 5px rgba(79,172,254,0.5);
}

.btn{
    width:100%;
    padding:12px;
    border:none;
    border-radius:8px;
    background:#4facfe;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

.btn:hover{
    background:#007bff;
}

.home-link{
    text-align:center;
    margin-top:15px;
}

.home-link a{
    text-decoration:none;
    color:#007bff;
    font-weight:bold;
}

.home-link a:hover{
    text-decoration:underline;
}
</style>

</head>
<body>

<div class="container">

    <h2>Add New Book</h2>

    <form action="addBook" method="post">

        <div class="input-group">
            <label>Book ID</label>
            <input type="number" name="id" required>
        </div>

        <div class="input-group">
            <label>Book Name</label>
            <input type="text" name="name" required>
        </div>

        <div class="input-group">
            <label>Author Name</label>
            <input type="text" name="author" required>
        </div>

        <input type="submit" value="Add Book" class="btn">

    </form>

    <div class="home-link">
        <a href="index.jsp">Back to Home</a>
    </div>

</div>

</body>
</html>