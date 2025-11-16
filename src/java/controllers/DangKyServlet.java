/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controllers;

import entities.User;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.logging.Level;
import java.util.logging.Logger;
import models.TaiKhoanModel;
import util.MaHoa;

/**
 *
 * @author Admin
 */
@WebServlet(name = "DangKyServlet", urlPatterns = {"/dangky"})
public class DangKyServlet extends HttpServlet {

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
        String userName = request.getParameter("username");
        String pass = request.getParameter("password");
        String repass = request.getParameter("repassword");
        String email = request.getParameter("email");
        String fullName = request.getParameter("fullname");
        
        User user = new User();
        user.setUserName(userName);
        user.setEmail(email);
        user.setFullName(fullName);
        user.setRole(0);
        
        HttpSession session = request.getSession();
        
        if (!pass.equals(repass)) {
            session.setAttribute("user", user);
            session.setAttribute("pass", pass);
            session.setAttribute("error", "Mật khẩu nhắc lại không đúng!");
        } else {
            try {
                String storedPass = MaHoa.createStoredPassword(pass);
                user.setPassword(storedPass);
                //Thêm user
                TaiKhoanModel tkModel = new TaiKhoanModel();
                boolean kt = tkModel.addUser(user);
                if (kt) {
                    session.setAttribute("thongbao", "Đăng ký thành công. ");
                } else {
                    session.setAttribute("user", user);
                    session.setAttribute("pass", pass);
                    session.setAttribute("error", "Có lỗi xảy ra");
                }
            } catch (Exception ex) {
                session.setAttribute("error", "Có lỗi xảy ra");
            }
        }
        response.sendRedirect("dangky.jsp");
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
