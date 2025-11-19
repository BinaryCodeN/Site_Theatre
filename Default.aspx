<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Theatre.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Театр – Главная страница</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: "Georgia", serif;
            background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460);
            color: #f5e9d4;
            line-height: 1.6;
            min-height: 100vh;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 20px;
        }

        .header {
            text-align: center;
            margin-bottom: 50px;
            padding: 30px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        }

        h1 {
            font-size: 3.5rem;
            color: #f9d19c;
            margin-bottom: 15px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.5);
        }

        .subtitle {
            font-size: 1.4rem;
            color: #d9c4b1;
            margin-bottom: 20px;
        }

        .theatre-icon {
            font-size: 4rem;
            margin-bottom: 20px;
            display: block;
        }

        .content-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
            margin-bottom: 40px;
        }

        @media (max-width: 768px) {
            .content-grid {
                grid-template-columns: 1fr;
            }
        }

        .info-section {
            background: rgba(255, 255, 255, 0.05);
            padding: 30px;
            border-radius: 15px;
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        }

        .info-section h2 {
            color: #f9d19c;
            margin-bottom: 20px;
            font-size: 1.8rem;
            border-bottom: 2px solid #b48a60;
            padding-bottom: 10px;
        }

        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin: 30px 0;
        }

        .feature-card {
            background: rgba(180, 138, 96, 0.1);
            padding: 20px;
            border-radius: 12px;
            border-left: 4px solid #b48a60;
            transition: transform 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-5px);
            background: rgba(180, 138, 96, 0.2);
        }

        .feature-card h3 {
            color: #f9d19c;
            margin-bottom: 10px;
            font-size: 1.2rem;
        }

        .menu {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin: 30px 0;
        }

        .menu a {
            display: flex;
            align-items: center;
            padding: 15px 20px;
            background: linear-gradient(135deg, #b48a60, #92714f);
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-size: 1.1rem;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(180, 138, 96, 0.3);
        }

        .menu a:hover {
            background: linear-gradient(135deg, #d4af7a, #b48a60);
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(180, 138, 96, 0.5);
        }

        .menu-icon {
            font-size: 1.5rem;
            margin-right: 15px;
        }

        .dbtest {
            background: rgba(255, 255, 255, 0.05);
            padding: 25px;
            border-radius: 15px;
            text-align: center;
            margin-top: 30px;
            backdrop-filter: blur(10px);
        }

        .dbtest button {
            padding: 12px 25px;
            background: linear-gradient(135deg, #92714f, #b48a60);
            color: white;
            font-size: 1rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(180, 138, 96, 0.3);
        }

        .dbtest button:hover {
            background: linear-gradient(135deg, #b48a60, #d4af7a);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(180, 138, 96, 0.5);
        }

        .dbtest label {
            display: block;
            margin-top: 15px;
            font-size: 1.1rem;
            min-height: 25px;
        }

        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            margin: 25px 0;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.08);
            padding: 20px;
            border-radius: 10px;
            text-align: center;
        }

        .stat-number {
            font-size: 2rem;
            color: #f9d19c;
            font-weight: bold;
        }

        .stat-label {
            font-size: 0.9rem;
            color: #d9c4b1;
            margin-top: 5px;
        }

        .footer {
            text-align: center;
            margin-top: 50px;
            padding: 20px;
            color: #d9c4b1;
            font-size: 0.9rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <span class="theatre-icon">🎭</span>
                <h1>Театральная система</h1>
                <div class="subtitle">Управление мероприятиями, билетами и залами</div>
                
                <div class="stats">
                    <div class="stat-card">
                        <div class="stat-number">50+</div>
                        <div class="stat-label">Мероприятий</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">5</div>
                        <div class="stat-label">Концертных залов</div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-number">1000+</div>
                        <div class="stat-label">Довольных зрителей</div>
                    </div>
                </div>
            </div>

            <div class="content-grid">
                <div class="info-section">
                    <h2>О системе</h2>
                    <p>Добро пожаловать в современную театральную систему управления мероприятиями. Наша платформа предоставляет комплексное решение для организации театральных постановок, концертов и других культурных мероприятий.</p>
                    
                    <div class="features">
                        <div class="feature-card">
                            <h3>🎭 Управление мероприятиями</h3>
                            <p>Создавайте и редактируйте мероприятия, устанавливайте даты, время и цены на билеты.</p>
                        </div>
                        <div class="feature-card">
                            <h3>🎫 Продажа билетов</h3>
                            <p>Удобная система бронирования и продажи билетов с выбором мест в зале.</p>
                        </div>
                        <div class="feature-card">
                            <h3>👥 Управление пользователями</h3>
                            <p>Регистрация пользователей, система ролей и управление доступом.</p>
                        </div>
                        <div class="feature-card">
                            <h3>📊 Аналитика и отчеты</h3>
                            <p>Детальная статистика по продажам, посещаемости и популярности мероприятий.</p>
                        </div>
                    </div>

                    <h2>Как начать работу</h2>
                    <p>Для доступа к полному функционалу системы необходимо войти в свой аккаунт. Система автоматически определит вашу роль (пользователь или администратор) и предоставит соответствующие возможности.</p>
                    
                    <div class="menu">
                        <a href="Login.aspx">
                            <span class="menu-icon">🔐</span>
                            <span>Вход в систему</span>
                        </a>
                        <a href="Search.aspx">
                            <span class="menu-icon">🔍</span>
                            <span>Поиск мероприятий (гостевой доступ)</span>
                        </a>
                    </div>
                </div>

                <div class="info-section">
                    <h2>Быстрый доступ</h2>
                    <div class="menu">
                        <a href="#">
                            <span class="menu-icon">📅</span>
                            <span>Афиша мероприятий</span>
                        </a>
                        <a href="#">
                            <span class="menu-icon">🏛️</span>
                            <span>Наши залы</span>
                        </a>
                        <a href="#">
                            <span class="menu-icon">👨‍🎤</span>
                            <span>Артисты и коллективы</span>
                        </a>
                        <a href="#">
                            <span class="menu-icon">📞</span>
                            <span>Контакты</span>
                        </a>
                    </div>

                    <h2>Техническая информация</h2>
                    <p>Система работает на платформе ASP.NET с использованием современной архитектуры и безопасного подключения к базе данных.</p>
                    
                    <div class="dbtest">
                        <asp:Button ID="btnTestDB" runat="server" Text="Проверить подключение к БД" OnClick="btnTestDB_Click" />
                        <asp:Label ID="lblDBTest" runat="server" ForeColor="LightCoral"></asp:Label>
                    </div>
                </div>
            </div>

            <div class="footer">
                &copy; 2025 Театральная система. Все права защищены.<br />
                Разработано для удобства управления культурными мероприятиями.
            </div>
        </div>
    </form>
</body>
</html>