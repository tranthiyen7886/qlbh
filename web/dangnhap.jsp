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
                        <h3 class="text-center mb-4">Đăng nhập</h3>
                        <c:if test="${error!=null}">
                            <p class="text-danger">${error}</p>
                            <c:remove var="error"/>
                        </c:if>
                        <form action="dangnhap" method="post">
                            <div class="mb-3">
                                <label for="username" class="form-label">Tên đăng nhập</label>
                                <input type="text" value="${username}" id="username" name="username" class="form-control" required>
                            </div>
                            <label for="password" class="form-label">Mật khẩu</label>
                            <div class="mb-3 input-group">
                                
                                <input type="password" value="${pass}" id="password" name="password" class="form-control" required>
<!--                                <button type="button" class="btn btn-outline-secondary" id="togglePassword">
                                    <i class="fa-solid fa-eye"></i>
                                </button>-->
                            </div>
                            
                            <input type="submit" class="btn btn-primary w-100" value="Đăng nhập">

                            <div class="text-center mt-3">
                                <a href="#">Quên mật khẩu?</a>                                 
                            </div>
                        </form>
                    </div>                      
                </div>
                <c:if test="${username!=null}">
                    <c:remove var="username"/>
                </c:if>
                <c:if test="${pass!=null}">
                    <c:remove var="pass"/>
                </c:if>
                <div class="col-4"></div>
            </div>  
            <%--<%@include file="views/footer.jsp" %>--%>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
        <!-- Script Ẩn/Hiện mật khẩu -->
        
    </body>
</html>
