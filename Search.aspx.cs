using System;
using System.Data;
using System.Web.UI.WebControls;
using Theatre.Models;

namespace Theatre
{
    public partial class Search : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategoriesFromDB();
                LoadPerformancesFromDB();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadPerformancesFromDB();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtTitle.Text = "";
            ddlCategory.SelectedIndex = 0;
            txtDate.Text = "";
            LoadPerformancesFromDB();
        }

        private void LoadCategoriesFromDB()
        {
            try
            {
                DatabaseHelper db = new DatabaseHelper();
                string query = "SELECT id_seats_categories, name FROM seats_categories";
                DataTable categories = db.ExecuteQuery(query);

                ddlCategory.Items.Clear();
                ddlCategory.Items.Add(new ListItem("Все категории", ""));

                foreach (DataRow row in categories.Rows)
                {
                    ddlCategory.Items.Add(new ListItem(
                        row["name"].ToString(),
                        row["id_seats_categories"].ToString()
                    ));
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Ошибка загрузки категорий: " + ex.Message);
                ddlCategory.Items.Clear();
                ddlCategory.Items.Add(new ListItem("Все категории", ""));
            }
        }

        private void LoadPerformancesFromDB()
        {
            try
            {
                DatabaseHelper db = new DatabaseHelper();

                string query = @"
                    SELECT DISTINCT
                        p.id_performances,
                        p.title,
                        p.description,
                        p.duration_minutes,
                        p.age_limit,
                        p.id_halls,
                        p.date_time
                    FROM performances p
                    WHERE 1=1";

                // Фильтрация по названию
                if (!string.IsNullOrEmpty(txtTitle.Text))
                {
                    query += $" AND p.title LIKE '%{txtTitle.Text}%'";
                }

                // Фильтрация по категории мест (если выбрана не "Все категории")
                if (!string.IsNullOrEmpty(ddlCategory.SelectedValue))
                {
                    query += $@"
                        AND EXISTS (
                            SELECT 1 
                            FROM tickets t 
                            INNER JOIN seats s ON t.id_seats = s.id_seats 
                            WHERE t.id_performances = p.id_performances 
                            AND s.id_seats_categories = {ddlCategory.SelectedValue}
                            AND t.status_tickets = 'reserved'
                        )";
                }

                // Фильтрация по дате (если указана) - только по дате, без времени
                if (!string.IsNullOrEmpty(txtDate.Text))
                {
                    // Преобразуем дату из формата HTML (yyyy-MM-dd) в DateTime
                    DateTime searchDate;
                    if (DateTime.TryParse(txtDate.Text, out searchDate))
                    {
                        // Форматируем дату для SQL запроса
                        string sqlFormattedDate = searchDate.ToString("yyyy-MM-dd");
                        query += $" AND CAST(p.date_time AS DATE) = '{sqlFormattedDate}'";

                        // Для отладки
                        System.Diagnostics.Debug.WriteLine($"Поиск по дате: {sqlFormattedDate}");
                    }
                    else
                    {
                        System.Diagnostics.Debug.WriteLine($"Неверный формат даты: {txtDate.Text}");
                    }
                }

                query += " ORDER BY p.date_time, p.title";

                // Для отладки
                System.Diagnostics.Debug.WriteLine($"SQL запрос: {query}");

                DataTable performances = db.ExecuteQuery(query);

                // Для отладки
                System.Diagnostics.Debug.WriteLine($"Найдено записей: {performances.Rows.Count}");

                if (performances.Rows.Count > 0)
                {
                    // Меняем названия колонок на русские
                    performances.Columns["id_performances"].ColumnName = "ID";
                    performances.Columns["title"].ColumnName = "Название";
                    performances.Columns["description"].ColumnName = "Описание";
                    performances.Columns["duration_minutes"].ColumnName = "Длительность (мин)";
                    performances.Columns["age_limit"].ColumnName = "Возрастное ограничение";
                    performances.Columns["id_halls"].ColumnName = "ID зала";
                    performances.Columns["date_time"].ColumnName = "Дата проведения";

                    // Форматируем дату для лучшего отображения (только дата)
                    foreach (DataRow row in performances.Rows)
                    {
                        if (row["Дата проведения"] != DBNull.Value)
                        {
                            DateTime dateTime = Convert.ToDateTime(row["Дата проведения"]);
                            row["Дата проведения"] = dateTime.ToString("dd.MM.yyyy");
                        }
                    }

                    gvPerformances.DataSource = performances;
                    gvPerformances.DataBind();

                    // Показываем таблицу, скрываем сообщение "не найдено"
                    pnlResults.Visible = true;
                    pnlNoResults.Visible = false;
                }
                else
                {
                    gvPerformances.DataSource = null;
                    gvPerformances.DataBind();

                    // Показываем сообщение "не найдено", скрываем таблицу
                    pnlResults.Visible = false;
                    pnlNoResults.Visible = true;
                }
            }
            catch (Exception ex)
            {
                // В случае ошибки показываем сообщение об ошибке
                gvPerformances.DataSource = null;
                gvPerformances.DataBind();
                pnlResults.Visible = false;
                pnlNoResults.Visible = true;

                // Можно добавить отладочную информацию
                System.Diagnostics.Debug.WriteLine("Ошибка загрузки мероприятий: " + ex.Message);
                System.Diagnostics.Debug.WriteLine("Stack trace: " + ex.StackTrace);
            }
        }
    }
}

