<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Kategori Yönetimi</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <jsp:include page="dashboard.jsp" /> <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Kategori Listesi</h2>
            <a href="categories?action=new" class="btn btn-success">Yeni Kategori Ekle</a>
        </div>

        <div class="card shadow-sm">
            <div class="card-body">
                <table class="table table-bordered table-hover">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Kategori Adı</th>
                            <th>Açıklama</th>
                            <th>Durum</th>
                            <th>İşlemler</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="cat" items="${listCategory}">
                            <tr>
                                <td>${cat.id}</td>
                                <td>${cat.name}</td>
                                <td>${cat.description}</td>
                                <td>
                                    <span class="badge ${cat.active ? 'bg-success' : 'bg-danger'}">
                                        ${cat.active ? 'Aktif' : 'Pasif'}
                                    </span>
                                </td>
                                <td>
                                    <a href="categories?action=edit&id=${cat.id}" class="btn btn-primary btn-sm">Düzenle</a>
                                    <a href="categories?action=delete&id=${cat.id}" class="btn btn-danger btn-sm" onclick="return confirm('Bu kategoriyi pasif yapmak istediğinize emin misiniz?');">Sil</a>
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