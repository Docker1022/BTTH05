<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Profile</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <h2 class="mb-4">Cập Nhật Profile</h2>
        <form:form modelAttribute="user" method="post" action="/profile" enctype="multipart/form-data">
            <div class="mb-3">
                <label class="form-label">Họ Tên</label>
                <form:input path="fullname" class="form-control"/>
            </div>
            <div class="mb-3">
                <label class="form-label">Số Điện Thoại</label>
                <form:input path="phone" class="form-control"/>
            </div>
            <div class="mb-3">
                <label class="form-label">Ảnh Đại Diện</label>
                <input type="file" class="form-control" name="image" accept="image/*">
                <c:if test="${not empty user.imageUrl}">
                    <img src="${user.imageUrl}" alt="Avatar" class="img-thumbnail mt-2" style="max-width: 200px;">
                </c:if>
            </div>
            <button type="submit" class="btn btn-primary">Cập Nhật</button>
        </form:form>
        <c:if test="${param.success == 'true'}">
            <div class="alert alert-success mt-3">Cập nhật thành công!</div>
        </c:if>
    </div>
</body>
</html>