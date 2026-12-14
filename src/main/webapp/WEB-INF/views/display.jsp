<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><title>All Students</title></head>
<body>
<h1>Student Management System project</h1>
    <h2>All Student Details</h2>
    <table border="1" cellpadding="8">
        <tr><th>ID</th><th>Name</th><th>Email</th><th>Course</th><th>Operations</th></tr>
        <c:forEach var="s" items="${students}">
            <tr>
                <td>${s.id}</td>
                <td>${s.name}</td>
                <td>${s.email}</td>
                <td>${s.course}</td>
                <td>
                    <a href="${pageContext.request.contextPath}/edit?id=${s.id}">Update</a>
                    |
                    <a href="${pageContext.request.contextPath}/delete?id=${s.id}"
                       onclick="return confirm('Delete this student?')">Delete</a>
                </td>
            </tr>
        </c:forEach>
    </table>
    <br><a href="${pageContext.request.contextPath}/">Home</a>
</body>
</html>
