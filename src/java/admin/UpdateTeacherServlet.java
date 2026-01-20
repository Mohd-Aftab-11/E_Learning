package admin;

import DB.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class UpdateTeacherServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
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
            String tid = request.getParameter("tid");
            String tname = request.getParameter("tname");
            String d_o_j = request.getParameter("d_o_j");
            String address = request.getParameter("address");
            String qualifctn = request.getParameter("qualifctn");
            String university = request.getParameter("university");
            String course = request.getParameter("course");
            String mob = request.getParameter("mob");
            String email = request.getParameter("email");
            System.out.println(tid);
            String pswd = request.getParameter("pswd");
            DbConnection db = new DbConnection();
            db.pstmt = db.con.prepareStatement("UPDATE teacher_mstr SET tname = ?,  d_o_j = ?,  address = ?,  tqualification = ?,  university = ?,  course = ?,  mob = ?,  email = ?,  pswd = ? WHERE t_id = ?;");
            db.pstmt.setString(1, tname);
            db.pstmt.setString(2, d_o_j);
            db.pstmt.setString(3, address);
            db.pstmt.setString(4, qualifctn);
            db.pstmt.setString(5, university);
            db.pstmt.setString(6, course);
            db.pstmt.setString(7, mob);
            db.pstmt.setString(8, email);

            db.pstmt.setString(9, pswd);
            db.pstmt.setString(10, tid);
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