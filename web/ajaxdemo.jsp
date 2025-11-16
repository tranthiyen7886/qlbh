<%-- 
    Document   : ajaxdemo
    Created on : 13 Nov 2025, 14:23:18
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <script>
            function searchProduct() {
                const keyword = document.getElementById("keyword").value;
                const xhr = new XMLHttpRequest();
                xhr.open("GET", "SearchServlet?keyword=" + encodeURIComponent(keyword), true);
                xhr.onload = function () {
                    if (xhr.status === 200) {
                        document.getElementById("result").innerHTML = xhr.responseText;
                    }
                };
                xhr.send();
            }

        </script>
    </head>
    <body>
        <!--<form action="">-->
            <input type="text" id="keyword" placeholder="Nhập tên sản phẩm...">
            <button onclick="searchProduct()">Tìm kiếm</button>
            <div id="result"></div>
        <!--</form>-->
    </body>
</html>
