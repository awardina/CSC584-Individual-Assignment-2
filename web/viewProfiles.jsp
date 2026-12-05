<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="com.csc584.profile.ProfileBean" %>

<%!
    // Safely display student information
    public String escapeHtml(String value) {
        if (value == null) {
            return "";
        }

        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    // Retrieve profiles and available programmes
    List<ProfileBean> profiles =
            (List<ProfileBean>) request.getAttribute("profiles");

    List<String> programmes =
            (List<String>) request.getAttribute("programmes");

    if (profiles == null || programmes == null) {
        response.sendRedirect("ViewProfilesServlet");
        return;
    }

    // Retrieve search and filter values
    String keyword =
            (String) request.getAttribute("keyword");

    String programmeFilter =
            (String) request.getAttribute("programmeFilter");

    String hobbyFilter =
            (String) request.getAttribute("hobbyFilter");

    if (keyword == null) {
        keyword = "";
    }

    if (programmeFilter == null) {
        programmeFilter = "";
    }

    if (hobbyFilter == null) {
        hobbyFilter = "";
    }

    // Check if search or filters are active
    boolean filtering =
            !keyword.isEmpty()
            || !programmeFilter.isEmpty()
            || !hobbyFilter.isEmpty();

    // Success messages
    boolean updated =
            "1".equals(request.getParameter("updated"));

    boolean deleted =
            "1".equals(request.getParameter("deleted"));
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Saved Profiles | Home</title>

    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <div class="website-container">

        <!-- WEBSITE HEADER -->
        <header class="site-header">

            <div class="header-decoration">
                ✿ ♡ ✧ ♡ ✿
            </div>

            <h1>profile management</h1>

            <p class="subtitle">
                ~ a collection of profiles ~
            </p>

            <nav class="navigation">
                <a href="index.html">♡ home</a>
                <a href="ViewProfilesServlet">✿ all profiles</a>
            </nav>

        </header>


        <!-- SAVED PROFILES SECTION -->
        <main class="profiles-container">

            <h2>Saved Profiles</h2>

            <div class="floral-divider">
                ✿ ───── ♡ ───── ✿
            </div>


            <!-- SUCCESS MESSAGE AFTER EDITING -->
            <% if (updated) { %>

                <div class="success-message">
                    ♡ Profile updated successfully! ♡
                </div>

            <% } %>


            <!-- SUCCESS MESSAGE AFTER DELETING -->
            <% if (deleted) { %>

                <div class="success-message">
                    ♡ Profile deleted successfully! ♡
                </div>

            <% } %>


            <!-- SEARCH AND FILTER FORM -->
            <div class="profile-search-section">

                <form action="ViewProfilesServlet"
                      method="get"
                      class="profile-filter-form">

                    <p class="filter-heading">
                        ♡ Find a Student ♡
                    </p>

                    <!-- SEARCH BY NAME OR STUDENT ID -->
                    <input type="text"
                           name="keyword"
                           class="filter-keyword"
                           placeholder="♡ Search by Student ID or Name"
                           value="<%= escapeHtml(keyword) %>">


                    <!-- FILTER FIELDS -->
                    <div class="filter-fields">

                        <!-- PROGRAMME DROPDOWN -->
                        <div class="filter-field">

                            <label for="programmeFilter">
                                ✧ Programme
                            </label>

                            <select id="programmeFilter"
                                    name="programme"
                                    class="filter-select">

                                <option value="">
                                    All Programmes
                                </option>

                                <% for (String programme : programmes) { %>

                                    <option value="<%= escapeHtml(programme) %>"
                                        <%= programme.equals(programmeFilter)
                                                ? "selected" : "" %>>

                                        <%= escapeHtml(programme) %>

                                    </option>

                                <% } %>

                            </select>

                        </div>


                        <!-- HOBBIES FILTER -->
                        <div class="filter-field">

                            <label for="hobbyFilter">
                                ✿ Hobbies
                            </label>

                            <input type="text"
                                   id="hobbyFilter"
                                   name="hobby"
                                   class="filter-hobby"
                                   placeholder="e.g. Reading"
                                   value="<%= escapeHtml(hobbyFilter) %>">

                        </div>

                    </div>


                    <!-- FILTER BUTTONS -->
                    <div class="filter-actions">

                        <button type="submit"
                                class="search-button">
                            ✿ Apply Filters
                        </button>

                        <a href="ViewProfilesServlet"
                           class="clear-search-button">
                            ♡ Show All
                        </a>

                    </div>

                </form>

            </div>


            <!-- DISPLAY PROFILE COUNT -->
            <p class="profile-count">

                <% if (filtering) { %>

                    <%= profiles.size() %> matching profile(s) found

                <% } else { %>

                    <%= profiles.size() %> saved profile(s)

                <% } %>

            </p>


            <!-- CHECK IF PROFILES EXIST -->
            <% if (profiles.isEmpty()) { %>

                <div class="empty-profiles">

                    <% if (filtering) { %>

                        <p>
                            No profiles match your search or filters.
                        </p>

                        <p>
                            Try another Name, Programme, or Hobby.
                        </p>

                    <% } else { %>

                        <p>
                            No profiles have been saved yet.
                        </p>

                    <% } %>

                    <a href="ViewProfilesServlet"
                       class="back-button">
                        ♡ Show All Profiles ♡
                    </a>

                </div>

            <% } else { %>


                <!-- TWO-COLUMN STUDENT GRID -->
                <div class="profiles-grid">

                    <% for (ProfileBean profile : profiles) { %>

                        <!-- STUDENT CARD -->
                        <div class="saved-profile-card">

                            <div class="saved-profile-decoration">
                                ♡ ✿ ♡
                            </div>


                            <!-- STUDENT NAME -->
                            <h3>
                                <%= escapeHtml(profile.getName()) %>
                            </h3>


                            <!-- STUDENT ID -->
                            <p class="student-id">
                                <%= escapeHtml(profile.getStudentID()) %>
                            </p>


                            <!-- STUDENT DETAILS -->
                            <div class="saved-profile-info">

                                <p>
                                    <strong>✧ Programme:</strong>
                                    <%= escapeHtml(profile.getProgramme()) %>
                                </p>

                                <p>
                                    <strong>♡ Email:</strong>
                                    <%= escapeHtml(profile.getEmail()) %>
                                </p>

                                <p>
                                    <strong>✿ Hobbies:</strong>
                                    <%= escapeHtml(profile.getHobbies()) %>
                                </p>

                                <p class="student-introduction">
                                    <strong>♡ Introduction:</strong>
                                    <%= escapeHtml(profile.getIntroduction()) %>
                                </p>

                            </div>


                            <!-- EDIT AND DELETE BUTTONS -->
                            <div class="student-card-actions">

                                <!-- EDIT PROFILE -->
                                <a href="EditProfileServlet?studentID=<%=
                                        URLEncoder.encode(
                                            profile.getStudentID(),
                                            "UTF-8") %>"
                                   class="edit-profile-button">
                                    ✎ Edit Profile
                                </a>


                                <!-- DELETE PROFILE -->
                                <form action="DeleteProfileServlet"
                                      method="post"
                                      class="delete-profile-form"
                                      onsubmit="return confirm('Are you sure you want to delete this student profile? This action cannot be undone.');">

                                    <input type="hidden"
                                           name="studentID"
                                           value="<%= escapeHtml(
                                               profile.getStudentID()) %>">

                                    <button type="submit"
                                            class="delete-profile-button">
                                        ♡ Delete
                                    </button>

                                </form>

                            </div>

                        </div>

                    <% } %>

                </div>

            <% } %>


            <!-- BOTTOM DECORATION -->
            <div class="floral-divider">
                ✿ ───── ♡ ───── ✿
            </div>


            <!-- BACK TO HOMEPAGE -->
            <div class="profiles-navigation">

                <a href="index.html" class="back-button">
                    ♡ back to home ♡
                </a>

            </div>

        </main>


        <!-- WEBSITE FOOTER -->
        <footer class="site-footer">

            <p>✿ made with love ✿</p>

            <p>CSC584 Individual Assignment 2</p>

        </footer>

    </div>

</body>
</html>