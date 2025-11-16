/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import entities.Product;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import models.SanPhamModel;

/**
 *
 * @author Admin
 */
@MultipartConfig
@WebServlet(name = "ThemSanphamServlet", urlPatterns = {"/themsanpham"})
public class ThemSanphamServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        //lấy thông tin từ form
        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price").toString());
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String category = request.getParameter("category");
        String brand = request.getParameter("brand");
        String origin = request.getParameter("origin");
        String description = request.getParameter("description");
        //Lấy thông tin hình ảnh
        Part part = request.getPart("image");
        String imgName = part.getSubmittedFileName();
        //Tạo 1 đối tượng sản phẩm
        Product product = new Product();
        product.setName(name);
        product.setPrice(price);
        product.setQuantity(quantity);
        product.setImage(imgName);
        product.setCategory(category);
        product.setBrand(brand);
        product.setOrigin(origin);

        //Thêm sản phẩm vào bảng
        SanPhamModel spModel = new SanPhamModel();
        boolean kt = spModel.addProduct(product);
        
        //Lấy đường dẫn vật lý của thư mục lưu ảnh
        String imgPath = getServletContext().getRealPath("/images");

        HttpSession session = request.getSession();
        if (kt) {
            if (imgName != "") { //up ảnh lên server
                File file = new File(imgPath);
                part.write(imgPath + "/" + imgName);
            }
            session.setAttribute("message", "Thêm thành công");
            response.sendRedirect("admin");
            // request.getRequestDispatcher("admin").forward(request, response);
        } else {
            session.setAttribute("error", "Có lỗi xảy ra");
            response.sendRedirect("themsanpham.jsp");
            //request.getRequestDispatcher("themsanpham.jsp").forward(request, response);
        }

    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
