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
        }

        a:hover {
            text-decoration: underline;
        }

        /* Top row: search and add */
        .top-bar {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 15px;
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

        .delete-link {
            background: none;
            border: none;
            color: #007bff;
            padding: 0;
            font: inherit;
            cursor: pointer;
            text-decoration: none;
            margin-top: 5px;
        }

        .delete-link:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<h1 style="text-align: center">List Employees</h1>
<div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px">
    <form action="/employees" method="get"
          style="display: flex; align-items: center; gap: 10px">
        <label>Company:</label>
        <select name="companyId" onchange="this.form.submit()">
            <option value="-1" ${companyId == -1 ? "selected" : ""}>All</option>
            <c:forEach var="company" items="${companies}">
                <option value="${company.id}" ${companyId == company.id ? "selected" : ""}>${company.name}</option>
            </c:forEach>
        </select>
    </form>
    <a href="/employees/add"
       style=" background-color: #007bff; color: white; padding: 6px 5px; border-radius: 5px">Add
        new employee</a>
</div>
<form action="/employees" method="post"
      style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px">
    <div style="display: flex; align-items: center; gap: 10px">
        <label>From date: </label>
        <input type="date" value="${fromDate}" name="fromDate">
        <label>To date: </label>
        <input type="date" value="${toDate}" name="toDate">
        <button type="submit" name="action" value="searchDate">Search</button>
    </div>
    <div style="display: flex; align-items: center; gap: 10px">
        <label>Enter keyword</label>
        <input name="keyWord" value="${keyWord}">
        <button type="submit" name="action" value="searchKeyWord">Search
        </button>
        <a href="/employees"
           style="background-color: #f0f0f0; border: 1px solid black; padding: 0 6px; color: black">Reset</a>
    </div>
</form>

<c:if test="${empty employees}">
    <h2>This company has no employees.</h2>
</c:if>
<c:if test="${not empty employees}">
    <table border="1">
        <tr>
            <th>STT</th>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Gender</th>
            <th>Date of birth</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Action</th>
        </tr>
        <c:forEach var="emp" items="${employees}">
            <tr>
                <td>${employees.indexOf(emp) + 1}</td>
                <td>${emp.firstName}</td>
                <td>${emp.lastName}</td>
                <td>${emp.gender.toString()}</td>
                <td>${emp.dob}</td>
                <td>${emp.email}</td>
                <td>${emp.phone}</td>
                <td>
                    <a href="/employees/update/${emp.id}">Update</a>
                    <form:form method="post"
                               action="/employees/delete/${emp.id}"
                               onsubmit="return confirm('Are you sure delete')">
                        <button type="submit" class="delete-link" >Delete
                        </button>
                    </form:form>
                </td>
            </tr>
        </c:forEach>
    </table>
</c:if>
</body>
</html>
