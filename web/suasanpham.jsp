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
        <style>
            .image-preview {
                border: 1px dashed #dee2e6;
                padding: 10px;
                border-radius: 8px;
                text-align: center;
                background: #f8f9fa;
                height: 200px;
            }
        </style>
    </head>
    <body>
        <div class="container border rounded mt-2">
            <div style="min-height: 768px" class="row">
                <%@include file="views/adleft.jsp" %>
                <div class="col-9">
                    <div class="row">
                        <div class="col p-4">
                            <h3>Sửa thông tin sản phẩm mới</h3>
                            <c:if test="${error !=null}">
                                <p class="text-danger">${error}</p>
                                <c:remove var="error"/>
                            </c:if>                            
                        </div>
                        <%@include file="views/addropdown.jsp" %>
                    </div>
                    <div class="row ">
                        <div class="col p-4">
                            <div class="card shadow-sm">
                                <div class="card-body">                                   
                                    <form class="row g-3 needs-validation" method="post" action="capnhatsanpham" enctype="multipart/form-data" novalidate>
                                        <!-- NAME -->
                                        <div class="col-md-6">
                                            <input type="hidden" name="id" value="${product.id}" />                                            
                                            <label for="name" class="form-label">Tên sản phẩm <span class="text-danger">*</span></label>
                                            <input type="text" class="form-control" id="name" name="name" required value="${product.name}">
                                            <div class="invalid-feedback">Tên sản phẩm là bắt buộc.</div>
                                        </div>

                                        <!-- PRICE -->
                                        <div class="col-md-6">
                                            <label for="price" class="form-label">Giá (VND) <span class="text-danger">*</span></label>
                                            <input type="number" step="0.01" min="0.01" class="form-control" id="price" name="price" required value="${product.price}" >
                                            <div class="invalid-feedback">Vui lòng nhập giá hợp lệ.</div>
                                        </div>

                                        <!-- QUANTITY -->
                                        <div class="col-md-6">
                                            <label for="quantity" class="form-label">Số lượng <span class="text-danger">*</span></label>
                                            <input type="number" step="1" min="0" class="form-control" id="quantity" name="quantity" required value="${product.quantity}">
                                        </div>

                                        <!-- CATEGORY -->
                                        <div class="col-md-6">
                                            <label for="category" class="form-label">Thể loại / Category</label>
                                            <input type="text" class="form-control" id="category" name="category" list="categoryList" value="${product.category}">                                           
                                        </div>

                                        <!-- BRAND -->
                                        <div class="col-md-6">
                                            <label for="brand" class="form-label">Thương hiệu / Brand</label>
                                            <input type="text" class="form-control" id="brand" name="brand" value="${product.brand}">
                                        </div>

                                        <!-- ORIGIN -->
                                        <div class="col-md-6">
                                            <label for="origin" class="form-label">Xuất xứ / Origin</label>
                                            <input type="text" class="form-control" id="origin" name="origin" value="${product.origin}">
                                        </div>

                                        <!-- IMAGE -->
                                        <div class="col-md-6">
                                            <label for="image" class="form-label">Ảnh sản phẩm</label>
                                            <input type="file" class="form-control" id="image" name="image" accept="image/*" >
                                            <div class="form-text">Chấp nhận file ảnh (jpg, png...).</div>
                                            <div class="image-preview">
                                                <img style="width: 80%;height: 100%" src="images/${product.image}">
                                            </div>
                                        </div>

                                        <!-- DESCRIPTION -->
                                        <div class="col-12">
                                            <label for="description" class="form-label">Mô tả</label>
                                            <textarea class="form-control" id="description" name="description" rows="4">${product.description}</textarea>
                                        </div>
                                        <!-- ACTIONS -->
                                        <div class="col-12 d-flex justify-content-between align-items-center mt-3">
                                            <div>
                                                
                                                <input type="submit" class="btn btn-primary" value="Cập nhật">
                                                <!--<button type="reset" class="btn btn-outline-secondary">Làm lại</button>-->
                                            </div>
                                            <div class="text-danger small">(*) Trường bắt buộc</div>
                                        </div>
                                    </form>
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>
        
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    </body>
</html>
<script>
    (function () {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');

        Array.from(forms).forEach(function (form) {
            form.addEventListener('submit', function (event) {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();
</script>

