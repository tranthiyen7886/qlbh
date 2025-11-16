<%-- 
    Document   : adleft
    Created on : 18 Oct 2025, 14:29:29
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<div id="sidebar" class="col-3 bg-dark text-white pl-4 pt-4">
    <div class="d-flex justify-content-between align-items-center px-3">
        <span class="text-white fw-bold menu-text">Admin Center</span>
        <i class="fas fa-bars toggle-btn " id="btnToggle"></i>
    </div>
    <!--<h3>Trang quản trị</h3>-->
    <a class="nav-link p-2" href="admin"><span class="menu-text">Quản lý sản phẩm</span></a>
    <a class="nav-link p-2" href="donhang"><span class="menu-text">Quản lý đơn hàng</span></a>
    <a class="nav-link p-2" href="taikhoan"><span class="menu-text">Quản lý tài khoản</span></a>
</div> 
<script>
    document.getElementById("btnToggle").onclick=function (){
        document.getElementById("sidebar").classList.toggle("collapsed");
        document.getElementById("content").classList.toggle("collapsed");
    }
</script>