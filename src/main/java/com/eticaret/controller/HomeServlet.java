package com.eticaret.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.eticaret.dao.CategoryDAO;
import com.eticaret.dao.ProductDAO;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("categoryList", new CategoryDAO().getAllCategories());
        
        String catId = request.getParameter("categoryId");
        
        if (catId != null && !catId.isEmpty()) {
            request.setAttribute("productList", new ProductDAO().getActiveProductsByCategory(Integer.parseInt(catId)));
        } else {
            request.setAttribute("productList", new ProductDAO().getAllActiveProducts());
        }
        
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}