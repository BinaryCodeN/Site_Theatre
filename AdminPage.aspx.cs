using System;
using System.Data;
using System.Data.OleDb;

namespace Theatre
{
    public partial class AdminPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Проверяем авторизацию
            if (Session["UserID"] == null || Session["UserRoleId"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            // Проверяем по ID роли (1 = admin)
            int roleId = Convert.ToInt32(Session["UserRoleId"]);
            if (roleId != 1)
            {
                Response.Redirect("UserProfile.aspx");
            }

            if (!IsPostBack)
            {
                // Заполняем все поля
                if (Session["UserName"] != null)
                {
                    lblAdminName.Text = Session["UserName"].ToString();
                }

                if (Session["UserRole"] != null)
                {
                    lblRoleInfo.Text = Session["UserRole"].ToString();
                }

                // Загружаем статистику
                LoadStatistics();
            }
        }

        private void LoadStatistics()
        {
            try
            {
                string dbPath = Server.MapPath("~/App_Data/theatre.accdb");
                string connStr = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + dbPath;

                using (OleDbConnection conn = new OleDbConnection(connStr))
                {
                    conn.Open();

                    // 1. Количество пользователей
                    string usersQuery = "SELECT COUNT(*) FROM users WHERE id_roles = 2"; // только обычные пользователи
                    OleDbCommand usersCmd = new OleDbCommand(usersQuery, conn);
                    int usersCount = Convert.ToInt32(usersCmd.ExecuteScalar());
                    lblUsersCount.Text = usersCount.ToString();

                    // 2. Количество мероприятий
                    string performancesQuery = "SELECT COUNT(*) FROM performances";
                    OleDbCommand perfCmd = new OleDbCommand(performancesQuery, conn);
                    int perfCount = Convert.ToInt32(perfCmd.ExecuteScalar());
                    lblPerformancesCount.Text = perfCount.ToString();

                    // 3. Количество билетов
                    string ticketsQuery = "SELECT COUNT(*) FROM tickets";
                    OleDbCommand ticketsCmd = new OleDbCommand(ticketsQuery, conn);
                    int ticketsCount = Convert.ToInt32(ticketsCmd.ExecuteScalar());
                    lblTicketsCount.Text = ticketsCount.ToString();

                    // 4. Количество проданных билетов
                    string soldTicketsQuery = "SELECT COUNT(*) FROM tickets WHERE status_tickets = 'sold' OR status_tickets = 'sold'";
                    OleDbCommand soldTicketsCmd = new OleDbCommand(soldTicketsQuery, conn);
                    int soldTicketsCount = Convert.ToInt32(soldTicketsCmd.ExecuteScalar());
                    lblSoldTicketsCount.Text = soldTicketsCount.ToString();
                }
            }
            catch (Exception ex)
            {
                // Если возникла ошибка, показываем нули и логируем
                System.Diagnostics.Debug.WriteLine("Ошибка загрузки статистики: " + ex.Message);
                lblUsersCount.Text = "0";
                lblPerformancesCount.Text = "0";
                lblTicketsCount.Text = "0";
                lblSoldTicketsCount.Text = "0";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}