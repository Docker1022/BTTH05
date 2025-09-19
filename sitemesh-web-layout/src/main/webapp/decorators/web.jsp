<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sitemesh" uri="http://www.opensymphony.com/sitemesh/decorator" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><sitemesh:title default="SiteMesh Layout"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Arial', sans-serif; background: #f8f9fa; }
        .navbar { background: linear-gradient(45deg, #007bff, #0056b3); }
        .footer { background: #343a40; color: white; padding: 20px 0; text-align: center; }
    </style>
    <sitemesh:head/>
</head>
<body>
    <!-- Header chung -->
    <%@ include file="/commons/web/header.jsp" %>
    
    <!-- Content riêng -->
    <div class="container mt-4 mb-4">
        <sitemesh:write property='body'/>
    </div>
    
    <!-- Footer chung -->
    <%@ include file="/commons/web/footer.jsp" %>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>