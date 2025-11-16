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
        <title>Đăng ký tài khoản</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">       
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
        <link href="css/cssstyle.css" rel="stylesheet" type="text/css"/>
    </head>
    <body>
        <div class="container">
            <%@include file="views/header.jsp" %>            
            <div class="row">
                <div class="col-3"></div>
                <div class="col-6 pt-3"> 
                    <div class="card shadow mb-3">
                        <div class="card-header text-center">
                            <h3>Đăng ký tài khoản</h3>                            
                            <c:if test="${error!=null}">
                                <p class="text-danger">${error}</p>
                                <c:remove var="error"/>
                            </c:if>
                        </div>                        
                        <div class="card-body">
                            <c:if test="${thongbao==null}">
                                <form action="dangky" method="post">
                                    <!-- Username -->
                                    <div class="mb-3">
                                        <label for="username" class="form-label">
                                            Tên đăng nhập <span class="text-danger">*</span>
                                        </label>
                                        <input type="text" class="form-control" id="username" name="username"
                                               placeholder="Nhập tên đăng nhập" required value="${user.userName}">
                                    </div>

                                    <!-- Password -->
                                    <div class="mb-3">
                                        <label for="password" class="form-label">
                                            Mật khẩu <span class="text-danger">*</span>
                                        </label>
                                        <input type="password" class="form-control" id="password" name="password"
                                               placeholder="Nhập mật khẩu" required value="${pass}">
                                    </div>
                                    <div class="mb-3">
                                        <label for="password" class="form-label">
                                            Nhập lại mật khẩu <span class="text-danger">*</span>
                                        </label>
                                        <input type="password" class="form-control" id="repassword" name="repassword"
                                               placeholder="Nhập lại mật khẩu" required>
                                    </div>
                                    <!-- Email -->
                                    <div class="mb-3">
                                        <label for="email" class="form-label">
                                            Email <span class="text-danger">*</span>
                                        </label>
                                        <input type="email" class="form-control" id="email" name="email"
                                               placeholder="Nhập email" required value="${user.email}">
                                    </div>

                                    <!-- Full Name -->
                                    <div class="mb-3">
                                        <label for="full_name" class="form-label">
                                            Họ và tên <span class="text-danger">*</span>
                                        </label>
                                        <input type="text" class="form-control" id="full_name" name="fullname"
                                               placeholder="Nhập họ và tên" required value="${user.fullName}">
                                    </div>

                                    <!-- Buttons -->
                                    <div class="text-center">
                                        <button type="submit" class="btn btn-primary w-45 me-2">Đăng ký</button>
                                        <button type="reset" class="btn btn-secondary w-45">Reset</button>
                                    </div>
                                </form>
                            </c:if>
                            <c:if test="${thongbao!=null}">
                                <p class="text-success">${thongbao}
                                    Hãy <a class="fw-bold" href="dangnhap.jsp">Đăng nhập </a>để tiếp tục
                                </p>
                                <c:remove var="thongbao"/>
                            </c:if>
                        </div>

                        <c:if test="${user !=null}">
                            <c:remove var="user"/>
                        </c:if>
                        <c:if test="${pass !=null}">
                            <c:remove var="pass"/>
                        </c:if>
                    </div>   
                </div>
                <div class="col-3"></div>
            </div>  
            <%--<%@include file="views/footer.jsp" %>--%>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    </body>
</html>
