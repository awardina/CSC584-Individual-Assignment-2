<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.csc584.profile.ProfileBean" %>

<%!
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
    ProfileBean profile =
            (ProfileBean) request.getAttribute("profile");

    if (profile == null) {
        response.sendRedirect("ViewProfilesServlet");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Edit Profile | Home</title>

    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <div class="website-container">

        <!-- HEADER -->
        <header class="site-header">

            <div class="header-decoration">
                ✿ ♡ ✧ ♡ ✿
            </div>

            <h1>profile management</h1>

            <p class="subtitle">
                ~ update your profile ~
            </p>

            <nav class="navigation">
                <a href="index.html">♡ home</a>
                <a href="ViewProfilesServlet">✿ all profiles</a>
            </nav>

        </header>

        <!-- EDIT PROFILE FORM -->
        <main class="home-content">

            <div class="profile-box">

                <h2>♡ Edit Profile ♡</h2>

                <p class="form-description">
                    Make changes to your information below.
                </p>

                <form action="EditProfileServlet" method="post">

                    <!-- Student ID cannot be edited -->
                    <label for="studentID">
                        ✿ Student ID
                    </label>

                    <input type="text"
                           id="studentID"
                           name="studentID"
                           value="<%= escapeHtml(
                               profile.getStudentID()) %>"
                           readonly
                           required>

                    <label for="name">
                        ♡ My Name
                    </label>

                    <input type="text"
                           id="name"
                           name="name"
                           maxlength="100"
                           value="<%= escapeHtml(
                               profile.getName()) %>"
                           required>

                    <label for="programme">
                        ✧ Programme
                    </label>

                    <input type="text"
                           id="programme"
                           name="programme"
                           maxlength="100"
                           value="<%= escapeHtml(
                               profile.getProgramme()) %>"
                           required>

                    <label for="email">
                        ♡ Email Address
                    </label>

                    <input type="email"
                           id="email"
                           name="email"
                           maxlength="100"
                           value="<%= escapeHtml(
                               profile.getEmail()) %>"
                           required>

                    <label for="hobbies">
                        ✿ My Hobbies
                    </label>

                    <input type="text"
                           id="hobbies"
                           name="hobbies"
                           maxlength="255"
                           value="<%= escapeHtml(
                               profile.getHobbies()) %>"
                           required>

                    <label for="introduction">
                        ♡ A Little Introduction
                    </label>

                    <textarea id="introduction"
                              name="introduction"
                              maxlength="500"
                              required><%= escapeHtml(
                                  profile.getIntroduction()) %></textarea>

                    <button type="submit"
                            class="submit-button">
                        ♡ Save Changes ♡
                    </button>

                </form>

                <div class="profiles-navigation">
                    <a href="ViewProfilesServlet"
                       class="back-button">
                        ✿ Cancel ✿
                    </a>
                </div>

            </div>

        </main>

        <!-- FOOTER -->
        <footer class="site-footer">
            <p>✿ made with love ✿</p>
            <p>CSC584 Individual Assignment 2</p>
        </footer>

    </div>

</body>
</html>
