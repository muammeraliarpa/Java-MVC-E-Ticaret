<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Yönetim Paneli</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .stat-card { border-radius: 10px; color: white; padding: 20px; }
    </style>
</head>
<body class="bg-light">

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/admin-dashboard">E-Ticaret Admin</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link active" href="${pageContext.request.contextPath}/admin-dashboard">Özet Panel</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/products">Ürün Yönetimi</a> </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/categories">Kategori Yönetimi</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/orders">Sipariş Yönetimi</a>
                    </li>
                    <li><a class="nav-link" href="${pageContext.request.contextPath}/admin/users">Kullanıcı Yönetimi</a></li>
                </ul>
                <span class="navbar-text me-3 text-white">
                    Yetkili: ${sessionScope.loggedInUser.fullName}
                </span>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger btn-sm">Güvenli Çıkış</a>
            </div>
        </div>
    </nav>

    <div class="container">
        <h2 class="mb-4">Sistem Özeti</h2>
        
        <div class="row g-4">
            <div class="col-md-3">
                <div class="stat-card bg-primary shadow">
                    <h5>Toplam Ürün</h5>
                    <h2>${stats.totalProducts}</h2>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card bg-success shadow">
                    <h5>Kategori Sayısı</h5>
                    <h2>${stats.totalCategories}</h2>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card bg-warning text-dark shadow">
                    <h5>Tüm Siparişler</h5>
                    <h2>${stats.totalOrders}</h2>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card bg-danger shadow">
                    <h5>Bekleyen Sipariş</h5>
                    <h2>${stats.pendingOrders}</h2>
                </div>
            </div>
        </div>
    </div>

</body>
</html>