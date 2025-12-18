<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="shortcut icon" href="/image/logo2.png">
    <link rel="stylesheet" href="../css/app.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <script src="js/app.js"></script>
    <title>HardRock Cafe</title>

    <style>
        header {
            display: flex;
            justify-content: space-between;   
            align-items: center;             
            padding: 15px 30px;              
            background-color: #1a1a1a;         
            color: yellow;
            font-size: 28px;
            font-weight: bold;
            flex-wrap: nowrap;               
        }

        .user-info {
            font-size: 22px;
            color: #ddd;
        }

        .login-link {
            font-size: 20px;
            color: #ffcc00;
            text-decoration: none;
        }

        .login-link:hover {
            text-decoration: underline;
        }

        #info {
            position: fixed;
            top: 80px;
            left: 50%;
            transform: translateX(-50%);
            background: rgba(0, 150, 0, 0.9);
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            z-index: 1000;
            display: none;
        }
    </style>
</head>
<body>

    <header>
        <div>Welcome To HardRock Cafe</div>

        <div>
            <?php if ($_user): ?>
                <span class="user-info"><?= htmlspecialchars($_user->name) ?></span>
            <?php else: ?>
                <a href="login.php" class="login-link">Login</a>
            <?php endif; ?>
        </div>
    </header>

    <div id="info"><?= temp('info') ?></div>

 

</body>
</html>