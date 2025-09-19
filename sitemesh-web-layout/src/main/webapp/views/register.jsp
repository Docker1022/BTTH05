<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style> /* Giống login, thêm validation styles */ </style>
</head>
<body>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card p-4">
                    <div class="text-center mb-4">
                        <i class="fas fa-user-plus fa-3x text-success"></i>
                        <h2 class="mt-3">Đăng Ký</h2>
                    </div>
                    <form:form modelAttribute="user" method="post" action="/register">
                        <div class="mb-3">
                            <label class="form-label">Tên Đăng Nhập</label>
                            <form:input path="username" class="form-control" required="true"/>
                            <form:errors path="username" cssClass="text-danger"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Mật Khẩu</label>
                            <form:password path="password" class="form-control" required="true"/>
                            <form:errors path="password" cssClass="text-danger"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Xác Nhận Mật Khẩu</label>
                            <input type="password" class="form-control" id="confirmPassword" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Họ Tên</label>
                            <form:input path="fullname" class="form-control"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Số Điện Thoại</label>
                            <form:input path="phone" class="form-control"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Email</label>
                            <form:input path="email" type="email" class="form-control"/>
                        </div>
                        <button type="submit" class="btn btn-success w-100">Đăng Ký</button>
                    </form:form>
                    <div class="text-center mt-3">
                        <a href="/login">Đã có tài khoản? Đăng Nhập</a>
                    </div>
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger mt-3">${error}</div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
    <script>
        // JS validate confirm password
        document.querySelector('form').addEventListener('submit', function(e) {
            if (document.getElementById('password').value !== document.getElementById('confirmPassword').value) {
                e.preventDefault();
                alert('Mật khẩu không khớp!');
            }
        });
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>