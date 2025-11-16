<%-- 
    Document   : admin
    Created on : 4 Oct 2025, 14:25:25
    Author     : Admin
--%>

<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<c:if test="${user==null}">
    <c:redirect url="dangnhap.jsp"/>
</c:if>
<c:if test="${user.role!=1}">
    <c:redirect url="thongbao.jsp"/>
</c:if>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Trang quản trị</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css">       
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    </head>
    <body>
        <div class="container border rounded mt-2">
            <div style="min-height: 768px" class="row">
                <%@include file="views/adleft.jsp" %>
                <div class="col-9">
                    <div class="row">
                        <div class="col p-4">
                            <h3>Danh sách sản phẩm</h3>
                        </div>
                        <%@include file="views/addropdown.jsp" %>
                    </div>
                    <div class="row ">
                        <div class="col p-4">
                            <c:if test="${message!=null}">
                                <p class="text-success text-center">${message}</p>
                                <c:remove var="message"/>
                            </c:if>
                            <c:if test="${error!=null}">
                                <p class="text-danger text-center">${error}</p>
                                <c:remove var="error"/>
                            </c:if>
                            <a class="btn btn-primary mb-2" href="themsanpham.jsp">+ Thêm mới sản phẩm</a><br>
                            <table class="table table-striped table-hover table-bordered">
                                <thead class="table-dark"> 
                                    <tr>
                                        <th scope="col">ID</th>
                                        <th scope="col">Tên sản phẩm</th>
                                        <th scope="col">Hình ảnh</th>
                                        <th scope="col">Giá</th>
                                        <th scope="col">Số lượng</th>
                                        <th scope="col">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${listsp}" var="sp">
                                        <tr>
                                        <th scope="row">${sp.id}</th>
                                        <td>${sp.name}</td>
                                        <td>
                                            <img style="width: 150px" src="images/${sp.image}" alt="Không có hình ảnh"/>
                                        </td>
                                        <td>
                                            <fmt:formatNumber value="${sp.price}" pattern="###,###.##đ" type="currency"/>
                                        </td>
                                        <td>${sp.quantity}</td>
                                        <td>
                                            <a class="btn btn-warning" href="suasanpham?id=${sp.id}">Sửa</a>
                                            <a onclick="return confirm('Bạn có chắc chắn xóa không?')" class="btn btn-danger" href="xoasanpham?id=${sp.id}">Xóa</a>
                                        </td>
                                    </tr>
                                    </c:forEach>
                 
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    </body>
</html>
