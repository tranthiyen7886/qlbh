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
                            <h3>Danh sách tài khoản</h3>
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
                            <div class="row">
                                <div class="col">
                                    <a class="btn btn-primary mb-2" href="themtaikhoan.jsp">+ Thêm người dùng</a><br>
                                </div>
                                <div class="col">
                                    <form class="d-flex" role="search">
                                        <input class="form-control me-2" name="keyword" type="search" placeholder="Nhập tên đăng nhập" aria-label="Search"/>
                                        <input class="btn btn-success" value="Tìm kiếm" type="submit">
                                    </form>
                                </div>
                            </div>

                            <table class="table table-striped table-hover table-bordered">
                                <thead class="table-dark"> 
                                    <tr>
                                        <th scope="col">ID</th>
                                        <th scope="col">Tên đăng nhập</th>
                                        <th scope="col">Email</th>
                                        <th scope="col">Họ và tên</th>
                                        <th scope="col">Vai trò</th>
                                        <th scope="col">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${listtk}" var="tk">
                                        <tr>
                                            <th scope="row">${tk.id}</th>
                                            <td>${tk.userName}</td>
                                            <td>
                                                ${tk.email}
                                            </td>
                                            <td>
                                                ${tk.fullName}
                                            </td>
                                            <td>
                                                ${tk.role==0?"Người dùng":"Quản trị viên"}
                                            </td>
                                            <td>
                                                <a style="font-size: 13px;" class="btn btn-warning" href="suataikhoan?id=${tk.id}"><i class="fa-solid fa-pen-to-square"></i></a>
                                                <a style="font-size: 13px;" onclick="return confirm('Bạn có chắc chắn xóa không?')" class="btn btn-danger" href="xoataikhoan?id=${tk.id}"><i class="fa-solid fa-trash-can"></i></a>                                                
                                                <!--<a style="font-size: 13px;" class="btn btn-secondary" href="resetpass?id=${tk.id}"><i class="fa-solid fa-key"></i></a>-->

                                                <button style="font-size: 13px;" type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modal${tk.id}" data-bs-whatever="@mdo"><i class="fa-solid fa-key"></i></button>
                                                <div class="modal fade" id="modal${tk.id}" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                                    <div class="modal-dialog">
                                                        <div class="modal-content">
                                                            <div class="modal-header">
                                                                <h1 class="modal-title fs-5" id="exampleModalLabel">Thiết lập lại mật khẩu</h1>
                                                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                                            </div>
                                                            <form action="resetpassword" method="post">
                                                                <div class="modal-body">

                                                                    <div class="mb-3">
                                                                        <label for="recipient-name" class="col-form-label">Tên người dùng:</label>
                                                                        <input type="text" class="form-control" id="recipient-name"  value="${tk.userName}" readonly>
                                                                        <input type="hidden" name="userid" value="${tk.id}">
                                                                    </div>
                                                                    <div class="mb-3">
                                                                        <label for="message-text" class="col-form-label">Mật khẩu mới:</label>
                                                                        <input class="form-control" type="text" name="newpass" id="newpassword">
                                                                    </div>

                                                                </div>
                                                                <div class="modal-footer">
                                                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                                                                    <input type="submit" value="Lưu" class="btn btn-primary">
                                                                </div>
                                                            </form>
                                                        </div>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>

                                </tbody>
                            </table>
                            <nav aria-label="Page navigation">
                                <ul class="pagination justify-content-center">

                                    <!-- Nút Previous -->
                                    <li class="page-item ${page == 1 ? 'disabled' : ''}">
                                        <a class="page-link" href="?page=${page - 1}"><<</a>
                                    </li>

                                    <!-- Vòng lặp số trang -->
                                    <c:forEach var="i" begin="1" end="${totalPage}">
                                        <li class="page-item ${page == i ? 'active' : ''}">
                                            <a class="page-link" href="?page=${i}">${i}</a>
                                        </li>
                                    </c:forEach>

                                    <!-- Nút Next -->
                                    <li class="page-item ${page == totalPage ? 'disabled' : ''}">
                                        <a class="page-link" href="?page=${page + 1}">>></a>
                                    </li>
                                </ul>
                            </nav>

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="toast-container position-fixed top-0 end-0 p-3">
            <div id="myToast" class="toast" role="alert" aria-live="assertive" aria-atomic="true">
                <div class="toast-header">
                    <!--<img src="..." class="rounded me-2" alt="...">-->
                    <strong class="me-auto">Thông báo</strong>
                    <!--<small>11 mins ago</small>-->
                    <button type="button" class="btn-close" data-bs-dismiss="toast" aria-label="Close"></button>
                </div>
                <div class="toast-body">
                    <c:if test="${msg == 'success'}">
                        Đã cập nhật mật khẩu!
                    </c:if>
                    <c:if test="${msg == 'error'}">
                        Có lỗi xảy ra!                        
                    </c:if>
                </div>
            </div>
        </div>                                   

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
    </body>
</html>
<c:if test="${msg == 'error'}">
    <script>
                                                    var modelid = 'modal${tkid}';
                                                    var myModal = new bootstrap.Modal(document.getElementById(modelid));
                                                    myModal.show();
    </script>
</c:if>
<script>
    // Lấy phần tử toast
    if (${msg !=null}) {
        const toastElement = document.getElementById('myToast');
        const toast = new bootstrap.Toast(toastElement, {
            delay: 2000, // thời gian hiển thị
            autohide: true // tự ẩn sau khi hết thời gian
        });
    }

    // Hiển thị toast
    toast.show();
</script>

<c:remove var="msg"/>
