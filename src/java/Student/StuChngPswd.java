package Student;

import DB.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class StuChngPswd extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        String hans = null;
        String cpswd = null;
        String npswd = null;
        String enroll = null;
        String sname = null;
        try {
            HttpSession session = request.getSession(true);
            enroll = (String) session.getAttribute("enroll");
            sname = (String) session.getAttribute("sname");
            // System.out.println(enroll);
            if (enroll != null || sname != null) {
                //System.out.println("if  " + enroll);
                session.setAttribute("enroll", enroll);
                session.setAttribute("sname", sname);
            } else {
                // System.out.println("else  " + enroll);
                response.sendRedirect("UserLogin.jsp?error=Please Login");
            }
        } catch (Exception e) {
            System.out.println(e);

        }
        try {
            hans = request.getParameter("hans");
            cpswd = request.getParameter("cpswd");
            npswd = request.getParameter("npswd");

            DbConnection db = new DbConnection();
            db.rst = db.stmt.executeQuery("select * from stu_login where enrol_no='" + enroll + "' and  pswd='" + cpswd + "' and hint_answr='" + hans + "'");
            if (db.rst.next()) {
                db.pstmt = db.con.prepareStatement("UPDATE stu_login SET  pswd='" + npswd + "'  WHERE enrol_no = '" + enroll + "'");
                int j = db.pstmt.executeUpdate();
                if (j > 0) {
                    response.sendRedirect("studentHome.jsp?msg=1");
                } else {
                    response.sendRedirect("studentHome.jsp?msg=0");
                }
            }
        } catch (Exception e) {
            System.out.println(e);
        } finally {
            out.close();
        }
    }
}