<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Theatre.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Вход в театральную систему</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #1a2a6c, #b21f1f, #fdbb2d);
            background-size: 400% 400%;
            animation: gradient 15s ease infinite;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        @keyframes gradient {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        
        .login-container {
            width: 100%;
            max-width: 450px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        
        .theatre-header {
            text-align: center;
            margin-bottom: 30px;
            color: white;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
        }
        
        .theatre-header h1 {
            font-size: 2.5rem;
            margin-bottom: 10px;
            font-weight: 700;
        }
        
        .theatre-header p {
            font-size: 1.2rem;
            opacity: 0.9;
        }
        
        .login-form {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px 30px;
            width: 100%;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease;
        }
        
        .login-form:hover {
            transform: translateY(-5px);
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 1rem;
        }
        
        .input-with-icon {
            position: relative;
        }
        
        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #777;
            font-size: 18px;
        }
        
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 15px 15px 15px 45px;
            border: 2px solid #e1e5ee;
            border-radius: 12px;
            font-size: 16px;
            transition: all 0.3s ease;
            background-color: #f8f9fa;
        }
        
        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #6c63ff;
            background-color: white;
            box-shadow: 0 0 0 3px rgba(108, 99, 255, 0.1);
            outline: none;
        }
        
        .btn {
            padding: 15px;
            background: linear-gradient(135deg, #6c63ff, #4a44c6);
            color: white;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            width: 100%;
            font-size: 18px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(108, 99, 255, 0.4);
        }
        
        .btn:hover {
            background: linear-gradient(135deg, #5a52d5, #3d38a8);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(108, 99, 255, 0.6);
        }
        
        .btn:active {
            transform: translateY(0);
        }
        
        .info-text {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #666;
            line-height: 1.5;
            padding: 15px;
            background-color: #f0f2f5;
            border-radius: 10px;
        }
        
        .message-container {
            margin-top: 20px;
            text-align: center;
            min-height: 30px;
        }
        
        .theatre-icon {
            font-size: 4rem;
            margin-bottom: 20px;
            display: block;
            text-align: center;
        }
        
        .footer {
            margin-top: 30px;
            text-align: center;
            color: white;
            font-size: 14px;
            opacity: 0.8;
        }
        
        @media (max-width: 480px) {
            .login-form {
                padding: 30px 20px;
            }
            
            .theatre-header h1 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="theatre-header">
                <div class="theatre-icon">🎭</div>
                <h1>Театральная система</h1>
                <p>Вход в личный кабинет</p>
            </div>
            
            <div class="login-form">
                <div class="form-group">
                    <label for="txtLogin">Логин (Email)</label>
                    <div class="input-with-icon">
                        <span class="input-icon">📧</span>
                        <asp:TextBox ID="txtLogin" runat="server" placeholder="Введите ваш email"></asp:TextBox>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="txtPassword">Пароль</label>
                    <div class="input-with-icon">
                        <span class="input-icon">🔒</span>
                        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Введите пароль"></asp:TextBox>
                    </div>
                </div>
                
                <div class="form-group">
                    <asp:Button ID="btnLogin" runat="server" Text="Войти в систему" CssClass="btn" OnClick="btnLogin_Click" />
                </div>
                
                <div class="info-text">
                    <strong>Система автоматически определит вашу роль</strong><br/>
                    (пользователь / администратор)
                </div>
                
                <div class="message-container">
                    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
                </div>
            </div>
            
            <div class="footer">
                &copy; Театральная система 2025
            </div>
        </div>
    </form>
</body>
</html>