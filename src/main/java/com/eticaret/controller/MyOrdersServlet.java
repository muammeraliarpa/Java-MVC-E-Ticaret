package com.eticaret.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.eticaret.dao.OrderDAO;
import com.eticaret.model.Order;
import com.eticaret.model.User;

@WebServlet("/my-orders")
public class MyOrdersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        List<Order> myOrders = orderDAO.getOrdersByUserId(loggedInUser.getId());
        
        request.setAttribute("orderList", myOrders);
        request.getRequestDispatcher("my-orders.jsp").forward(request, response);
    }
}