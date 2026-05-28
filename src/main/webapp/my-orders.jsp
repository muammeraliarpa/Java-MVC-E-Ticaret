<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Siparişlerim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <nav class="navbar navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="home">Java E-Ticaret</a>
            <div>
                <a href="home" class="btn btn-outline-light me-2">Ana Sayfa</a>
                <a href="logout" class="btn btn-danger">Çıkış Yap</a>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <h2 class="mb-4">Geçmiş Siparişlerim</h2>
        
        <c:if test="${not empty sessionScope.orderSuccess}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${sessionScope.orderSuccess}
                <c:remove var="orderSuccess" scope="session" />
            </div>
        </c:if>

        <div class="card shadow-sm">
            <div class="card-body">
                <c:choose>
                    <c:when test="${empty orderList}">
                        <div class="alert alert-warning text-center">
                            Henüz bir siparişiniz bulunmamaktadır.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table class="table table-hover align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Sipariş No</th>
                                    <th>Tarih</th>
                                    <th>Toplam Tutar</th>
                                    <th>Durum</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="order" items="${orderList}">
                                    <tr>
                                        <td><strong>#${order.id}</strong></td>
                                        <td>
                                            <fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/>
                                        </td>
                                        <td><strong>${order.totalAmount} TL</strong></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${order.status == 'Beklemede'}">
                                                    <span class="badge bg-warning text-dark">${order.status}</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Hazirlaniyor'}">
                                                    <span class="badge bg-info text-dark">${order.status}</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Kargoya Verildi'}">
                                                    <span class="badge bg-primary">${order.status}</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Tamamlandi'}">
                                                    <span class="badge bg-success">${order.status}</span>
                                                </c:when>
                                                <c:when test="${order.status == 'Iptal Edildi'}">
                                                    <span class="badge bg-danger">${order.status}</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-secondary">${order.status}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

</body>
</html>