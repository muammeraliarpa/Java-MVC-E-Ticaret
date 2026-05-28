<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${product.name} - E-Ticaret</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <nav class="navbar navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="home">Java E-Ticaret</a>
            <a href="cart.jsp" class="btn btn-outline-light">Sepetim</a>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="card shadow">
            <div class="row g-0">
                <div class="col-md-5">
                    <c:choose>
                        <c:when test="${not empty product.imageUrl}">
                            <img src="${product.imageUrl}" class="img-fluid rounded-start h-100 object-fit-cover" alt="${product.name}">
                        </c:when>
                        <c:otherwise>
                            <img src="https://via.placeholder.com/500x500?text=Gorsel+Yok" class="img-fluid rounded-start" alt="Görsel Yok">
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="col-md-7">
                    <div class="card-body p-5">
                        <h2 class="card-title mb-3">${product.name}</h2>
                        <h3 class="text-primary mb-4">${product.price} TL</h3>
                        
                        <p class="card-text fs-5">${product.description}</p>
                        
                        <hr class="my-4">
                        
                        <c:if test="${product.stock > 0}">
                            <div class="alert alert-success d-inline-block">
                                Stokta <strong>${product.stock}</strong> adet mevcut
                            </div>
                        </c:if>
                        <c:if test="${product.stock <= 0}">
                            <div class="alert alert-danger d-inline-block">
                                Stokta Yok
                            </div>
                        </c:if>

                        <div class="mt-4">
                            <form action="cart" method="post" class="d-flex align-items-center">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="${product.id}">
                                
                                <label class="me-2 fw-bold">Adet:</label>
                                <input type="number" name="quantity" value="1" min="1" max="${product.stock}" class="form-control w-25 me-3" ${product.stock <= 0 ? 'disabled' : ''}>
                                
                                <button type="submit" class="btn btn-success btn-lg" ${product.stock <= 0 ? 'disabled' : ''}>
                                    Sepete Ekle
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>