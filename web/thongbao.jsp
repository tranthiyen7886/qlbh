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
        <title>Đăng nhập</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">       
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <div class="container">
            <%@include file="views/header.jsp" %>            
            <div class="row">
                <div class="col-4"></div>
                <div class="col-4 pt-3"> 
                    <div class="card shadow-sm p-4 mb-2" style="min-height: 500px">
                        <p class="fw-bold mb-4">Bạn không có quyền truy cập trang, hãy liên hệ với người quản trị.</p>

                    </div>                      
                </div>

                <div class="col-4"></div>
            </div>  
            <%--<%@include file="views/footer.jsp" %>--%>
        </div>

<!--        <div class="toast-container position-fixed top-0 end-0 p-3">
            <div id="myToast" class="toast" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="toast-header">
                    <img src="..." class="rounded me-2" alt="...">
                    <strong class="me-auto">Thông báo</strong>
                    <small>11 mins ago</small>
                    <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
                <div class="toast-body">
                    Bạn phải đăng nhập tài khoản quản trị để truy cập trang.
                </div>
            </div>
        </div>-->
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

    </body>
</html>
<!--<script>
  // Lấy phần tử toast
  const toastElement = document.getElementById('myToast');
  const toast = new bootstrap.Toast(toastElement, {
    delay: 3000,  // thời gian hiển thị 3 giây
    autohide: true // tự ẩn sau khi hết thời gian
  });

  // Hiển thị toast
  toast.show();
</script>-->
