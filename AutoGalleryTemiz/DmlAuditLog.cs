using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace AutoGalleryTemiz
{
    public partial class DmlAuditLog : Form
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["AutoGalleryConnectionString"]?.ConnectionString
            ?? @"Data Source=localhost;Initial Catalog=AutoGallery;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;";

        public DmlAuditLog()
        {
            InitializeComponent();
            btnRefresh.Click += (s, e) => { txtSearch.Clear(); LoadData(); };
            btnSearch.Click += (s, e) => LoadData(txtSearch.Text.Trim());
            txtSearch.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; LoadData(txtSearch.Text.Trim()); } };
        }

        private void DmlAuditLog_Load(object sender, EventArgs e)
        {
            LoadData();
        }

        private void LoadData(string search = "")
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter(@"
SELECT Log_id AS [ID], Table_name AS [Tablo], Operation AS [İşlem], Record_id AS [Kayıt ID],
       Action_time AS [Zaman], Login_name AS [Kullanıcı], Details AS [Detay]
FROM dbo.DmlAuditLog
WHERE (@q = '' OR Table_name LIKE '%' + @q + '%' OR Operation LIKE '%' + @q + '%' OR Details LIKE '%' + @q + '%' OR Login_name LIKE '%' + @q + '%')
ORDER BY Log_id DESC", conn))
                {
                    da.SelectCommand.Parameters.AddWithValue("@q", search ?? "");
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvAudit.DataSource = dt;
                    lblTotal.Text = "Toplam: " + dt.Rows.Count;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Denetim kayıtları yüklenirken hata oluştu:\n" + ex.Message, "Hata",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }
    }
}
