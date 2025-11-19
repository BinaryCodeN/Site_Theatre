using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Theatre
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnTestDB_Click(object sender, EventArgs e)
        {
            try
            {
                Theatre.Models.DatabaseHelper db = new Theatre.Models.DatabaseHelper();
                if (db.TestConnection())
                {
                    lblDBTest.Text = "✓ Подключение к БД успешно!";
                    lblDBTest.ForeColor = System.Drawing.Color.Green;
                }
                else
                {
                    lblDBTest.Text = "✗ Ошибка подключения к БД";
                    lblDBTest.ForeColor = System.Drawing.Color.Red;
                }
            }
            catch (Exception ex)
            {
                lblDBTest.Text = "Ошибка: " + ex.Message;
                lblDBTest.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}