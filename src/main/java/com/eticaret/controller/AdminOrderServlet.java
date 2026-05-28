package com.eticaret.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.eticaret.dao.OrderDAO;
import com.eticaret.model.Order;
import com.eticaret.model.User;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();

    private boolean isAdmin(HttpServletRequest request) {
        User user = (User) request.getSession().getAttribute("loggedInUser");
        return user != null && "admin".equals(user.getRole());
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) { response.sendRedirect(request.getContextPath() + "/home"); return; }
        
        List<Order> listOrder = orderDAO.getAllOrders();
        request.setAttribute("listOrder", listOrder);
        request.getRequestDispatcher("/admin/orders.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) { response.sendRedirect(request.getContextPath() + "/home"); return; }
        
        request.setCharacterEncoding("UTF-8");
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");
        
        orderDAO.updateOrderStatus(orderId, status);
        
        response.sendRedirect("orders");
    }
}