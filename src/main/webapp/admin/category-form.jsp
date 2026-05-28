<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Kategori Formu</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow">
                    <div class="card-header bg-dark text-white">
                        <h4 class="mb-0">
                            <c:if test="${category != null}">Kategori Düzenle</c:if>
                            <c:if test="${category == null}">Yeni Kategori Ekle</c:if>
                        </h4>
                    </div>
                    <div class="card-body">
                        <form action="categories" method="post">
                            <c:if test="${category != null}">
                                <input type="hidden" name="id" value="${category.id}" />
                            </c:if>

                            <div class="mb-3">
                                <label class="form-label">Kategori Adı *</label>
                                <input type="text" name="name" class="form-control" value="${category.name}" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Açıklama</label>
                                <textarea name="description" class="form-control" rows="3">${category.description}</textarea>
                            </div>

                            <div class="mb-3 form-check">
                                <input type="checkbox" class="form-check-input" name="isActive" id="isActive" 
                                       <c:if test="${category == null || category.active}">checked</c:if>>
                                <label class="form-check-label" for="isActive">Kategori Aktif mi?</label>
                            </div>

                            <button type="submit" class="btn btn-success w-100">Kaydet</button>
                            <a href="categories" class="btn btn-secondary w-100 mt-2">İptal</a>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>