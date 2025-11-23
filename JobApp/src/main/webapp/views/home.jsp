<!DOCTYPE html>
<html>
<head>
    <title>Job Portal - Home</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" 
          rel="stylesheet">

    <style>

        /* --- Gradient background (same theme as viewalljobs.jsp) --- */
        body {
            background: linear-gradient(135deg, #2e3192, #1bffff);
            min-height: 100vh;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* --- Main glass card --- */
        .main-card {
            background: rgba(255, 255, 255, 0.12);
            padding: 40px;
            border-radius: 20px;
            width: 60%;
            text-align: center;
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.25);
            border: 1px solid rgba(255,255,255,0.3);
            animation: fadeIn 1.2s ease-in-out;
        }

        /* --- Title styling --- */
        .main-title {
            color: #ffffff;
            font-size: 42px;
            font-weight: bold;
            text-shadow: 0 0 12px rgba(255,255,255,0.6);
        }

        /* --- Buttons (matched with viewalljobs theme) --- */
        .btn-custom {
            width: 220px;
            padding: 14px;
            border-radius: 30px;
            font-size: 20px;
            margin: 12px;
            font-weight: bold;
            border: none;
            transition: all 0.3s ease;
        }

        .btn-add {
            background: linear-gradient(135deg, #ff758c, #ff7eb3);
            color: white;
            box-shadow: 0 0 12px #ff7eb3;
        }
        .btn-add:hover {
            transform: scale(1.1);
            box-shadow: 0 0 22px #ff7eb3;
        }

        .btn-view {
            background: linear-gradient(135deg, #43e97b, #38f9d7);
            color: black;
            box-shadow: 0 0 12px #38f9d7;
        }
        .btn-view:hover {
            transform: scale(1.1);
            box-shadow: 0 0 22px #38f9d7;
        }

        .btn-contact {
            background: linear-gradient(135deg, #fbc2eb, #a6c1ee);
            color: black;
            box-shadow: 0 0 12px #fbc2eb;
        }
        .btn-contact:hover {
            transform: scale(1.1);
            box-shadow: 0 0 22px #a6c1ee;
        }

        /* --- Animation --- */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

    </style>

</head>

<body>

<div class="main-card">

    <h1 class="main-title">Job Portal</h1>

    <p class="text-light mb-4 fs-5">Your gateway to discover and post exciting job opportunities.</p>

    <div class="d-flex justify-content-center flex-wrap">

        <a href="addjob" class="btn btn-custom btn-add">+ Add Job</a>

        <a href="viewalljobs" class="btn btn-custom btn-view">View Jobs</a>

        <a href="https://github.com/Hemanth6303" 
           target="_blank" class="btn btn-custom btn-contact">Contact</a>

    </div>

</div>

</body>
</html>
