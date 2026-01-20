package admin;

import DB.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AdminUpdtCursServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        String name = null;
        try {
            HttpSession session = request.getSession(true);
            name = (String) session.getAttribute("name");
            // System.out.println(enroll);
            if (name != null) {
                //System.out.println("if  " + enroll);

                session.setAttribute("name", name);
            } else {
                // System.out.println("else  " + enroll);
                response.sendRedirect("UserLogin.jsp?error=Please Login");
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        try {
            String ccode = request.getParameter("ccode");
            String cname = request.getParameter("cname");
            String duration = request.getParameter("duration");
            String description = request.getParameter("description");
            String fee = request.getParameter("fee");
           String path=request.getParameter("path");
            DbConnection db = new DbConnection();
            db.pstmt = db.con.prepareStatement("UPDATE course_mstr SET c_name = ?,  c_duration = ?,  description = ?,  Fee = ?,  path = ? WHERE c_code = ?;");
            db.pstmt.setString(1, cname);
            db.pstmt.setString(2, duration);
            db.pstmt.setString(3, description);
            db.pstmt.setString(4, fee);
            db.pstmt.setString(5, path);
            db.pstmt.setString(6, ccode);

            int j = db.pstmt.executeUpdate();
            if (j > 0) {
                response.sendRedirect("./adminHome.jsp?msg=1");
            } else {
                response.sendRedirect("./adminHome.jsp?msg=0");
            }
        } catch (Exception e) {
            out.println(e);
        } finally {
            out.close();
        }
    }
}