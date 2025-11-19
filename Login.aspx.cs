using System;
using System.Data;
using System.Data.OleDb;

namespace Theatre
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Проверяем, если пользователь уже авторизован, перенаправляем на соответствующую страницу
            if (Session["UserID"] != null && Session["UserRoleId"] != null)
            {
                int roleId = Convert.ToInt32(Session["UserRoleId"]);
                if (roleId == 1) // admin
                {
                    Response.Redirect("AdminPage.aspx");
                }
                else // user
                {
                    Response.Redirect("UserProfile.aspx");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string login = txtLogin.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(login) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Введите логин и пароль.";
                return;
            }

            try
            {
                string dbPath = Server.MapPath("~/App_Data/theatre.accdb");
                string connStr = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + dbPath;

                using (OleDbConnection conn = new OleDbConnection(connStr))
                {
                    conn.Open();

                    string query = @"
                        SELECT u.id_users, u.first_name, u.last_name, u.id_roles, r.description AS role_description
                        FROM users u
                        INNER JOIN roles r ON u.id_roles = r.id_roles
                        WHERE u.email = ? AND u.user_password = ?";

                    OleDbCommand cmd = new OleDbCommand(query, conn);
                    cmd.Parameters.AddWithValue("?", login);
                    cmd.Parameters.AddWithValue("?", password);

                    OleDbDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        // Сохраняем данные в Session
                        Session["UserID"] = reader["id_users"];
                        Session["UserName"] = reader["first_name"].ToString();
                        Session["UserRole"] = reader["role_description"].ToString(); // для отображения
                        Session["UserRoleId"] = reader["id_roles"]; // для проверки прав

                        int roleId = Convert.ToInt32(reader["id_roles"]);

                        // Отладка
                        System.Diagnostics.Debug.WriteLine($"Пользователь: {Session["UserName"]}, ID роли: {roleId}");

                        // Переход в зависимости от ID роли
                        if (roleId == 1) // admin
                        {
                            Response.Redirect("AdminPage.aspx");
                        }
                        else // user (roleId == 2)
                        {
                            Response.Redirect("UserProfile.aspx");
                        }
                    }
                    else
                    {
                        lblMessage.Text = "Неверный логин или пароль.";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Ошибка: " + ex.Message;
                System.Diagnostics.Debug.WriteLine($"Ошибка авторизации: {ex.Message}");
            }
        }
    }
}