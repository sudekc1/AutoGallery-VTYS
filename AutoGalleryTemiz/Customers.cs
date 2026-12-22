using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace AutoGalleryTemiz
{
    public partial class Customers : Form
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["AutoGalleryConnectionString"]?.ConnectionString
            ?? @"Data Source=localhost;Initial Catalog=AutoGallery;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;";
        private int? _selectedId = null;

        public Customers()
        {
            InitializeComponent();
            btnRefresh.Click += (s, e) => { txtSearch.Clear(); ClearForm(); LoadData(); };
            btnSearch.Click += (s, e) => LoadData(txtSearch.Text.Trim());
            txtSearch.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; LoadData(txtSearch.Text.Trim()); } };
            dgvCustomers.SelectionChanged += DgvCustomers_SelectionChanged;
            btnAdd.Click += BtnAdd_Click;
            btnUpdate.Click += BtnUpdate_Click;
            btnDelete.Click += BtnDelete_Click;
        }

        private void Customers_Load(object sender, EventArgs e) { ClearForm(); LoadData(); }

        private void LoadData(string search = "")
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter(@"
SELECT Customer_id AS [ID], First_name AS [Ad], Last_name AS [Soyad], City AS [Şehir],
       Phone AS [Telefon], Email AS [E-posta]
FROM dbo.Customers
WHERE (@q = '' OR First_name LIKE '%' + @q + '%' OR Last_name LIKE '%' + @q + '%' OR Phone LIKE '%' + @q + '%')
ORDER BY Customer_id DESC", conn))
                {
                    da.SelectCommand.Parameters.AddWithValue("@q", search ?? "");
                    var dt = new DataTable(); da.Fill(dt);
                    dgvCustomers.DataSource = dt;
                    lblTotal.Text = "Toplam: " + dt.Rows.Count;
                }
                ClearSelection();
            }
            catch (Exception ex) { ShowError("Veriler yüklenirken", ex); }
        }

        private void DgvCustomers_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvCustomers.CurrentRow == null || dgvCustomers.CurrentRow.Index < 0) return;
            var r = dgvCustomers.CurrentRow;
            if (r.Cells["ID"].Value == null || r.Cells["ID"].Value == DBNull.Value) return;
            _selectedId = Convert.ToInt32(r.Cells["ID"].Value);
            lblSelectedId.Text = "Seçili ID: " + _selectedId;
            txtFirstName.Text = r.Cells["Ad"].Value?.ToString() ?? "";
            txtLastName.Text = r.Cells["Soyad"].Value?.ToString() ?? "";
            txtCity.Text = r.Cells["Şehir"].Value?.ToString() ?? "";
            txtPhone.Text = r.Cells["Telefon"].Value?.ToString() ?? "";
            txtEmail.Text = r.Cells["E-posta"].Value?.ToString() ?? "";
        }

        private void BtnAdd_Click(object sender, EventArgs e)
        {
            if (!ValidateForm()) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Customers_Insert", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@First_name", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Last_name", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim()); ClearForm();
                MessageBox.Show("Müşteri eklendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Ekleme sırasında", ex); }
        }

        private void BtnUpdate_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (!ValidateForm()) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Customers_Update", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Customer_id", _selectedId.Value);
                    cmd.Parameters.AddWithValue("@First_name", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Last_name", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                MessageBox.Show("Müşteri güncellendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Güncelleme sırasında", ex); }
        }

        private void BtnDelete_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (MessageBox.Show("Seçili müşteri silinsin mi?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Customers_Delete", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Customer_id", _selectedId.Value);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim()); ClearForm();
                MessageBox.Show("Müşteri silindi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Silme sırasında", ex); }
        }

        private bool ValidateForm()
        {
            if (string.IsNullOrWhiteSpace(txtFirstName.Text) || string.IsNullOrWhiteSpace(txtLastName.Text))
            { MessageBox.Show("Ad ve Soyad zorunludur.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            return true;
        }

        private void ClearForm() { txtFirstName.Clear(); txtLastName.Clear(); txtCity.Clear(); txtPhone.Clear(); txtEmail.Clear(); ClearSelection(); }
        private void ClearSelection() { _selectedId = null; lblSelectedId.Text = "Seçili ID: -"; }
        private void WarnSelect() { MessageBox.Show("Lütfen listeden bir kayıt seçin.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); }
        private void ShowError(string action, Exception ex) { MessageBox.Show(action + " hata oluştu:\n" + ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error); }
    }
}
