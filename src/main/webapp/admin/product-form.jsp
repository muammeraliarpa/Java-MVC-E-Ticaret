<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ürün Formu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card shadow">
                    <div class="card-header bg-dark text-white">
                        <h4 class="mb-0">
                            <c:if test="${product != null}">Ürün Düzenle</c:if>
                            <c:if test="${product == null}">Yeni Ürün Ekle</c:if>
                        </h4>
                    </div>
                    <div class="card-body">
                        <form action="products" method="post">
                            <c:if test="${product != null}">
                                <input type="hidden" name="id" value="${product.id}" />
                            </c:if>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Ürün Adı *</label>
                                    <input type="text" name="name" class="form-control" value="${product.name}" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Kategori *</label>
                                    <select name="categoryId" class="form-select" required>
                                        <option value="">Seçiniz...</option>
                                        <c:forEach var="cat" items="${listCategory}">
                                            <option value="${cat.id}" ${product != null && product.categoryId == cat.id ? 'selected' : ''}>
                                                ${cat.name}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Fiyat (TL) *</label>
                                    <input type="number" step="0.01" min="0.01" name="price" class="form-control" value="${product.price}" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Stok Miktarı *</label>
                                    <input type="number" min="0" name="stock" class="form-control" value="${product.stock}" required>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Görsel URL'si</label>
                                <input type="text" name="imageUrl" class="form-control" value="${product.imageUrl}">
                                <small class="text-muted">Örnek: https://resim-sitesi.com/telefon.jpg</small>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Açıklama</label>
                                <textarea name="description" class="form-control" rows="3">${product.description}</textarea>
                            </div>

                            <div class="mb-3 form-check">
                                <input type="checkbox" class="form-check-input" name="isActive" id="isActive" 
                                       <c:if test="${product == null || product.active}">checked</c:if>>
                                <label class="form-check-label" for="isActive">Ürün Aktif mi?</label>
                            </div>

                            <button type="submit" class="btn btn-success w-100">Kaydet</button>
                            <a href="products" class="btn btn-secondary w-100 mt-2">İptal</a>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>