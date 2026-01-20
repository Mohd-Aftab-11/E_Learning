package Student;

import DB.DbConnection;
import com.oreilly.servlet.multipart.FilePart;
import com.oreilly.servlet.multipart.MultipartParser;
import com.oreilly.servlet.multipart.ParamPart;
import com.oreilly.servlet.multipart.Part;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import static java.lang.System.out;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class StuUpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String enroll = null;
        String sname = null;
        try {
            HttpSession session = request.getSession(true);
            enroll = (String) session.getAttribute("enroll");
            sname = (String) session.getAttribute("sname");
            // System.out.println(enroll);
            if (enroll != null && sname != null) {
                //System.out.println("if  " + enroll);
                session.setAttribute("enroll", enroll);
                session.setAttribute("sname", sname);
            } else {
                // System.out.println("else  " + enroll);
                response.sendRedirect("UserLogin.jsp?error=Please Login");
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();

        }
        String[] value = new String[17];

        File f = null;
        int i = 0;
        long s = 0;

        try {
            MultipartParser mps = new MultipartParser(request, 5 * 1024 * 1024);
            Part part;
            while ((part = mps.readNextPart()) != null) {
                String name = part.getName();
                if (part.isParam()) {

                    System.out.print(i);
                    ParamPart paramPart = (ParamPart) part;

                    value[i] = paramPart.getStringValue();
                    System.out.println("value[" + i + "] = " + value[i]);
                    i++;

                } else if (part.isFile()) {
                    FilePart filePart = (FilePart) part;
                    String fileName = filePart.getFileName();
                    System.out.println(fileName);

                    if (fileName != null && !fileName.equals("")) {
                        f = new File(fileName);
                        s = filePart.writeTo(f);
                    }

                }
            }
            FileInputStream fis = null;
            if (f != null) {
                fis = new FileInputStream(f);
            }

            DbConnection db = new DbConnection();
            db.pstmt = db.con.prepareStatement("UPDATE stu_mstr SET sname=?, f_name=?, d_o_b=?, clas=?, College=?, city=?, state=?, country=?, mob=?, photo=?, email=? WHERE enrol_no=?"
            );

            db.pstmt.setString(1, value[2]);
            db.pstmt.setString(2, value[3]);
            db.pstmt.setString(3, value[4]);
            db.pstmt.setString(4, value[5]);
            db.pstmt.setString(5, value[6]);
            db.pstmt.setString(6, value[7]);
            db.pstmt.setString(7, value[8]);
            db.pstmt.setString(8, value[9]);
            db.pstmt.setString(9, value[10]);
            //db.pstmt.setString(10, value[9]);

            if (fis != null) {
                db.pstmt.setBinaryStream(10, fis, fis.available());
            } else {
                db.pstmt.setNull(10, java.sql.Types.BLOB);
            }

            db.pstmt.setString(11, value[12]);
            db.pstmt.setString(12, enroll);

            int j = db.pstmt.executeUpdate();

            if (j > 0) {
                // String lastiInsertId = null;
                //db.rst = db.stmt.executeQuery("UPDATE stu_login SET  hint_question = ?,  hint_answr = ? WHERE enrol_no = ? ");
                db.pstmt = db.con.prepareStatement("UPDATE stu_login SET  hint_question = ?,  hint_answr = ? WHERE enrol_no = ?");

                db.pstmt.setString(1, value[13]);
                db.pstmt.setString(2, value[14]);
                db.pstmt.setString(3, enroll);
                j = db.pstmt.executeUpdate();
                if (j > 0) {
                    response.sendRedirect("studentHome.jsp?msg=1");
                    return;
                }
            } else {
                response.sendRedirect("studentHome.jsp?msg=0");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}