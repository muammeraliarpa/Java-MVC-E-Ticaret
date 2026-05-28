package com.eticaret.controller;

import java.io.IOException;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.eticaret.dao.AdminDAO;
import com.eticaret.model.User;

@WebServlet("/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private AdminDAO adminDAO = new AdminDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("home");
            return;
        }

        Map<String, Integer> stats = adminDAO.getDashboardStats();
        request.setAttribute("stats", stats);
        
        request.getRequestDispatcher("admin/dashboard.jsp").forward(request, response);
    }
}