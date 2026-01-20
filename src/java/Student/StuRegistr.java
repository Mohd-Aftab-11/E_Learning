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
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class StuRegistr extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        java.util.Map<String, String> params = new java.util.HashMap<>();
        File uploadedFile = null;
        try {
            MultipartParser mps = new MultipartParser(request, 10 * 1024 * 1024);
            Part part;

            while ((part = mps.readNextPart()) != null) {

                if (part.isParam()) {
                    ParamPart p = (ParamPart) part;
                    params.put(p.getName(), p.getStringValue());
                }
                if (part.isFile()) {
                    FilePart fp = (FilePart) part;
                    String fileName = fp.getFileName();
                    if (fileName != null) {
                        uploadedFile = File.createTempFile("photo_", "_" + fileName);
                        fp.writeTo(uploadedFile);
                    }
                }
            }
            // ===== FORM VALUES =====
            String sname = params.get("name");
            String sfname = params.get("sfname");
            String dob = params.get("dob");
            String clas = params.get("clas");
            String college = params.get("college");
            String city = params.get("city");
            String state = params.get("state");
            String country = params.get("country");
            String mob = params.get("mob");
            String course = params.get("course");
            String email = params.get("email");
            String usrlogin = params.get("usrlogin");
            String pswd = params.get("pswd");
            String hquest = params.get("hquest");
            String hanswr = params.get("hanswr");

            DbConnection db = new DbConnection();

            // ===== INSERT STUDENT (SAFE GENERATED KEY) =====
            db.pstmt = db.con.prepareStatement(
                    "INSERT INTO stu_mstr(enrol_date, sname, f_name, d_o_b, clas, College, city, state, country, mob, course, photo, email) "
                    + "VALUES (CURDATE(),?,?,?,?,?,?,?,?,?,?,?,?)",
                    Statement.RETURN_GENERATED_KEYS
            );

            db.pstmt.setString(1, sname);
            db.pstmt.setString(2, sfname);
            db.pstmt.setString(3, dob);
            db.pstmt.setString(4, clas);
            db.pstmt.setString(5, college);
            db.pstmt.setString(6, city);
            db.pstmt.setString(7, state);
            db.pstmt.setString(8, country);
            db.pstmt.setString(9, mob);
            db.pstmt.setString(10, course);

            if (uploadedFile != null) {
                db.pstmt.setBinaryStream(11, new FileInputStream(uploadedFile), (int) uploadedFile.length());
            } else {
                db.pstmt.setNull(11, java.sql.Types.BLOB);
            }

            db.pstmt.setString(12, email);

            int i = db.pstmt.executeUpdate();

            if (i > 0) {

                // ===== GET ENROLL NO (NO LAST_INSERT_ID ISSUE) =====
                java.sql.ResultSet rs = db.pstmt.getGeneratedKeys();
                rs.next();
                String enrolNo = rs.getString(1);

                // ===== LOGIN TABLE =====
                db.pstmt = db.con.prepareStatement(
                        "INSERT INTO stu_login(enrol_no, user_id, pswd, hint_question, hint_answr) VALUES (?,?,?,?,?)"
                );
                db.pstmt.setString(1, enrolNo);
                db.pstmt.setString(2, usrlogin);
                db.pstmt.setString(3, pswd);
                db.pstmt.setString(4, hquest);
                db.pstmt.setString(5, hanswr);
                db.pstmt.executeUpdate();

                // ===== FEE TABLE =====
                db.pstmt = db.con.prepareStatement(
                        "INSERT INTO stu_fee(enrol_no, c_code) VALUES (?,?)"
                );
                db.pstmt.setString(1, enrolNo);
                db.pstmt.setString(2, course);
                db.pstmt.executeUpdate();

                // ✅ SUCCESS REDIRECT
                response.sendRedirect("stuCompltRegist.jsp?enrol=" + enrolNo);
                return;
            }

            response.sendRedirect("stuFailRegist.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("stuFailRegist.jsp?error=server");
        } finally {
            if (uploadedFile != null && uploadedFile.exists()) {
                uploadedFile.delete();
            }
            out.close();
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
