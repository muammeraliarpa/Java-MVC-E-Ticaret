<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sepetim</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <nav class="navbar navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="home">Java E-Ticaret</a>
            <a href="home" class="btn btn-outline-light">Alışverişe Devam Et</a>
        </div>
    </nav>

    <div class="container mt-4">
        <h2>Sepetim</h2>
        <hr>

        <c:choose>
            <c:when test="${empty sessionScope.cart}">
                <div class="alert alert-warning text-center mt-5">
                    <h4>Sepetinizde henüz ürün bulunmamaktadır.</h4>
                    <a href="home" class="btn btn-primary mt-3">Ürünlere Göz At</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row">
                    <div class="col-md-8">
                        <c:set var="totalPrice" value="${0}" />
                        
                        <c:forEach var="item" items="${sessionScope.cart}">
                            <div class="card mb-3 shadow-sm">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div class="d-flex align-items-center">
                                            <img src="${empty item.product.imageUrl ? 'https://via.placeholder.com/100' : item.product.imageUrl}" alt="${item.product.name}" style="width: 80px; height: 80px; object-fit: cover;" class="me-3 rounded">
                                            <div>
                                                <h5 class="mb-1">${item.product.name}</h5>
                                                <small class="text-muted">Birim Fiyat: ${item.product.price} TL</small>
                                            </div>
                                        </div>
                                        
                                        <form action="cart" method="post" class="d-flex align-items-center">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="productId" value="${item.product.id}">
                                            <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.stock}" class="form-control me-2" style="width: 70px;">
                                            <button type="submit" class="btn btn-sm btn-info text-white me-3">Güncelle</button>
                                        </form>

                                        <div class="text-end me-3">
                                            <strong>${item.subtotal} TL</strong>
                                        </div>

                                        <form action="cart" method="post">
                                            <input type="hidden" name="action" value="remove">
                                            <input type="hidden" name="productId" value="${item.product.id}">
                                            <button type="submit" class="btn btn-sm btn-danger">Sil</button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                            <c:set var="totalPrice" value="${totalPrice + item.subtotal}" />
                        </c:forEach>
                    </div>

                    <div class="col-md-4">
                        <div class="card shadow-sm">
                            <div class="card-body">
                                <h4 class="card-title">Sipariş Özeti</h4>
                                <hr>
                                <div class="d-flex justify-content-between mb-3">
                                    <span class="fs-5">Genel Toplam:</span>
                                    <strong class="fs-4 text-primary">${totalPrice} TL</strong>
                                </div>
                                <a href="checkout.jsp" class="btn btn-success w-100 btn-lg">Siparişi Tamamla</a>
                            </div>
                        </div>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</body>
</html>