package controller;

import dal.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name="RegisterServlet", urlPatterns={"/register"})
public class RegisterServlet extends HttpServlet {
    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Chuyển đến register.jsp
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // 1. Lấy param từ form
        String fullname = req.getParameter("fullname");
        String email    = req.getParameter("email");
        String pwd      = req.getParameter("password");
        String confirm  = req.getParameter("confirm");

        String error = null, success = null;

        // 2. Kiểm tra null trước khi trim
        if (fullname == null || email == null || pwd == null || confirm == null) {
            error = "Vui lòng điền đầy đủ thông tin.";
        } else {
            fullname = fullname.trim();
            email    = email.trim();
            // 3. Xác thực password
            if (!pwd.equals(confirm)) {
                error = "Password và Confirm Password không khớp.";
            } else {
                try {
                    // 4. Kiểm tra username/email tồn tại
                    if (dao.existsByUsernameOrEmail(fullname, email)) {
                        error = "Username hoặc Email đã được sử dụng.";
                    } else {
                        // 5. Tạo User và lưu
                        User u = new User();
                        u.setUsername(fullname);    // fullname dùng làm username
                        u.setEmail(email);
                        u.setPassword(pwd);         // TODO: hash trước khi lưu
                        u.setFullName(fullname);    // bạn có thể tách biệt FullName nếu muốn
                        u.setAddress("");
                        u.setPhone("");
                        u.setRole("user");

                        boolean inserted = dao.insert(u);
                        if (inserted) {
                            success = "Đăng ký thành công! Bạn có thể đăng nhập ngay.";
                        } else {
                            error = "Có lỗi khi lưu dữ liệu, vui lòng thử lại.";
                        }
                    }
                } catch (SQLException ex) {
                    ex.printStackTrace();
                    error = "Lỗi hệ thống, vui lòng thử lại sau.";
                }
            }
        }

        // 6. Trả về JSP với thông báo
req.setAttribute("error", error);
        req.setAttribute("success", success);
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }
}