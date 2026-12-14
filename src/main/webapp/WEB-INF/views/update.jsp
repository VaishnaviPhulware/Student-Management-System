<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><title>Update Student</title></head>
<body>
    <h2>Update Student Details</h2>
    <c:if test="${not empty student}">
        <form action="${pageContext.request.contextPath}/update" method="post">
            <input type="hidden" name="id" value="${student.id}">
            Name: <input type="text" name="name" value="${student.name}" required><br><br>
            Email: <input type="email" name="email" value="${student.email}" required><br><br>
            Course: <input type="text" name="course" value="${student.course}" required><br><br>
            <input type="submit" value="Update">
        </form>
    </c:if>
    <c:if test="${empty student}">
        <p>Student not found.</p>
    </c:if>
    <br><a href="${pageContext.request.contextPath}/display">Back to List</a>
</body>
</html>
