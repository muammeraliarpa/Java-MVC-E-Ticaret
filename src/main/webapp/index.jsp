<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>.product-img { height: 200px; object-fit: cover; }</style>
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="home">Java E-Ticaret</a>
            <div class="d-flex">
                <c:choose>
                    <c:when test="${not empty sessionScope.loggedInUser}">
                        <span class="navbar-text me-3 text-white">Hoş geldin, ${sessionScope.loggedInUser.fullName}</span>
                        <a href="my-orders" class="btn btn-outline-light me-2">Siparişlerim</a>
                        <a href="cart.jsp" class="btn btn-outline-light me-2">Sepetim</a>
                        <a href="logout" class="btn btn-danger">Çıkış Yap</a>
                    </c:when>
                    <c:otherwise>
                        <a href="login.jsp" class="btn btn-outline-light me-2">Giriş Yap</a>
                        <a href="register.jsp" class="btn btn-primary">Kayıt Ol</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </nav>

    <div class="container">
        <div class="mb-4 text-center">
            <a href="home" class="btn btn-outline-primary me-2 mb-2">Tüm Ürünler</a>
            <c:forEach var="cat" items="${categoryList}">
                <c:if test="${cat.active}">
                    <a href="home?categoryId=${cat.id}" class="btn btn-outline-secondary me-2 mb-2">${cat.name}</a>
                </c:if>
            </c:forEach>
        </div>

        <div class="row row-cols-1 row-cols-md-3 g-4">
            <c:forEach var="product" items="${productList}">
                <div class="col">
                    <div class="card h-100 shadow-sm">
                        <c:choose>
                            <c:when test="${not empty product.imageUrl}"><img src="${product.imageUrl}" class="card-img-top product-img" alt="${product.name}"></c:when>
                            <c:otherwise><img src="https://via.placeholder.com/300x200?text=Gorsel+Yok" class="card-img-top product-img"></c:otherwise>
                        </c:choose>
                        
                        <div class="card-body">
                            <h5 class="card-title">${product.name}</h5>
                            <p class="card-text text-muted">${product.description}</p>
                            
                            <h4 class="text-primary">
                                <fmt:formatNumber value="${product.price}" type="number" minFractionDigits="2" maxFractionDigits="2"/> TL
                            </h4>
                            
                            <c:if test="${product.stock > 0}"><p class="text-success small">Stokta: ${product.stock} adet</p></c:if>
                            <c:if test="${product.stock <= 0}"><p class="text-danger small"><strong>Stokta Yok</strong></p></c:if>
                        </div>
                        
                        <div class="card-footer bg-white border-top-0 d-flex justify-content-between">
                            <a href="product-detail?id=${product.id}" class="btn btn-secondary btn-sm">Detay</a>
                            <form action="cart" method="post">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="${product.id}">
                                <button type="submit" class="btn btn-success btn-sm" ${product.stock <= 0 ? 'disabled' : ''}>Sepete Ekle</button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>