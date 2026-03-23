package controller;

import dal.ProductDAO;
import model.Product;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

@MultipartConfig(
    fileSizeThreshold   = 1024 * 1024,      // 1 MB
    maxFileSize         = 5 * 1024 * 1024,  // 5 MB
    maxRequestSize      = 10 * 1024 * 1024  // 10 MB
)
@WebServlet("/manageProducts")
public class ProductManagementServlet extends HttpServlet {
    private static final String UPLOAD_DIR = "image";
    private final ProductDAO dao = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        try {
            if (action == null || action.equals("list")) {
                String kw = req.getParameter("kw");
                List<Product> list = (kw != null && !kw.isBlank())
                    ? dao.searchByName(kw)
                    : dao.getAllProducts();
                req.setAttribute("products", list);
                req.getRequestDispatcher("/manageProducts.jsp").forward(req, resp);

            } else if (action.equals("new")) {
                Product p = new Product();
                p.setCreatedAt(new Date());
                req.setAttribute("product", p);
                req.getRequestDispatcher("/productForm.jsp").forward(req, resp);

            } else if (action.equals("edit")) {
                int id = Integer.parseInt(req.getParameter("id"));
                Product p = dao.getProductById(id);
                req.setAttribute("product", p);
                req.getRequestDispatcher("/productForm.jsp").forward(req, resp);

            } else if (action.equals("delete")) {
                int id = Integer.parseInt(req.getParameter("id"));
                dao.deleteProduct(id);
                resp.sendRedirect(req.getContextPath() + "/manageProducts");
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

@Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {
    req.setCharacterEncoding("UTF-8");
    try {
        String idStr = req.getParameter("productID");
        Product p = new Product();
        boolean isEdit = false;
        int id = 0;

        // Parse và chỉ set isEdit khi id > 0
        if (idStr != null && !idStr.isBlank()) {
            id = Integer.parseInt(idStr);
            if (id > 0) {
                isEdit = true;
                p.setProductID(id);
                // Lấy old; chắc chắn old != null
                Product old = dao.getProductById(id);
                p.setCreatedAt(old.getCreatedAt());
            }
        }
        if (!isEdit) {
            p.setCreatedAt(new Date());
        }

            // 2. Đọc các trường text
            p.setProductName(req.getParameter("productName"));
            p.setDescription(req.getParameter("description"));
            p.setPrice(Double.parseDouble(req.getParameter("price")));
            p.setStock(Integer.parseInt(req.getParameter("stock")));
            p.setBrand(req.getParameter("brand"));

            // 3. Xử lý phần upload ảnh
            Part filePart = req.getPart("imageFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName())
                                       .getFileName().toString();
                // Tạo folder nếu chưa có
                String appPath  = req.getServletContext().getRealPath("");
                String savePath = appPath + File.separator + UPLOAD_DIR;
                File uploadDir = new File(savePath);
                if (!uploadDir.exists()) uploadDir.mkdirs();

                // Lưu file
                filePart.write(savePath + File.separator + fileName);
                // Ghi đường dẫn relative vào DB
                p.setImageUrl(UPLOAD_DIR + "/" + fileName);
            } else if (isEdit) {
                // Nếu edit và không chọn file mới, giữ lại đường dẫn cũ
                String oldUrl = dao.getProductById(p.getProductID()).getImageUrl();
                p.setImageUrl(oldUrl);
            }

            // 4. Gọi DAO lưu/upsert
            if (isEdit) {
                dao.updateProduct(p);
            } else {
                dao.insertProduct(p);
            }

            // 5. Redirect về list
            resp.sendRedirect(req.getContextPath() + "/manageProducts");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
