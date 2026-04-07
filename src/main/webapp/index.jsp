<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Employee List</title>
</head>
<body>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Họ tên</th>
        <th>Phòng ban</th>
        <th>Lương</th>
        <th>Đánh giá</th>
    </tr>

    <c:forEach items="${employees}" var="employee">
        <tr>
            <td>${employee.id}</td>
            <td>${employee.name}</td>
            <td>${employee.department.name}</td>
            <td>${employee.salary}</td>
            <td>${employee.evaluate}</td>
        </tr>
    </c:forEach>

    <c:forEach items="${employees}" var="employee">
        <tr>
            <td>${employee.id}</td>
            <td>${employee.name}</td>
            <td>${employee.department.name}</td>
            <td>${employee.salary}</td>
            <td>${employee.evaluate}</td>
        </tr>
    </c:forEach>

    <c:choose>
        <c:when test="${employee.salary >= 10000}">
            <td>Mức lương cao</td>
        </c:when>
        <c:otherwise>
            <td>Mức lương cơ bản</td>
        </c:otherwise>
    </c:choose>

</table>

</body>
</html>
</html>