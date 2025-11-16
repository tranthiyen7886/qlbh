<%-- 
    Document   : header
    Created on : 17 Oct 2025, 21:38:06
    Author     : Admin
--%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div class="row header mt-3 p-2 rounded-top-2">
    <div class="col-4">
        <p class="text-white shop">MyShop</p>
    </div>
    <div class="col-4 d-flex align-items-center justify-content-end">
        <form class="d-flex" action="" >
            <input class="form-control me-2" type="text" name="tensp" value="" placeholder="Nhập tên sản phẩm" />
            <input class="btn btn-secondary" type="submit" value="Tìm" />
        </form>
    </div>
    <div class="col-4 justify-content-end btn-group">
        <c:if test="${user==null}">
            <a class="text-white p-2" href="dangnhap.jsp">Đăng nhập</a>
            <a class="text-white p-2" href="dangky.jsp">Đăng ký</a>
        </c:if>        
        <a class="text-white p-2" href=""><i class="fa-solid fa-cart-plus text-warning"></i>Giỏ hàng
<!--            (<span class="count-cart text-warning fw-bold">${sessionScope.cart != null ? sessionScope.cart.size() : 0}</span>)-->
        </a>    (<span class="count-cart text-warning fw-bold">${numberOfProduct}</span>)
        <c:if test="${user!=null}">
            <div class="dropdown">
                <button class="btn dropdown-toggle text-white fw-bold" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                    ${user.userName}
                </button>
                <ul class="dropdown-menu">
                    <li><a class="dropdown-item" href="#">Tài khoản của tôi</a></li>
                    <li><a class="dropdown-item" href="#">Đổi mật khẩu</a></li>
                    <li><a class="dropdown-item" href="dangxuat">Đăng xuất</a></li>
                </ul>
            </div>
            <!--<a style="color: #f28c33" class="fw-bold p-2" href="">${user.userName}</a>-->
            <!--<a class="text-white p-2" href="dangxuat">Đăng xuất</a>-->
        </c:if>
    </div>
</div>
<div class="row">
    <div class="col bg-secondary">
        <ul class="nav">
            <li class="nav-item"><a class="nav-link text-white" href="getlistsanpham">Trang chủ</a></li>
            <li class="nav-item">
                <button class="btn btn-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                    Sản phẩm
                </button>
                <ul class="dropdown-menu">
                    <li><a class="dropdown-item" href="">Danh mục 1</a></li>                    
                    <li><a class="dropdown-item" href="">Danh mục 2</a></li>
                    <li><a class="dropdown-item" href="">Danh mục 3</a></li>
                </ul>
                <!--<a class="nav-link text-white" href=""> Sản phẩm</a>-->
            </li>
            <li class="nav-item"><a class="nav-link text-white" href="">Liên hệ</a></li>
        </ul>
    </div>
</div>
