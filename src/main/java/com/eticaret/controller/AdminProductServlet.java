package com.eticaret.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.eticaret.dao.CategoryDAO;
import com.eticaret.dao.ProductDAO;
import com.eticaret.model.Category;
import com.eticaret.model.Product;
import com.eticaret.model.User;

@WebServlet("/admin/products")
public class AdminProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDAO productDAO = new ProductDAO();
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
            List<Category> listCategory = categoryDAO.getAllCategories();
            request.setAttribute("listCategory", listCategory);
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Product existingProduct = productDAO.getProductById(id);
            List<Category> listCategory = categoryDAO.getAllCategories();
            
            request.setAttribute("product", existingProduct);
            request.setAttribute("listCategory", listCategory);
            request.getRequestDispatcher("/admin/product-form.jsp").forward(request, response);
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            productDAO.deleteProduct(id);
            response.sendRedirect("products");
        } else {
            List<Product> listProduct = productDAO.getAllProducts();
            request.setAttribute("listProduct", listProduct);
            request.getRequestDispatcher("/admin/products.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) { response.sendRedirect(request.getContextPath() + "/home"); return; }
        request.setCharacterEncoding("UTF-8");

        Product product = new Product();
        product.setName(request.getParameter("name"));
        product.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));
        product.setDescription(request.getParameter("description"));
        product.setPrice(Double.parseDouble(request.getParameter("price")));
        product.setStock(Integer.parseInt(request.getParameter("stock")));
        product.setImageUrl(request.getParameter("imageUrl"));
        product.setActive(request.getParameter("isActive") != null);

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.isEmpty()) {
            productDAO.addProduct(product);
        } else {
            product.setId(Integer.parseInt(idStr));
            productDAO.updateProduct(product);
        }
        
        response.sendRedirect("products");
    }
}