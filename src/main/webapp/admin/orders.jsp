<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sipariş Yönetimi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <jsp:include page="dashboard.jsp" />

    <div class="container mt-4">
        <h2 class="mb-3">Tüm Siparişler</h2>

        <div class="card shadow-sm">
            <div class="card-body">
                <table class="table table-bordered table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Sipariş ID</th>
                            <th>Müşteri Adı</th>
                            <th>Tarih</th>
                            <th>Toplam Tutar</th>
                            <th>Mevcut Durum</th>
                            <th>Durum Güncelle</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${listOrder}">
                            <tr>
                                <td><strong>#${order.id}</strong></td>
                                <td>${order.customerName}</td>
                                <td><fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm"/></td>
                                <td><strong>${order.totalAmount} TL</strong></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${order.status == 'Beklemede'}"><span class="badge bg-warning text-dark">${order.status}</span></c:when>
                                        <c:when test="${order.status == 'Hazirlaniyor'}"><span class="badge bg-info text-dark">${order.status}</span></c:when>
                                        <c:when test="${order.status == 'Kargoya Verildi'}"><span class="badge bg-primary">${order.status}</span></c:when>
                                        <c:when test="${order.status == 'Tamamlandi'}"><span class="badge bg-success">${order.status}</span></c:when>
                                        <c:when test="${order.status == 'Iptal Edildi'}"><span class="badge bg-danger">${order.status}</span></c:when>
                                    </c:choose>
                                </td>
                                <td>
                                    <form action="orders" method="post" class="d-flex">
                                        <input type="hidden" name="orderId" value="${order.id}">
                                        <select name="status" class="form-select form-select-sm me-2">
                                            <option value="Beklemede" ${order.status == 'Beklemede' ? 'selected' : ''}>Beklemede</option>
                                            <option value="Hazirlaniyor" ${order.status == 'Hazirlaniyor' ? 'selected' : ''}>Hazırlanıyor</option>
                                            <option value="Kargoya Verildi" ${order.status == 'Kargoya Verildi' ? 'selected' : ''}>Kargoya Verildi</option>
                                            <option value="Tamamlandi" ${order.status == 'Tamamlandi' ? 'selected' : ''}>Tamamlandı</option>
                                            <option value="Iptal Edildi" ${order.status == 'Iptal Edildi' ? 'selected' : ''}>İptal Edildi</option>
                                        </select>
                                        <button type="submit" class="btn btn-sm btn-success">Uygula</button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>