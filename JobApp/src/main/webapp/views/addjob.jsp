<%@ page language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Job Post</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body {
            background: linear-gradient(135deg, #667eea, #764ba2);
            min-height: 100vh;
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .form-card {
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(12px);
            padding: 40px;
            border-radius: 20px;
            width: 50%;
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            animation: fadeIn 1.5s ease;
        }

        .form-label {
            font-weight: bold;
        }

        .btn-submit {
            width: 100%;
            border-radius: 30px;
            padding: 12px;
            font-size: 18px;
            font-weight: bold;
            background: #ffb347;
            color: black;
            transition: 0.3s;
            box-shadow: 0 0 10px #ffb347;
        }

        .btn-submit:hover {
            transform: scale(1.05);
            box-shadow: 0 0 20px #ffa500;
        }

        .home-btn {
            position: absolute;
            top: 25px;
            left: 25px;
            background: white;
            color: black;
            padding: 10px 25px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            box-shadow: 0 0 10px white;
        }

        .home-btn:hover {
            background: black;
            color: white;
            box-shadow: 0 0 20px gold;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(25px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>
</head>

<body>

<a href="home" class="home-btn">Home</a>

<div class="form-card">

    <h2 class="text-center mb-4">Add New Job Post</h2>

    <form action="handleForm" method="post">

        <label class="form-label">Post ID</label>
        <input type="number" name="postId" class="form-control mb-3">

        <label class="form-label">Job Profile</label>
        <input type="text" name="postProfile" class="form-control mb-3">

        <label class="form-label">Description</label>
        <textarea name="postDesc" class="form-control mb-3"></textarea>

        <label class="form-label">Experience Required (in years)</label>
        <input type="number" name="reqExperience" class="form-control mb-3">

        <label class="form-label">Tech Stack (comma separated)</label>
        <input type="text" name="postTechStack" class="form-control mb-4">

        <button type="submit" class="btn-submit">Submit</button>

    </form>

</div>

</body>
</html>
