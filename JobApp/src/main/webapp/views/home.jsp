<!DOCTYPE html>
<html>
<head>
    <title>Job Portal - Home</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            height: 100vh;
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .main-card {
            background: rgba(255,255,255,0.1);
            padding: 40px;
            border-radius: 25px;
            backdrop-filter: blur(10px);
            text-align: center;
            width: 60%;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            animation: fadeIn 1.5s ease-in-out;
        }

        .main-title {
            font-size: 40px;
            font-weight: bold;
            margin-bottom: 20px;
            letter-spacing: 1px;
        }

        .btn-custom {
            border: none;
            padding: 15px 50px;
            border-radius: 30px;
            font-size: 20px;
            margin: 15px;
            font-weight: bold;
            transition: 0.3s ease;
            width: 220px;
        }

        .btn-add {
            background: #ff9a9e;
            color: white;
            box-shadow: 0 0 10px #ff9a9e;
        }
        .btn-add:hover {
            transform: scale(1.08);
            box-shadow: 0 0 20px #ff758c;
        }

        .btn-view {
            background: #a18cd1;
            color: white;
            box-shadow: 0 0 10px #a18cd1;
        }
        .btn-view:hover {
            transform: scale(1.08);
            box-shadow: 0 0 20px #7f6cff;
        }

        .btn-contact {
            background: #fbc2eb;
            color: black;
            box-shadow: 0 0 10px #fbc2eb;
        }
        .btn-contact:hover {
            transform: scale(1.08);
            box-shadow: 0 0 20px #ffb6c1;
        }

        /* Fade animation */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>

</head>
<body>

<div class="main-card">

    <h1 class="main-title">Job Portal</h1>

    <p class="mb-4">Your gateway to discover and post exciting job opportunities.</p>

    <div class="d-flex justify-content-center flex-wrap">

        <a href="addjob" class="btn btn-custom btn-add">+Add Job</a>

        <a href="viewalljobs" class="btn btn-custom btn-view">View Jobs</a>

        <a href="https://github.com/Hemanth6303" target="_blank" class="btn btn-custom btn-contact">Contact</a>

    </div>

</div>

</body>
</html>
