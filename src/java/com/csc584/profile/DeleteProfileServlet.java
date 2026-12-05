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

@WebServlet(name = "DeleteProfileServlet", urlPatterns = {"/DeleteProfileServlet"})
public class DeleteProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Get Student ID from delete form
        String studentID = request.getParameter("studentID");

        // Validate Student ID
        if (studentID == null || studentID.trim().isEmpty()) {

            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Student ID is required.");
            return;
        }

        // SQL DELETE statement
        String sql = "DELETE FROM Profile WHERE studentID = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, studentID);

            int rowsDeleted = stmt.executeUpdate();

            if (rowsDeleted == 1) {
                response.sendRedirect("ViewProfilesServlet?deleted=1");

            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Student profile not found.");
            }

        } catch (SQLException e) {
            log("Error deleting profile", e);

            throw new ServletException("Unable to delete student profile.", e);
        }
    }
}