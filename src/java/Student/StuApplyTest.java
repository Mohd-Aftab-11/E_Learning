package Student;

import DB.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class StuApplyTest extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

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
            DbConnection db = new DbConnection();
            db.rst = db.stmt.executeQuery("select applied from test where enrol_no='" + enroll + "'");
          if(db.rst.next())
          {
            System.out.println(enroll);
            if (db.rst.getString(1).equals("0")) {
                db.pstmt = db.con.prepareStatement("UPDATE test SET  applied=1  WHERE enrol_no = '" + enroll + "'");
                int j = db.pstmt.executeUpdate();
                if (j > 0) {
                    response.sendRedirect("./studentHome.jsp?msg=3");
                } else {
                    response.sendRedirect("./studentHome.jsp?msg=0");
                }
            } else {
                response.sendRedirect("./studentHome.jsp?msg=2");
            }
            }
        } catch (Exception e) {
            System.out.println(e);
        } finally {
            out.close();
        }
    }
}