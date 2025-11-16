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
@WebServlet(name = "DangNhapServlet", urlPatterns = {"/dangnhap"})
public class DangNhapServlet extends HttpServlet {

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
        
        TaiKhoanModel tkModel = new TaiKhoanModel();
        User user = tkModel.dangNhap(userName);
        HttpSession session = request.getSession();
        
        if (user == null) {
            session.setAttribute("error", "Sai tên đăng nhập!");
            session.setAttribute("username", userName);
            response.sendRedirect("dangnhap.jsp");
        } else {
            String storedPass = tkModel.getStoredPassword(userName);
            try {
                boolean kt = MaHoa.verifyPassword(pass, storedPass);
                if (kt) {//Đăng nhập thành công
                    session.setAttribute("user", user);
                    if (user.getRole() == 0) {
                        response.sendRedirect("getlistsanpham");
                    } else {
                        response.sendRedirect("admin");
                    }
                } else {
                    session.setAttribute("error", "Sai mật khẩu!");
                    session.setAttribute("username", userName);
                    session.setAttribute("pass", pass);
                    response.sendRedirect("dangnhap.jsp");
                }
            } catch (Exception ex) {
                Logger.getLogger(DangNhapServlet.class.getName()).log(Level.SEVERE, null, ex);
                session.setAttribute("error", "Có lỗi xảy ra!");
                session.setAttribute("username", userName);
                session.setAttribute("pass", pass);
                response.sendRedirect("dangnhap.jsp");
            }
            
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
