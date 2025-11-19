using System;

namespace Theatre
{
    public partial class UserProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Проверяем авторизацию
            if (Session["UserID"] == null || Session["UserRoleId"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            // Если пользователь админ (roleId = 1), перенаправляем на админскую страницу
            int roleId = Convert.ToInt32(Session["UserRoleId"]);
            if (roleId == 1)
            {
                Response.Redirect("AdminPage.aspx");
            }

            if (!IsPostBack)
            {
                // Заполняем все поля
                if (Session["UserName"] != null)
                {
                    lblUserName.Text = Session["UserName"].ToString();
                    lblWelcome.Text = "Добро пожаловать, " + Session["UserName"].ToString() + "!";
                }

                if (Session["UserID"] != null)
                {
                    lblUserID.Text = Session["UserID"].ToString();
                }

                if (Session["UserRole"] != null)
                {
                    lblRoleInfo.Text = Session["UserRole"].ToString();
                }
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