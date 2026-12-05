package com.csc584.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String studentID = request.getParameter("studentId");
        String name = request.getParameter("name");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        if (studentID == null || studentID.trim().isEmpty()
                || name == null || name.trim().isEmpty()
                || programme == null || programme.trim().isEmpty()
                || email == null || email.trim().isEmpty()
                || hobbies == null || hobbies.trim().isEmpty()
                || introduction == null || introduction.trim().isEmpty()) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Please complete all profile fields.");
            return;
        }

        ProfileBean profile = new ProfileBean();

        profile.setStudentID(studentID.trim());
        profile.setName(name.trim());
        profile.setProgramme(programme.trim());
        profile.setEmail(email.trim());
        profile.setHobbies(hobbies.trim());
        profile.setIntroduction(introduction.trim());

        String sql = "INSERT INTO Profile " + "(studentID, name, programme, email, hobbies, introduction) "  + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, profile.getStudentID());
            stmt.setString(2, profile.getName());
            stmt.setString(3, profile.getProgramme());
            stmt.setString(4, profile.getEmail());
            stmt.setString(5, profile.getHobbies());
            stmt.setString(6, profile.getIntroduction());

            int rowsInserted = stmt.executeUpdate();

            if (rowsInserted == 1) {

                request.setAttribute("profile", profile);

                request.getRequestDispatcher("/profile.jsp")
                       .forward(request, response);

            } else {
                throw new ServletException("Profile could not be saved.");
            }

        } catch (SQLException e) {

            log("Error saving profile", e);

            throw new ServletException("Database error while saving profile.", e);
        }
    }
}