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
        <title>Trang chủ</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">       
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <div class="container">
            <%@include file="views/header.jsp" %>
            <div class="row">
                <div class="col pt-5">
                    <h3>Danh sách sản phẩm</h3>
                </div>                
            </div>
            <c:forEach items="${splist}" var="sp" varStatus="status">
                <c:if test="${status.count%4==1}">
                    <div class="row mb-2">
                    </c:if>
                    <div class="col-3">
                        <div style="height: 320px" class="card p-2 d-flex align-items-center mb-2">
                            <img style="height: 170px;width: 90%" class="rounded " src="images/${sp.image}" alt=""/>
                            <p class="fw-bold">${sp.name}</p>
                            <p class="fw-bold text-danger">
                                <fmt:formatNumber value="${sp.price}" groupingUsed="true" pattern="###,###.##đ" type="currency"/>                                
                            </p>
                            <div class="text-center">
                                <a style="font-size: 13px" class="btn btn-primary" href="chitietsanpham?id=${sp.id}">Xem chi tiết</a>
                                <a style="font-size: 13px" class="btn btn-success" href="themgiohang">Thêm vào giỏ hàng</a>
                            </div>                    
                        </div>
                    </div>  
                    <c:if test="${status.count%4==0}">
                    </div>
                </c:if>   
            </c:forEach>

            <%@include file="views/footer.jsp" %>
        </div>
        <!-- Nút về đầu trang -->
        <button type="button" style="position: fixed;
                bottom: 40px;
                right: 30px;
                display: none;
                z-index: 99;
                box-shadow: 0 4px 6px rgba(0,0,0,0.2);" class="btnBackToTop btn btn-primary btn-lg rounded-circle" 
                id="btnBackToTop" title="Về đầu trang">
            <i class="fa-solid fa-circle-up"></i>
        </button>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <script>
            // Khi người dùng cuộn xuống 200px, hiển thị nút
            window.onscroll = function () {
                scrollFunction()
            };

            function scrollFunction() {
                const btn = document.getElementById("btnBackToTop");
                if (document.body.scrollTop > 200 || document.documentElement.scrollTop > 200) {
                    btn.style.display = "block";
                } else {
                    btn.style.display = "none";
                }
            }

            // Khi nhấn nút → cuộn lên đầu trang
            document.getElementById("btnBackToTop").addEventListener("click", function () {
                window.scrollTo({top: 0, behavior: 'smooth'});
            });
        </script>

    </body>
</html>
