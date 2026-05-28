<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head><title>Kullanıcılar</title><link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light">
    <jsp:include page="dashboard.jsp" />
    <div class="container mt-4">
        <h2>Kayıtlı Kullanıcılar</h2>
        <div class="card shadow-sm mt-3"><div class="card-body">
            <table class="table table-bordered">
                <thead class="table-dark">
                    <tr><th>ID</th><th>Ad Soyad</th><th>E-Posta</th><th>Telefon</th><th>Rol</th><th>Kayıt Tarihi</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${listUser}">
                        <tr>
                            <td>${u.id}</td><td>${u.fullName}</td><td>${u.email}</td><td>${u.phone}</td>
                            <td><span class="badge ${u.role == 'admin' ? 'bg-danger' : 'bg-primary'}">${u.role}</span></td>
                            <td><fmt:formatDate value="${u.createdAt}" pattern="dd.MM.yyyy"/></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div></div>
    </div>
</body>
</html>