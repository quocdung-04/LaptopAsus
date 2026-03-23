package controller;

import dal.ProductDAO;
import model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/products")
public class ProductsServlet extends HttpServlet {
    private ProductDAO dao = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
               String keyword = req.getParameter("keyword");
        try {
            List<Product> products;
            if (keyword != null && !keyword.trim().isEmpty()) {
                products = dao.searchByName(keyword.trim());
            } else {
                products = dao.getAllProducts();
            }
            req.setAttribute("products", products);
            req.setAttribute("keyword", keyword);
            // currentCategory có thể dùng query param nếu cần
            req.setAttribute("currentCategory", req.getParameter("category"));
            req.getRequestDispatcher("products.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
