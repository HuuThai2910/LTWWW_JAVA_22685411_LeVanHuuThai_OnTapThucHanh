<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Document</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            width: 1140px;
            margin: 0 auto;
        }

        select {
            padding: 4px 10px;
            border: 2px solid black;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 30px;

        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px 15px;
            text-align: center;
        }

        th {
            background-color: #f2f2f2;
            font-weight: bold;
        }

        a {
            text-decoration: none;
            color: #007bff;
            margin-bottom: 20px;
        }

        a:hover {
            text-decoration: underline;
        }



        .top-bar input[type="text"] {
            padding: 5px 10px;
            margin-right: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .top-bar button, .top-bar a {
            padding: 6px 12px;
            margin-left: 5px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            color: white;
            background-color: #007bff;
        }

        .top-bar button {
            background-color: #6c757d;
        }

        .action-buttons form {
            display: inline;
        }

    </style>
</head>
<body>
<h1 style="text-align: center">List Lectures</h1>
<c:if test="${empty lectures}">
    <h2>No Lectures</h2>
</c:if>
<a href="/courses" style="float: right">Back</a>
<c:if test="${not empty lectures}">
    <table border="1">
        <tr>
            <th>Lecture ID</th>
            <th>Lecture Name</th>
            <th>Specialization</th>
            <th>Email</th>
        </tr>
        <c:forEach var="lecture" items="${lectures}">
            <tr>
                <td>${lecture.id}</td>
                <td>${lecture.lectureName}</td>
                <td>${lecture.specialization}</td>
                <td>${lecture.email}</td>
            </tr>
        </c:forEach>
    </table>
</c:if>
</body>
</html>