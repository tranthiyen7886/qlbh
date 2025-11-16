<%-- 
    Document   : index
    Created on : 27 Sept 2025, 14:25:49
    Author     : Admin
--%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Chi tiết sản phẩm</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">       
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <div class="container ">
            <%@include file="views/header.jsp" %>                       
                <div class="row vh-100">
                    <div class="col-2"></div>
                    <div class="col-8 pt-3">
                        <c:if test="${product==null}">
                            <p>Không tìm thấy sản phẩm</p>
                        </c:if>
                        <c:if test="${product!=null}">
                            <h4>Thông tin chi tiết sản phẩm</h4>
                            <div class="row mt-4 mb-4">
                                <div class="col-5 text-center p-2">
                                    <img style="width: 90%" src="images/${product.image}" alt=""/>
                                </div>
                                <div class="col-7 p-2">
                                    <p class="fw-bold text-primary">${product.name}</p>
                                    <p class="text-danger fw-bold">
                                        <fmt:formatNumber value="${product.price}" groupingUsed="true" pattern="###,###.##đ" type="currency"/>
                                    </p>
                                    <p>Mô tả: ${product.description} </p>
                                    <a style="font-size: 13px" class="btn btn-warning text-white fw-bold" href="themgiohang">Thêm vào giỏ hàng</a>
                                </div>
                            </div>
                        </c:if>
                    </div>                
                    <div class="col-2"></div>

                </div>  
            
            <%@include file="views/footer.jsp" %>            
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    </body>
</html>
