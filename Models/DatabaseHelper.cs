using System;
using System.Data;
using System.Data.OleDb;
using System.Text;

namespace Theatre.Models
{
    public class DatabaseHelper
    {
        private string connectionString;

        public DatabaseHelper()
        {
            string dbPath = @"C:\Users\nensi\Documents\SUAI\Course4\Сем7\Проектирование ИС\ЛР5\Theatre\App_Data\theatre.accdb";
            connectionString = $"Provider=Microsoft.ACE.OLEDB.12.0;Data Source={dbPath};";
        }

        public DataTable ExecuteQuery(string query)
        {
            DataTable dataTable = new DataTable();

            using (OleDbConnection connection = new OleDbConnection(connectionString))
            {
                try
                {
                    connection.Open();
                    OleDbCommand command = new OleDbCommand(query, connection);
                    OleDbDataAdapter adapter = new OleDbDataAdapter(command);

                    // Используем правильную кодировку
                    adapter.Fill(dataTable);
                }
                catch (Exception ex)
                {
                    throw new Exception("Ошибка выполнения запроса: " + ex.Message + " | Запрос: " + query);
                }
            }

            return dataTable;
        }

        // Остальные методы остаются как были
        public bool TestConnection()
        {
            try
            {
                using (OleDbConnection connection = new OleDbConnection(connectionString))
                {
                    connection.Open();
                    return true;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Ошибка подключения: " + ex.Message);
                return false;
            }
        }
    }
}