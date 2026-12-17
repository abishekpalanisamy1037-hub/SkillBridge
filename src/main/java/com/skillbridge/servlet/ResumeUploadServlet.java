package com.skillbridge.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.UUID;

import java.sql.Connection;
import java.sql.PreparedStatement;
import com.skillbridge.DBConnection;
import com.skillbridge.ResumeOCR;
import java.util.List;
import com.skillbridge.SkillExtractor;

import com.skillbridge.SkillExtractor;
import java.util.List;

@WebServlet("/upload")
@MultipartConfig(
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 6 * 1024 * 1024
)
public class ResumeUploadServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("studentId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        Part filePart = request.getPart("resume");

        if (filePart == null || filePart.getSize() == 0) {
            response.getWriter().println("Please select a PDF file.");
            return;
        }

        if (filePart.getSize() > 5 * 1024 * 1024) {
            response.getWriter().println("File size must be below 5 MB.");
            return;
        }

        byte[] fileBytes = filePart.getInputStream().readAllBytes();

        if (fileBytes.length < 5 ||
            fileBytes[0] != '%' ||
            fileBytes[1] != 'P' ||
            fileBytes[2] != 'D' ||
            fileBytes[3] != 'F' ||
            fileBytes[4] != '-') {

            response.getWriter().println("Only valid PDF files are allowed.");
            return;
        }

        Path uploadFolder = Paths.get(
            System.getProperty("user.home"),
            "SkillBridgeUploads"
        );

        Files.createDirectories(uploadFolder);

        String fileName = UUID.randomUUID() + ".pdf";

        Path filePath = uploadFolder.resolve(fileName);

        Files.write(filePath, fileBytes);
        System.out.println("Uploaded PDF Path: " + filePath);
System.out.println("Uploaded PDF Size: " + Files.size(filePath));
        String extractedText =
        ResumeOCR.extractText(filePath.toString());

        List<String> extractedSkills =
    SkillExtractor.extractSkills(extractedText);

System.out.println("Extracted Skills:");
System.out.println(extractedSkills);
        
System.out.println("OCR Extracted Resume Text:");
System.out.println(extractedText);
System.out.println("Extracted Resume Text:");
System.out.println(extractedText);

String sql = "INSERT INTO resumes (student_id, file_name, file_path, extracted_text, extracted_skills) VALUES (?, ?, ?, ?, ?)";
try (Connection con = DBConnection.getConnection()) {

    if (con == null) {
        throw new Exception("Database connection failed!");
    }

    try (PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, (int) session.getAttribute("studentId"));
ps.setString(2, fileName);
ps.setString(3, filePath.toString());
ps.setString(4, extractedText);
ps.setString(5, String.join(", ", extractedSkills));
        ps.executeUpdate();
    }

} catch (Exception e) {
    e.printStackTrace();
    response.getWriter().println("Resume uploaded, but database saving failed.");
    return;
}
        response.setContentType("text/html;charset=UTF-8");

      response.getWriter().println(
    "<!DOCTYPE html>" +
    "<html><head><title>Upload Success</title>" +
    "<style>" +
    "body{background:#080d1b;color:#f1f5f9;font-family:Arial;text-align:center;padding-top:150px;}" +
    ".box{background:#111a2e;border:1px solid #26334d;border-radius:18px;padding:45px;width:400px;max-width:85%;margin:auto;}" +
    "h2{color:#38bdf8;}" +
    "a{display:inline-block;background:linear-gradient(135deg,#6366f1,#8b5cf6);color:white;padding:13px 25px;border-radius:9px;text-decoration:none;margin-top:20px;}" +
    "</style></head><body>" +
    "<div class='box'>" +
    "<h2>Resume Uploaded Successfully!</h2>" +
    "<p>Your resume has been saved successfully.</p>" +
    "<a href='my-resumes'>View My Resumes</a>" +
    "<br><a href='dashboard.jsp'>Back to Dashboard</a>" +
    "</div></body></html>"
);
    }
}