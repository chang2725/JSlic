using System;
using System.Collections.Generic;
using System.Linq;
using System.Net.Mail;
using System.Net;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Xml.Linq;
using Dapper;
// using MySql.Data.MySqlClient;
using MySqlConnector;

namespace JSlic
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }  
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // 1. Build your connection string
            string connStr = new MySqlConnectionStringBuilder
            {
                Server = "localhost",
                Port = 3306,
                Database = "lifecode_academy",
                UserID = "lifecode_academy",
                Password = "Health@1209",
                SslMode = MySqlSslMode.None
            }.ConnectionString;

            try
            {
                using (var conn = new MySqlConnection(connStr))
                {
                    conn.Open();

                    // 2. Ensure table has phone & time_slot columns
                    string checkTableQuery = @"
                SELECT COUNT(*) 
                  FROM information_schema.tables 
                 WHERE table_schema = 'lifecode_academy' 
                   AND table_name = 'contact_messages';";
                    int tableExists = conn.ExecuteScalar<int>(checkTableQuery);

                    if (tableExists == 0)
                    {
                        string createTableQuery = @"
                    CREATE TABLE contact_messages ( 
                        name       VARCHAR(255),
                        email      VARCHAR(255),
                        phone      VARCHAR(20),
                        subject    VARCHAR(255),
                        time_slot  VARCHAR(50),
                        body       TEXT,
                        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
                    );";
                        conn.Execute(createTableQuery);
                    }

                    // 3. Read values from your controls
                    string name = txtName.Text.Trim();
                    string email = txtEmail.Text.Trim();
                    string phone = txtPhone.Text.Trim();
                    string subject = ddlSubject.SelectedValue;
                    string timeslot = ddlTimeSlot.SelectedValue;
                    string body = txtMessage.Text.Trim();

                    // 4. Insert into the extended table
                    string insertSql = @"
                INSERT INTO contact_messages 
                    (name, email, phone, subject, time_slot, body)
                VALUES
                    (@Name, @Email, @Phone, @Subject, @TimeSlot, @Body);";

                    int rowsInserted = conn.Execute(insertSql, new
                    {
                        Name = name,
                        Email = email,
                        Phone = phone,
                        Subject = subject,
                        TimeSlot = timeslot,
                        Body = body
                    });

                    // 5. Show a JavaScript alert via ScriptManager (handles UpdatePanel)
                    string message = rowsInserted > 0
                        ? "✅ Your message has been submitted successfully."
                        : "⚠️ Message submission failed. Please try again.";

                    ScriptManager.RegisterStartupScript(
                        this,
                        this.GetType(),
                        "FeedbackAlert",
                        $"alert('{message}');",
                        true
                    );
                    txtName.Text = "";
                    txtEmail.Text = "";
                    txtPhone.Text = "";
                    ddlSubject.SelectedValue = null;
                    ddlTimeSlot.SelectedValue = null;
                    txtMessage.Text = "";
                }
            }
            catch (Exception ex)
            {
                // On error, show the exception message
                ScriptManager.RegisterStartupScript(
                    this,
                    this.GetType(),
                    "FeedbackAlert",
                    $"alert('❌ Error: {ex.Message}');",
                    true
                );
            }
        }

    }
}