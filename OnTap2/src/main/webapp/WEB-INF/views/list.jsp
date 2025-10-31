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
        .alert {
            padding: 10px 15px;
            border-radius: 4px;
            margin-top: 10px;
        }

        .alert-danger {
            background-color: #f8d7da;
            color: #842029;
            border: 1px solid #f5c2c7;
        }
    </style>
</head>
<body>
<h1 style="text-align: center">List Employees</h1>
<div style="display: flex; justify-content: right">
    <a href="/courses/add"
            style=" background-color: #007bff; color: white; padding: 6px 5px; border-radius: 5px">
    Add new course
    </a>
</div>
<c:if test="${empty courses}">
    <h2>No courses</h2>
</c:if>
<c:if test="${not empty error}">
    <div class="alert alert-danger">${error}</div>
</c:if>
<c:if test="${not empty courses}">
    <table border="1">
        <tr>
            <th>Course code</th>
            <th>Course Name</th>
            <th>Start Date</th>
            <th>Credit</th>
            <th>Number of lecturers</th>
            <th>Action</th>
        </tr>
        <c:forEach var="course" items="${courses}">
            <tr>
                <td>${course.key.courseCode}</td>
                <td>${course.key.courseName}</td>
                <td>${course.key.startDate}</td>
                <td>${course.key.credit}</td>
                <td>${course.value}</td>
                <td>
                    <a href="/lectures?code=${course.key.courseCode}">View lecturers</a>
                    <form:form method="post"
                               action="/courses/delete/${course.key.courseCode}"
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
<%-- <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px"> --%>
<%--     <form action="/employees" method="get" --%>
<%--           style="display: flex; align-items: center; gap: 10px"> --%>
<%--         <label>Company:</label> --%>
<%--         <select name="companyId" onchange="this.form.submit()"> --%>
<%--             <option value="-1" ${companyId == -1 ? "selected" : ""}>All</option> --%>
<%--             <c:forEach var="company" items="${companies}"> --%>
<%--                 <option value="${company.id}" ${companyId == company.id ? "selected" : ""}>${company.name}</option> --%>
<%--             </c:forEach> --%>
<%--         </select> --%>
<%--     </form> --%>
<%--     <a href="/employees/add" --%>
<%--        style=" background-color: #007bff; color: white; padding: 6px 5px; border-radius: 5px">Add --%>
<%--         new employee</a> --%>
<%-- </div> --%>
<%-- <form action="/employees" method="post" --%>
<%--       style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px"> --%>
<%--     <div style="display: flex; align-items: center; gap: 10px"> --%>
<%--         <label>From date: </label> --%>
<%--         <input type="date" value="${fromDate}" name="fromDate"> --%>
<%--         <label>To date: </label> --%>
<%--         <input type="date" value="${toDate}" name="toDate"> --%>
<%--         <button type="submit" name="action" value="searchDate">Search</button> --%>
<%--     </div> --%>
<%--     <div style="display: flex; align-items: center; gap: 10px"> --%>
<%--         <label>Enter keyword</label> --%>
<%--         <input name="keyWord" value="${keyWord}"> --%>
<%--         <button type="submit" name="action" value="searchKeyWord">Search --%>
<%--         </button> --%>
<%--         <a href="/employees" --%>
<%--            style="background-color: #f0f0f0; border: 1px solid black; padding: 0 6px; color: black">Reset</a> --%>
<%--     </div> --%>
<%-- </form> --%>