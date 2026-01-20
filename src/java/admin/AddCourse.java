package admin;

import DB.DbConnection;
import java.io.File;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/addcourse")
@MultipartConfig
public class AddCourse extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String ccode = request.getParameter("cname");
        String cname = request.getParameter("tname");
        String duration = request.getParameter("address");
        String description = request.getParameter("qualifctn");
        String fee = request.getParameter("university");

        try {
            DbConnection db = new DbConnection();

            // 🔍 CHECK DUPLICATE COURSE CODE
            String checkSql = "SELECT c_code FROM course_mstr WHERE c_code=?";
            PreparedStatement checkPs = db.con.prepareStatement(checkSql);
            checkPs.setString(1, ccode);
            ResultSet rs = checkPs.executeQuery();

            if (rs.next()) {
                // ❌ Already exists
                response.sendRedirect("adminAddCourse.jsp?msg=duplicate");
                return;
            }

            // 📁 FILE UPLOAD
            Part filePart = request.getPart("course");
            String fileName = filePart.getSubmittedFileName();

            String uploadPath = getServletContext().getRealPath("") + File.separator + "Course";
            File dir = new File(uploadPath);
            if (!dir.exists()) dir.mkdir();

            filePart.write(uploadPath + File.separator + fileName);

            // ✅ INSERT DATA
            String sql = "INSERT INTO course_mstr VALUES (?,?,?,?,?,?)";
            PreparedStatement ps = db.con.prepareStatement(sql);
            ps.setString(1, ccode);
            ps.setString(2, cname);
            ps.setString(3, duration);
            ps.setString(4, description);
            ps.setString(5, fee);
            ps.setString(6, "Course/" + fileName);

            ps.executeUpdate();

            response.sendRedirect("adminAddCourse.jsp?msg=success");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminAddCourse.jsp?msg=error");
        }
    }
}