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
import com.eticaret.model.CartItem;
import com.eticaret.model.User;

@WebServlet("/place-order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO = new OrderDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (loggedInUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        @SuppressWarnings("unchecked")
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        
        if (cart != null && !cart.isEmpty()) {
            double totalAmount = 0;
            for (CartItem item : cart) {
                totalAmount += item.getSubtotal();
            }

            boolean isOrderPlaced = orderDAO.placeOrder(loggedInUser.getId(), cart, totalAmount);

            if (isOrderPlaced) {
                session.removeAttribute("cart");
                
                session.setAttribute("orderSuccess", "Siparişiniz başarıyla oluşturuldu!");
                response.sendRedirect("my-orders");
            } else {
                response.getWriter().println("Sipariş işlenirken bir hata oluştu.");
            }
        } else {
            response.sendRedirect("cart.jsp");
        }
    }
}