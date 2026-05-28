<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ürün Yönetimi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <jsp:include page="dashboard.jsp" />

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Ürün Listesi</h2>
            <a href="products?action=new" class="btn btn-success">Yeni Ürün Ekle</a>
        </div>

        <div class="card shadow-sm">
            <div class="card-body">
                <table class="table table-bordered table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Görsel</th>
                            <th>Ürün Adı</th>
                            <th>Fiyat</th>
                            <th>Stok</th>
                            <th>Durum</th>
                            <th>İşlemler</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="prod" items="${listProduct}">
                            <tr>
                                <td>
                                    <img src="${not empty prod.imageUrl ? prod.imageUrl : 'https://via.placeholder.com/50'}" style="width: 50px; height: 50px; object-fit: cover;">
                                </td>
                                <td>${prod.name}</td>
                                <td>${prod.price} TL</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${prod.stock <= 5}">
                                            <span class="text-danger fw-bold">${prod.stock} (Kritik)</span>
                                        </c:when>
                                        <c:otherwise>
                                            ${prod.stock}
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <span class="badge ${prod.active ? 'bg-success' : 'bg-danger'}">
                                        ${prod.active ? 'Aktif' : 'Pasif'}
                                    </span>
                                </td>
                                <td>
                                    <a href="products?action=edit&id=${prod.id}" class="btn btn-primary btn-sm">Düzenle</a>
                                    <a href="products?action=delete&id=${prod.id}" class="btn btn-danger btn-sm" onclick="return confirm('Emin misiniz?');">Sil</a>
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