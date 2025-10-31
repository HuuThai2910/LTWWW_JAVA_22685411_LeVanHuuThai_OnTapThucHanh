<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jstl/core" %>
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
            display: flex;
            justify-content: center;
            padding: 40px;
        }
        .form-container {
            width: 500px;
            border: 1px solid #ccc;
            padding: 30px;
            border-radius: 8px;
        }
        h1 {
            text-align: center;
            font-size: 28px;
        }
        label {
            display: block;
            font-weight: bold;
            margin-top: 10px;
        }
        input[type="text"],
        input[type="email"],
        input[type="date"],
        input[type="number"],
        select,
        textarea {
            width: 100%;
            padding: 8px;
            margin: 6px 0 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }
        .gender-container {
            margin-top: 16px;
            margin-bottom: 16px;
        }
        .gender-container label {
            margin-right: 10px;
        }
        .button-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 20px;
        }
        button {
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            cursor: pointer;
        }
        .back-btn {
            background-color: #555;
            color: white;
        }
        .register-btn {
            background-color: #007bff;
            color: white;
        }
        .checkbox-group {
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            align-items: center;
        }
        .checkbox-group label {
            display: flex;
            align-items: center;
            gap: 5px;
            font-weight: 500;
        }
    </style>
</head>
<body>
<div>
    <div class="form-container">
        <h1>Add</h1>
        <form:form action="/courses/add" method="post" modelAttribute="course">
            <label>Course Code</label>
            <form:input path="courseCode" placeholder = "Course Code"/>
            <form:errors path="courseCode" cssStyle="color: red; margin-bottom: 10px"/>

            <label>Course Name</label>
            <form:input type="text" path="courseName" placeholder="Course Name" />
            <form:errors path="courseName" cssStyle="color: red;"/>
            <label>Date of Birth</label>
            <form:input type="date" path="startDate"  />
            <form:errors path="startDate" cssStyle="color: red"/>


            <label>Credit</label>
            <form:input type="number" path="credit" placeholder="Credit" />
            <form:errors path="credit" cssStyle="color: red"/>



            <div class="button-container">
                <button type="button" class="back-btn" onclick="history.back()">Back</button>
                <button type="submit" class="register-btn">Register</button>
            </div>
        </form:form>
    </div>
</div>
</body>
</html>
<%-- <label>Company</label> --%>
<%--             <form:select path="company.id"> --%>
<%--                 <form:options items="${companies}" itemValue="id" itemLabel="name"/> --%>
<%--             </form:select> --%>

<%--             <div class="gender-container"> --%>
<%--                 <label>Gender</label> --%>
<%--                 <form:radiobutton  path="gender" value="MALE" /> Male --%>
<%--                 <form:radiobutton  path="gender" value="FEMALE" /> Female --%>
<%--             </div> --%>
<%-- <label>Selected lecture:</label><br> --%>
<%-- <div class="checkbox-group"> --%>
<%--     <form:checkboxes path="lectures" items="${lectures}" itemValue="id" itemLabel="lectureName"/> --%>
<%-- </div> --%>