package com.csc584.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EditProfileServlet", urlPatterns = {"/EditProfileServlet"})
public class EditProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentID = request.getParameter("studentID");

        if (studentID == null || studentID.trim().isEmpty()) {
            response.sendRedirect("ViewProfilesServlet");
            return;
        }

        String sql = "SELECT studentID, name, programme, "
                + "email, hobbies, introduction "
                + "FROM Profile WHERE studentID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, studentID);

            try (ResultSet rs = stmt.executeQuery()) {

                if (rs.next()) {

                    ProfileBean profile = new ProfileBean();

                    profile.setStudentID(rs.getString("studentID"));
                    profile.setName(rs.getString("name"));
                    profile.setProgramme(rs.getString("programme"));
                    profile.setEmail(rs.getString("email"));
                    profile.setHobbies(rs.getString("hobbies"));
                    profile.setIntroduction(
                            rs.getString("introduction"));

                    request.setAttribute("profile", profile);

                    request.getRequestDispatcher("/editProfile.jsp")
                           .forward(request, response);

                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Student profile not found.");
                }
            }

        } catch (SQLException e) {
            log("Error loading profile", e);
            throw new ServletException("Unable to load student profile.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String studentID = request.getParameter("studentID");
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
                || introduction == null
                || introduction.trim().isEmpty()) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Please complete all fields.");
            return;
        }

        if (studentID.length() > 20
                || name.trim().length() > 100
                || programme.trim().length() > 100
                || email.trim().length() > 100
                || hobbies.trim().length() > 255
                || introduction.trim().length() > 500) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST, "One or more fields exceed the allowed length.");
            return;
        }

        String sql = "UPDATE Profile SET " + "name = ?, programme = ?, email = ?, " + "hobbies = ?, introduction = ? " + "WHERE studentID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, name.trim());
            stmt.setString(2, programme.trim());
            stmt.setString(3, email.trim());
            stmt.setString(4, hobbies.trim());
            stmt.setString(5, introduction.trim());
            stmt.setString(6, studentID);

            int rowsUpdated = stmt.executeUpdate();

            if (rowsUpdated == 1) {
                response.sendRedirect("ViewProfilesServlet?updated=1");
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Student profile not found.");
            }

        } catch (SQLException e) {
            log("Error updating profile", e);
            throw new ServletException("Unable to update student profile.", e);
        }
    }
}
