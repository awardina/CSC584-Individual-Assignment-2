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
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");

    if (profile == null) {
        response.sendRedirect("index.html");
        return;
    }
    
    String name = escapeHtml(profile.getName());
    String studentId = escapeHtml(profile.getStudentID());
    String programme = escapeHtml(profile.getProgramme());
    String email = escapeHtml(profile.getEmail());
    String hobbies = escapeHtml(profile.getHobbies());
    String introduction = escapeHtml(profile.getIntroduction());
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>My Profile | Home</title>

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

            <nav class="navigation">
                <a href="index.html">♡ home</a>
                <a href="#my-profile">✿ my profile</a>
            </nav>

        </header>


        <!-- CENTERED PROFILE PAGE -->
        <main class="result-container" id="my-profile">

            <!-- VINTAGE DIARY CARD -->
            <div class="diary-card">

                <div class="lace-decoration">
                    ♡ ✿ ♡ ✿ ♡ ✿ ♡
                </div>

                <div class="diary-decoration">
                    ୨୧
                </div>

                <h2>My Profile</h2>

                <div class="floral-divider">
                    ✿ ───── ♡ ───── ✿
                </div>


                <!-- SUBMITTED PROFILE INFORMATION -->
                <div class="profile-information">

                    <div class="profile-detail">
                        <span class="detail-label">♡ My Name</span>
                        <p><%= name %></p>
                    </div>

                    <div class="profile-detail">
                        <span class="detail-label">✿ Student ID</span>
                        <p><%= studentId %></p>
                    </div>

                    <div class="profile-detail">
                        <span class="detail-label">✧ Programme</span>
                        <p><%= programme %></p>
                    </div>

                    <div class="profile-detail">
                        <span class="detail-label">♡ Email Address</span>
                        <p><%= email %></p>
                    </div>

                    <div class="profile-detail">
                        <span class="detail-label">✿ My Hobbies</span>
                        <p><%= hobbies %></p>
                    </div>

                    <div class="profile-detail">
                        <span class="detail-label">
                            ♡ A Little Introduction
                        </span>
                        <p><%= introduction %></p>
                    </div>

                </div>


                <!-- BOTTOM DECORATION -->
                <div class="floral-divider">
                    ✿ ───── ♡ ───── ✿
                </div>

                <a href="index.html" class="back-button">
                    ♡ back to home ♡
                </a>

                <div class="lace-decoration bottom-lace">
                    ♡ ✿ ♡ ✿ ♡ ✿ ♡
                </div>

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