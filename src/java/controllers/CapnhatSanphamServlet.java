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
@WebServlet(name = "CapnhatSanphamServlet", urlPatterns = {"/capnhatsanpham"})
public class CapnhatSanphamServlet extends HttpServlet {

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
        int id = Integer.parseInt(request.getParameter("id"));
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
        //Lấy đối tượng sản phẩm có id gửi lên
        SanPhamModel spModel = new SanPhamModel();
        Product product = spModel.getSanphamByID(id);
        //Cập nhật lại thông tin
        product.setName(name);
        product.setPrice(price);
        product.setQuantity(quantity);
        if (imgName != "") {
            product.setImage(imgName);
        }
        product.setCategory(category);
        product.setBrand(brand);
        product.setOrigin(origin);
        //Cập nhật vào CSDL
        HttpSession session = request.getSession();
        boolean kt = spModel.updateProduct(product);
        if (kt) {
            if (imgName != "") {
                String imgPath = getServletContext().getRealPath("/images");
                File file = new File(imgPath);
                part.write(imgPath + "/" + imgName);
            }
            session.setAttribute("message", "Đã cập nhật thông tin sản phẩm có mã là " + id);
            response.sendRedirect("admin");
        } else {
            session.setAttribute("error", "Có lỗi xảy ra");
            response.sendRedirect("suasanpham?id=" + id);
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
