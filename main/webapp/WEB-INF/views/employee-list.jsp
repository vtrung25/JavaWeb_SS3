<%--
  Created by IntelliJ IDEA.
  User: OS
  Date: 07/04/2026
  Time: 7:20 am
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title >Danh sách nhân viên</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid black; padding: 8px; text-align: left; }
        title {text-align: center}
    </style>
</head>
<body>
    <h1>Danh sách nhân viên phòng Đào tạo</h1>
    <table>
        <tr>
            <th>ID</th>
            <th>Họ và tên</th>
            <th>Phòng ban</th>
            <th>Mức lương</th>
            <th>Đánh giá</th>
        </tr>
        <c:forEach var="employee" items="${employees}">
            <tr>
                <td>${employee.id}</td>
                <td>${employee.fullName}</td>
                <td>${employee.department}</td>
                <td>${employee.salary}</td>
                <td>
                    <c:choose>
                        <c:when test="${employee.salary >= 10000}">
                            Mức lương cao
                        </c:when>
                        <c:otherwise>
                            Mức lương cơ bản
                        </c:otherwise>
                    </c:choose>
                </td>
            </tr>
        </c:forEach>
    </table>
</body>
</html>
