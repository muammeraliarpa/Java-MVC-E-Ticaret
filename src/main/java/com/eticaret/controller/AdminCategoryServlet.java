package com.eticaret.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.eticaret.dao.CategoryDAO;
import com.eticaret.model.Category;
import com.eticaret.model.User;

@WebServlet("/admin/categories")
public class AdminCategoryServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CategoryDAO categoryDAO = new CategoryDAO();

    private boolean isAdmin(HttpServletRequest request) {
        User user = (User) request.getSession().getAttribute("loggedInUser");
        return user != null && "admin".equals(user.getRole());
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) { response.sendRedirect(request.getContextPath() + "/home"); return; }
        
        String action = request.getParameter("action");
        if (action == null) action = "list";

        if ("new".equals(action)) {
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Category existingCategory = categoryDAO.getCategoryById(id);
            request.setAttribute("category", existingCategory);
            request.getRequestDispatcher("/admin/category-form.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            categoryDAO.deleteCategory(id);
            response.sendRedirect("categories");
        } else {
            List<Category> listCategory = categoryDAO.getAllCategories();
            request.setAttribute("listCategory", listCategory);
            request.getRequestDispatcher("/admin/categories.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) { response.sendRedirect(request.getContextPath() + "/home"); return; }
        request.setCharacterEncoding("UTF-8");

        Category category = new Category();
        category.setName(request.getParameter("name"));
        category.setDescription(request.getParameter("description"));
        category.setActive(request.getParameter("isActive") != null); 

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            categoryDAO.addCategory(category);
        } else {
            category.setId(Integer.parseInt(idStr));
            categoryDAO.updateCategory(category);
        }
        
        response.sendRedirect("categories");
    }
}