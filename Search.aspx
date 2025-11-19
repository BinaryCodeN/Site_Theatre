<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Search.aspx.cs" Inherits="Theatre.Search" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Поиск театральных мероприятий</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460);
            color: #f5e9d4;
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
            padding: 30px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        }

        h1 {
            font-size: 2.8rem;
            color: #f9d19c;
            margin-bottom: 10px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.5);
        }

        .subtitle {
            font-size: 1.2rem;
            color: #d9c4b1;
        }

        .search-panel {
            background: rgba(255, 255, 255, 0.08);
            padding: 30px;
            border-radius: 20px;
            margin-bottom: 30px;
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .search-title {
            color: #f9d19c;
            font-size: 1.5rem;
            margin-bottom: 25px;
            text-align: center;
        }

        .search-controls {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 25px;
        }

        .search-control {
            display: flex;
            flex-direction: column;
        }

        .search-label {
            font-weight: 600;
            margin-bottom: 8px;
            color: #f9d19c;
            font-size: 1rem;
        }

        .search-input, .search-dropdown {
            padding: 12px 15px;
            border: 2px solid rgba(180, 138, 96, 0.3);
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.1);
            color: #eabb62;
            font-size: 1rem;
            transition: all 0.3s ease;
        }

        .search-input:focus, .search-dropdown:focus {
            border-color: #b48a60;
            background: rgba(255, 255, 255, 0.15);
            outline: none;
            box-shadow: 0 0 0 3px rgba(180, 138, 96, 0.2);
        }

        .search-input::placeholder {
            color: #a8a8a8;
        }

        .search-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 10px;
        }

        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-search {
            background: linear-gradient(135deg, #b48a60, #92714f);
            color: white;
            box-shadow: 0 4px 15px rgba(180, 138, 96, 0.3);
        }

        .btn-search:hover {
            background: linear-gradient(135deg, #d4af7a, #b48a60);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(180, 138, 96, 0.5);
        }

        .btn-clear {
            background: rgba(255, 255, 255, 0.1);
            color: #f5e9d4;
            border: 2px solid rgba(255, 255, 255, 0.2);
        }

        .btn-clear:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        .results-section {
            background: rgba(255, 255, 255, 0.08);
            padding: 30px;
            border-radius: 20px;
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
            min-height: 300px;
            display: flex;
            flex-direction: column;
        }

        .results-title {
            color: #f9d19c;
            font-size: 1.5rem;
            margin-bottom: 20px;
            text-align: center;
        }

        .grid-view {
            width: 100%;
            border-collapse: collapse;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .grid-view th {
            background: linear-gradient(135deg, #b48a60, #92714f);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            font-size: 1rem;
        }

        .grid-view td {
            padding: 12px 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .grid-view tr {
            background: rgba(255, 255, 255, 0.05);
            transition: background 0.3s ease;
        }

        .grid-view tr:nth-child(even) {
            background: rgba(255, 255, 255, 0.08);
        }

        .grid-view tr:hover {
            background: rgba(180, 138, 96, 0.15);
        }

        .no-results-message {
            text-align: center;
            padding: 60px 20px;
            color: #f9d19c;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .no-results-icon {
            font-size: 4rem;
            margin-bottom: 20px;
            opacity: 0.7;
        }

        .no-results-text {
            font-size: 1.4rem;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .no-results-hint {
            color: #d9c4b1;
            font-size: 1rem;
            opacity: 0.8;
        }

        .footer {
            text-align: center;
            margin-top: 40px;
            padding: 20px;
            color: #d9c4b1;
            font-size: 0.9rem;
            opacity: 0.8;
        }

        @media (max-width: 768px) {
            .search-controls {
                grid-template-columns: 1fr;
            }
            
            .search-buttons {
                flex-direction: column;
            }
            
            h1 {
                font-size: 2.2rem;
            }
            
            .grid-view {
                font-size: 0.9rem;
            }
            
            .grid-view th,
            .grid-view td {
                padding: 8px 10px;
            }
            
            .no-results-message {
                padding: 40px 20px;
            }
            
            .no-results-text {
                font-size: 1.2rem;
            }
        }

        .table-container {
            overflow-x: auto;
            margin: 20px 0;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                <h1>🎭 Поиск мероприятий</h1>
                <div class="subtitle">Найдите идеальное театральное представление для себя</div>
            </div>
            
            <div class="search-panel">
                <div class="search-title">🔍 Критерии поиска</div>
                
                <div class="search-controls">
                    <div class="search-control">
                        <label class="search-label" for="txtTitle">Название мероприятия</label>
                        <asp:TextBox ID="txtTitle" runat="server" 
                            CssClass="search-input" 
                            placeholder="Введите название представления..."></asp:TextBox>
                    </div>
                    
                    <div class="search-control">
                        <label class="search-label" for="ddlCategory">Категория мест</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" 
                            CssClass="search-dropdown">
                        </asp:DropDownList>
                    </div>
                    
                    <div class="search-control">
                        <label class="search-label" for="txtDate">Дата проведения</label>
                        <asp:TextBox ID="txtDate" runat="server" 
                            TextMode="Date" 
                            CssClass="search-input"></asp:TextBox>
                    </div>
                </div>
                
                <div class="search-buttons">
                    <asp:Button ID="btnSearch" runat="server" Text="Найти мероприятия" 
                        CssClass="btn btn-search" 
                        OnClick="btnSearch_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Очистить фильтры" 
                        CssClass="btn btn-clear" 
                        OnClick="btnClear_Click" />
                </div>
            </div>
            
            <div class="results-section">
                <div class="results-title">📋 Результаты поиска</div>
                
                <asp:Panel ID="pnlResults" runat="server">
                    <div class="table-container">
                        <asp:GridView ID="gvPerformances" runat="server" 
                            CssClass="grid-view"
                            AutoGenerateColumns="true"
                            CellPadding="4"
                            ForeColor="#333333"
                            GridLines="None">
                            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                            <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
                        </asp:GridView>
                    </div>
                </asp:Panel>
                
                <asp:Panel ID="pnlNoResults" runat="server" Visible="false" CssClass="no-results-message">
                    <div class="no-results-icon">🎭</div>
                    <div class="no-results-text">Мероприятия не найдены по выбранным критериям</div>
                    <div class="no-results-hint">Попробуйте изменить параметры поиска</div>
                </asp:Panel>
            </div>
            
            <div class="footer">
                &copy; 2025 Театральная система • Искусство в каждом моменте
            </div>
        </div>
    </form>
</body>
</html>