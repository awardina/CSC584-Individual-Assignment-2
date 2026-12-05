package com.csc584.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ViewProfilesServlet", urlPatterns = {"/ViewProfilesServlet"})
public class ViewProfilesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        List<ProfileBean> profiles = new ArrayList<ProfileBean>();
        List<String> programmes = new ArrayList<String>();

        // Get search and filter values
        String keyword = request.getParameter("keyword");
        String programmeFilter = request.getParameter("programme");
        String hobbyFilter = request.getParameter("hobby");

        if (keyword == null) {
            keyword = "";
        }

        if (programmeFilter == null) {
            programmeFilter = "";
        }

        if (hobbyFilter == null) {
            hobbyFilter = "";
        }

        keyword = keyword.trim();
        programmeFilter = programmeFilter.trim();
        hobbyFilter = hobbyFilter.trim();
        StringBuilder sql = new StringBuilder();

        sql.append("SELECT studentID, name, programme, ");
        sql.append("email, hobbies, introduction ");
        sql.append("FROM Profile WHERE 1=1 ");

        if (!keyword.isEmpty()) {
            sql.append("AND (LOWER(studentID) LIKE ? ");
            sql.append("OR LOWER(name) LIKE ?) ");
        }

        if (!programmeFilter.isEmpty()) {
            sql.append("AND LOWER(programme) = ? ");
        }

        if (!hobbyFilter.isEmpty()) {
            sql.append("AND LOWER(hobbies) LIKE ? ");
        }

        sql.append("ORDER BY name");

        try (Connection conn = DBConnection.getConnection()) {

            // Retrieve available programmes for dropdown
            String programmeSql =
                    "SELECT DISTINCT programme FROM Profile "
                    + "WHERE programme IS NOT NULL "
                    + "ORDER BY programme";

            try (PreparedStatement programmeStmt =
                    conn.prepareStatement(programmeSql);
                 ResultSet programmeRs =
                    programmeStmt.executeQuery()) {

                while (programmeRs.next()) {

                    String programme =
                            programmeRs.getString("programme");

                    if (programme != null
                            && !programme.trim().isEmpty()) {

                        programmes.add(programme);
                    }
                }
            }

            // Retrieve filtered student profiles
            try (PreparedStatement stmt =
                    conn.prepareStatement(sql.toString())) {

                int parameterIndex = 1;

                // Search Student ID or Name
                if (!keyword.isEmpty()) {

                    String searchValue = "%"
                            + keyword.toLowerCase(Locale.ROOT)
                            + "%";

                    stmt.setString(parameterIndex++, searchValue);
                    stmt.setString(parameterIndex++, searchValue);
                }

                // Filter by programme
                if (!programmeFilter.isEmpty()) {

                    stmt.setString(
                            parameterIndex++,
                            programmeFilter.toLowerCase(Locale.ROOT));
                }

                // Filter by hobbies
                if (!hobbyFilter.isEmpty()) {

                    String hobbyValue = "%"
                            + hobbyFilter.toLowerCase(Locale.ROOT)
                            + "%";

                    stmt.setString(parameterIndex++, hobbyValue);
                }

                try (ResultSet rs = stmt.executeQuery()) {

                    while (rs.next()) {

                        ProfileBean profile = new ProfileBean();

                        profile.setStudentID(
                                rs.getString("studentID"));

                        profile.setName(
                                rs.getString("name"));

                        profile.setProgramme(
                                rs.getString("programme"));

                        profile.setEmail(
                                rs.getString("email"));

                        profile.setHobbies(
                                rs.getString("hobbies"));

                        profile.setIntroduction(
                                rs.getString("introduction"));

                        profiles.add(profile);
                    }
                }
            }

        } catch (SQLException e) {

            log("Error retrieving filtered profiles", e);

            throw new ServletException(
                    "Unable to retrieve student profiles.", e);
        }

        request.setAttribute("profiles", profiles);
        request.setAttribute("programmes", programmes);

        request.setAttribute("keyword", keyword);
        request.setAttribute("programmeFilter", programmeFilter);
        request.setAttribute("hobbyFilter", hobbyFilter);

        request.getRequestDispatcher("/viewProfiles.jsp")
               .forward(request, response);
    }
}