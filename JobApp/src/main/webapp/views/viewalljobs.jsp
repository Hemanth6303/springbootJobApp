<%@ page language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.telusuko.JobApp.model.JobPost" %>

<!DOCTYPE html>
<html>
<head>
    <title>All Jobs</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body {
            background: linear-gradient(120deg, #f6d365, #fda085);
            min-height: 100vh;
            padding: 20px;
            font-family: 'Segoe UI', sans-serif;
        }

        .job-card {
            background: white;
            padding: 25px;
            border-radius: 20px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            transition: 0.3s ease;
        }

        .job-card:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 25px rgba(0,0,0,0.3);
        }

        .home-btn {
            position: fixed;
            top: 25px;
            right: 25px;
            background: #fffbfb;
            padding: 10px 30px;
            border-radius: 30px;
            text-decoration: none;
            font-weight: bold;
            color: black;
            box-shadow: 0 0 15px white;
            transition: 0.3s;
        }

        .home-btn:hover {
            background: black;
            color: white;
            box-shadow: 0 0 20px yellow;
        }

        /* Delete button */
        .delete-btn {
            margin-top: 10px;
            width: 100%;
            background: linear-gradient(135deg, #ff4b2b, #ff416c);
            color: white;
            padding: 10px;
            border: none;
            border-radius: 10px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
        }

        .delete-btn:hover {
            background: linear-gradient(135deg, #d62424, #ff0037);
            box-shadow: 0 0 15px #ff0037;
            transform: scale(1.07);
        }

    </style>

</head>

<body>

<a href="home" class="home-btn">Home</a>

<%
    List<JobPost> allJobs = (List<JobPost>) request.getAttribute("jobPosts");
%>

<div class="container mt-5">
    <h2 class="text-center mb-4">All Job Listings</h2>

    <div class="row">

        <% for(JobPost job : allJobs) { %>
        <div class="col-md-4 mb-4">
            <div class="job-card">

                <h4><%= job.getPostProfile() %></h4>
                <p><%= job.getPostDesc() %></p>
                <p><strong>Experience:</strong> <%= job.getReqExperience() %> yrs</p>

                <strong>Tech Stack:</strong>
                <ul>
                    <% for(String t : job.getPostTechStack()) { %>
                    <li><%= t %></li>
                    <% } %>
                </ul>

                <!-- Delete button -->
                <form action="deletejob" method="get">
                    <input type="hidden" name="postId" value="<%= job.getPostId() %>">
                    <button type="submit" class="delete-btn">Delete</button>
                </form>

            </div>
        </div>
        <% } %>

    </div>

</div>

</body>
</html>
