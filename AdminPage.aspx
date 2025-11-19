<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminPage.aspx.cs" Inherits="Theatre.AdminPage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Панель администратора</title>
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
        
        .admin-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            padding: 40px;
            max-width: 600px;
            width: 90%;
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        
        .admin-header {
            margin-bottom: 30px;
            width: 100%;
            text-align: center;
        }
        
        .admin-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #28a745, #20c997);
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
            background: #e8f5e8;
            color: #28a745;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
            text-align: center;
        }
        
        .stats-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin: 25px 0;
            text-align: center;
            width: 100%;
        }
        
        .stats-title {
            color: #555;
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 15px;
            text-align: center;
        }
        
        .quick-stats {
            display: flex;
            justify-content: space-around;
            margin-top: 15px;
            flex-wrap: wrap;
            width: 100%;
        }
        
        .stat-item {
            text-align: center;
            margin: 10px;
            flex: 1;
            min-width: 100px;
        }
        
        .stat-number {
            font-size: 24px;
            font-weight: bold;
            color: #28a745;
            display: block;
        }
        
        .stat-label {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
        }
        
        .admin-actions {
            margin: 30px 0;
            width: 100%;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        
        .admin-actions h3 {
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
            max-width: 400px;
            padding: 15px;
            margin: 12px 0;
            background: white;
            border: 2px solid #28a745;
            border-radius: 10px;
            color: #28a745;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            text-align: center;
        }
        
        .action-button:hover {
            background: #28a745;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40,167,69,0.3);
        }
        
        .action-icon {
            margin-right: 10px;
            font-size: 18px;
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
        <div class="admin-container">
            <!-- Заголовок админ-панели -->
            <div class="admin-header">
                <div class="admin-icon">⚙️</div>
                <div class="welcome-text">
                    Добро пожаловать, <asp:Label ID="lblAdminName" runat="server" Text=""></asp:Label>!
                </div>
                <div class="role-badge">
                    <asp:Label ID="lblRoleInfo" runat="server" Text="Администратор"></asp:Label>
                </div>
            </div>
            
            <!-- Быстрая статистика -->
            <div class="stats-section">
                <div class="stats-title">📊 Быстрая статистика системы</div>
                <div class="quick-stats">
                    <div class="stat-item">
                        <asp:Label ID="lblUsersCount" runat="server" Text="0" CssClass="stat-number"></asp:Label>
                        <div class="stat-label">Пользователей</div>
                    </div>
                    <div class="stat-item">
                        <asp:Label ID="lblPerformancesCount" runat="server" Text="0" CssClass="stat-number"></asp:Label>
                        <div class="stat-label">Мероприятий</div>
                    </div>
                    <div class="stat-item">
                        <asp:Label ID="lblTicketsCount" runat="server" Text="0" CssClass="stat-number"></asp:Label>
                        <div class="stat-label">Всего билетов</div>
                    </div>
                    <div class="stat-item">
                        <asp:Label ID="lblSoldTicketsCount" runat="server" Text="0" CssClass="stat-number"></asp:Label>
                        <div class="stat-label">Продано билетов</div>
                    </div>
                </div>
            </div>
            
            <div class="divider"></div>
            
            <!-- Управление системой -->
            <div class="admin-actions">
                <h3>Управление системой</h3>
                
                <a href="ManagePerformances.aspx" class="action-button">
                    <span class="action-icon">🎬</span>Управление мероприятиями
                </a>
                
                <a href="ManageUsers.aspx" class="action-button">
                    <span class="action-icon">👥</span>Управление пользователями
                </a>
                
                <a href="ManageTickets.aspx" class="action-button">
                    <span class="action-icon">🎫</span>Управление билетами
                </a>
                
                <a href="ManageHalls.aspx" class="action-button">
                    <span class="action-icon">🏛️</span>Управление залами
                </a>
                
                <a href="Reports.aspx" class="action-button">
                    <span class="action-icon">📈</span>Отчеты и статистика
                </a>
                
                <a href="SystemSettings.aspx" class="action-button">
                    <span class="action-icon">🔧</span>Настройки системы
                </a>
            </div>
            
            <!-- Кнопка выхода -->
            <asp:Button ID="btnLogout" runat="server" Text="🚪 Выйти из системы" CssClass="logout-button" OnClick="btnLogout_Click" />
        </div>
    </form>
</body>
</html>