<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserProfile.aspx.cs" Inherits="Theatre.UserProfile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Профиль пользователя</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            margin: 0;
            padding: 20px;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .profile-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            padding: 40px;
            max-width: 500px;
            width: 90%;
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        
        .profile-header {
            margin-bottom: 30px;
            width: 100%;
            text-align: center;
        }
        
        .profile-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 50%;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            color: white;
        }
        
        .welcome-text {
            color: #333;
            font-size: 24px;
            font-weight: 600;
            margin-bottom: 10px;
            text-align: center;
        }
        
        .role-badge {
            display: inline-block;
            background: #e8f4fd;
            color: #007bff;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            text-align: center;
        }
        
        .user-info {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin: 25px 0;
            width: 100%;
            text-align: center;
        }
        
        .info-item {
            margin: 15px 0;
            font-size: 16px;
            text-align: center;
        }
        
        .info-label {
            font-weight: 600;
            color: #555;
            display: block;
            margin-bottom: 5px;
        }
        
        .actions-section {
            margin: 30px 0;
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        
        .actions-section h3 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
            width: 100%;
        }
        
        .action-button {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            max-width: 350px;
            padding: 15px;
            margin: 12px 0;
            background: white;
            border: 2px solid #007bff;
            border-radius: 10px;
            color: #007bff;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            text-align: center;
        }
        
        .action-button:hover {
            background: #007bff;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,123,255,0.3);
        }
        
        .logout-button {
            background: #dc3545;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
            text-align: center;
        }
        
        .logout-button:hover {
            background: #c82333;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(220,53,69,0.3);
        }
        
        .divider {
            height: 1px;
            background: #e0e0e0;
            margin: 25px 0;
            width: 100%;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="profile-container">
            <!-- Заголовок профиля -->
            <div class="profile-header">
                <div class="profile-icon">👤</div>
                <div class="welcome-text">
                    <asp:Label ID="lblWelcome" runat="server" Text="Добро пожаловать!"></asp:Label>
                </div>
                <div class="role-badge">
                    <asp:Label ID="lblRoleInfo" runat="server" Text="Пользователь"></asp:Label>
                </div>
            </div>
            
            <!-- Информация о пользователе -->
            <div class="user-info">
                <div class="info-item">
                    <span class="info-label">Имя пользователя:</span>
                    <asp:Label ID="lblUserName" runat="server" Text=""></asp:Label>
                </div>
                <div class="info-item">
                    <span class="info-label">ID пользователя:</span>
                    <asp:Label ID="lblUserID" runat="server" Text=""></asp:Label>
                </div>
            </div>
            
            <div class="divider"></div>
            
            <!-- Доступные действия -->
            <div class="actions-section">
                <h3>Выберите действие для продолжения</h3>
                
                <a href="Search.aspx" class="action-button">
                    🔍 Поиск мероприятий
                </a>
                
                <a href="MyTickets.aspx" class="action-button">
                    🎫 Мои билеты
                </a>
                
                <a href="EditProfile.aspx" class="action-button">
                    ✏️ Редактировать профиль
                </a>
            </div>
            
            <!-- Кнопка выхода -->
            <asp:Button ID="btnLogout" runat="server" Text="🚪 Выйти из системы" CssClass="logout-button" OnClick="btnLogout_Click" />
        </div>
    </form>
</body>
</html>