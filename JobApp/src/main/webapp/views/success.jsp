<%@ page language="java" %>
<%@ page import="com.telusuko.JobApp.model.JobPost" %>

<%
    JobPost myJobPost = (JobPost) request.getAttribute("jobPost");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Success</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body {
            background: #000;
            color: gold;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .success-card {
            background: #111;
            padding: 35px;
            width: 50%;
            border-radius: 20px;
            border: 2px solid gold;
            animation: fadeIn 1.5s ease;
        }

        .success-title {
            font-size: 30px;
            text-align: center;
            margin-bottom: 25px;
        }

        ul li {
            color: white;
            font-size: 17px;
        }

        .home-btn {
            margin-top: 20px;
            width: 100%;
            background: gold;
            color: black;
            padding: 12px;
            font-size: 18px;
            border-radius: 30px;
            text-align: center;
            text-decoration: none;
            font-weight: bold;
            display: block;
            transition: 0.3s;
        }

        .home-btn:hover {
            background: white;
            color: black;
            box-shadow: 0 0 20px gold;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.85); }
            to { opacity: 1; transform: scale(1); }
        }

    </style>

</head>

<body>

<div class="success-card">

    <h2 class="success-title">Job Posted Successfully! 🎉</h2>

    <h3><%= myJobPost.getPostProfile() %></h3>

    <p><strong>Description:</strong> <%= myJobPost.getPostDesc() %></p>

    <p><strong>Experience:</strong> <%= myJobPost.getReqExperience() %> years</p>

    <strong>Tech Stack:</strong>
    <ul>
        <% for(String tech : myJobPost.getPostTechStack()) { %>
        <li><%= tech %></li>
        <% } %>
    </ul>

    <a href="home" class="home-btn">Go Home</a>

</div>

</body>
</html>
