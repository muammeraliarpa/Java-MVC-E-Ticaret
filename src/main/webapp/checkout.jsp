<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Siparişi Tamamla</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow">
                    <div class="card-body text-center p-5">
                        <h2 class="mb-4">Sipariş Onayı</h2>
                        
                        <c:choose>
                            <c:when test="${empty sessionScope.loggedInUser}">
                                <div class="alert alert-danger">
                                    Sipariş oluşturabilmek için sisteme giriş yapmalısınız!
                                </div>
                                <a href="login.jsp" class="btn btn-primary">Giriş Yap</a>
                                <a href="register.jsp" class="btn btn-outline-secondary">Kayıt Ol</a>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-info">
                                    <strong>Teslimat Adresi:</strong><br>
                                    ${sessionScope.loggedInUser.address}
                                </div>
                                <p class="fs-5">Sepetinizdeki ürünler onaylanarak siparişiniz oluşturulacaktır.</p>
                                
                                <form action="place-order" method="post">
                                    <button type="submit" class="btn btn-success btn-lg w-100 mt-3">Siparişi Onayla ve Bitir</button>
                                </form>
                                <a href="cart.jsp" class="btn btn-link mt-3">Sepete Geri Dön</a>
                            </c:otherwise>
                        </c:choose>
                        
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>