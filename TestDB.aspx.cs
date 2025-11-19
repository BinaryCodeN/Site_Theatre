using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Theatre.Models;

namespace Theatre
{
    public partial class TestDB : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.Write("<h1>Диагностика Базы Данных</h1>");

            try
            {
                DatabaseHelper db = new DatabaseHelper();

                // Проверка подключения
                Response.Write("<h2>1. Проверка подключения:</h2>");
                bool connected = db.TestConnection();
                Response.Write(connected ? "✅ ПОДКЛЮЧЕНИЕ УСПЕШНО" : "❌ ПОДКЛЮЧЕНИЕ НЕ УДАЛОСЬ");

                if (connected)
                {
                    // Проверка таблицы performances
                    Response.Write("<h2>2. Таблица performances:</h2>");
                    DataTable perf = db.ExecuteQuery("SELECT TOP 3 * FROM performances");
                    Response.Write($"Найдено записей: {perf.Rows.Count}<br>");

                    if (perf.Rows.Count > 0)
                    {
                        Response.Write("<table border='1'><tr>");
                        foreach (DataColumn col in perf.Columns)
                        {
                            Response.Write($"<th>{col.ColumnName}</th>");
                        }
                        Response.Write("</tr>");

                        foreach (DataRow row in perf.Rows)
                        {
                            Response.Write("<tr>");
                            foreach (var cell in row.ItemArray)
                            {
                                Response.Write($"<td>{cell}</td>");
                            }
                            Response.Write("</tr>");
                        }
                        Response.Write("</table>");
                    }

                    // В методе Page_Load замени эту часть:
                    // Проверка таблицы seats_categories
                    Response.Write("<h2>3. Таблица seats_categories:</h2>");
                    DataTable cats = db.ExecuteQuery("SELECT * FROM seats_categories");
                    Response.Write($"Найдено категорий: {cats.Rows.Count}<br>");

                    foreach (DataRow row in cats.Rows)
                    {
                        Response.Write($"ID: {row["id_seats_categories"]}, Name: {row["name"]}<br>");
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write($"<h2 style='color:red'>ОШИБКА: {ex.Message}</h2>");
                Response.Write($"<pre>{ex.StackTrace}</pre>");
            }
        }
    }
}