package admin;

import DB.DbConnection;
import java.io.IOException;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ContactServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String message = request.getParameter("message");

        try {
            DbConnection db = new DbConnection();

            String sql = "INSERT INTO contact_us(name, email, message) VALUES (?,?,?)";
            PreparedStatement ps = db.con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, message);
            ps.executeUpdate();
            response.sendRedirect("contact-us.html?msg=success");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("contact-us.html?msg=error");
        }
    }
}
