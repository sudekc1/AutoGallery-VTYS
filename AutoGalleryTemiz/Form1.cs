using System;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace AutoGalleryTemiz
{
    public partial class Form1 : Form
    {
        private readonly string connectionString =
            @"Server=localhost;Database=AutoGallery;Trusted_Connection=True;TrustServerCertificate=True;";

        public Form1()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                }

                Form2 menu = new Form2();
                menu.FormClosed += (s, args) => this.Show();
                menu.Show();
                this.Hide();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Bağlantı hatası: " + ex.Message, "Hata",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void Form1_Load(object sender, EventArgs e)
        {
        }
    }
}
