using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Windows.Forms;

namespace AutoGalleryTemiz
{
    public partial class Employees : Form
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["AutoGalleryConnectionString"]?.ConnectionString
            ?? @"Data Source=localhost;Initial Catalog=AutoGallery;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;";
        private int? _selectedId = null;

        public Employees()
        {
            InitializeComponent();
            btnRefresh.Click += (s, e) => { txtSearch.Clear(); ClearForm(); LoadData(); };
            btnSearch.Click += (s, e) => LoadData(txtSearch.Text.Trim());
            txtSearch.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; LoadData(txtSearch.Text.Trim()); } };
            dgvEmployees.SelectionChanged += DgvEmployees_SelectionChanged;
            btnAdd.Click += BtnAdd_Click;
            btnUpdate.Click += BtnUpdate_Click;
            btnDelete.Click += BtnDelete_Click;
        }

        private void Employees_Load(object sender, EventArgs e) { ClearForm(); LoadData(); }

        private void LoadData(string search = "")
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter(@"
SELECT Employee_id AS [ID], First_name AS [Ad], Last_name AS [Soyad], Position AS [Pozisyon],
       Salary AS [Maaş], Phone AS [Telefon]
FROM dbo.Employees
WHERE (@q = '' OR First_name LIKE '%' + @q + '%' OR Last_name LIKE '%' + @q + '%' OR Position LIKE '%' + @q + '%')
ORDER BY Employee_id DESC", conn))
                {
                    da.SelectCommand.Parameters.AddWithValue("@q", search ?? "");
                    var dt = new DataTable(); da.Fill(dt);
                    dgvEmployees.DataSource = dt;
                    lblTotal.Text = "Toplam: " + dt.Rows.Count;
                }
                ClearSelection();
            }
            catch (Exception ex) { ShowError("Veriler yüklenirken", ex); }
        }

        private void DgvEmployees_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvEmployees.CurrentRow == null || dgvEmployees.CurrentRow.Index < 0) return;
            var r = dgvEmployees.CurrentRow;
            if (r.Cells["ID"].Value == null || r.Cells["ID"].Value == DBNull.Value) return;
            _selectedId = Convert.ToInt32(r.Cells["ID"].Value);
            lblSelectedId.Text = "Seçili ID: " + _selectedId;
            txtFirstName.Text = r.Cells["Ad"].Value?.ToString() ?? "";
            txtLastName.Text = r.Cells["Soyad"].Value?.ToString() ?? "";
            txtPosition.Text = r.Cells["Pozisyon"].Value?.ToString() ?? "";
            txtSalary.Text = r.Cells["Maaş"].Value?.ToString() ?? "";
            txtPhone.Text = r.Cells["Telefon"].Value?.ToString() ?? "";
        }

        private void BtnAdd_Click(object sender, EventArgs e)
        {
            if (!TryReadForm(out var first, out var last, out var pos, out var salary, out var phone)) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Employees_Insert", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@First_name", first);
                    cmd.Parameters.AddWithValue("@Last_name", last);
                    cmd.Parameters.AddWithValue("@Position", pos);
                    cmd.Parameters.AddWithValue("@Salary", salary);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim()); ClearForm();
                MessageBox.Show("Çalışan eklendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Ekleme sırasında", ex); }
        }

        private void BtnUpdate_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (!TryReadForm(out var first, out var last, out var pos, out var salary, out var phone)) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Employees_Update", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Employee_id", _selectedId.Value);
                    cmd.Parameters.AddWithValue("@First_name", first);
                    cmd.Parameters.AddWithValue("@Last_name", last);
                    cmd.Parameters.AddWithValue("@Position", pos);
                    cmd.Parameters.AddWithValue("@Salary", salary);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                MessageBox.Show("Çalışan güncellendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Güncelleme sırasında", ex); }
        }

        private void BtnDelete_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (MessageBox.Show("Seçili çalışan silinsin mi?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Employees_Delete", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Employee_id", _selectedId.Value);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim()); ClearForm();
                MessageBox.Show("Çalışan silindi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Silme sırasında", ex); }
        }

        private bool TryReadForm(out string first, out string last, out string pos, out decimal salary, out string phone)
        {
            first = txtFirstName.Text.Trim(); last = txtLastName.Text.Trim(); pos = txtPosition.Text.Trim(); phone = txtPhone.Text.Trim();
            salary = 0;
            if (string.IsNullOrWhiteSpace(first) || string.IsNullOrWhiteSpace(last))
            { MessageBox.Show("Ad ve Soyad zorunludur.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            var salText = txtSalary.Text.Trim().Replace(",", ".");
            if (!decimal.TryParse(salText, NumberStyles.Any, CultureInfo.InvariantCulture, out salary))
            { MessageBox.Show("Maaş geçerli bir sayı olmalıdır.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            return true;
        }

        private void ClearForm() { txtFirstName.Clear(); txtLastName.Clear(); txtPosition.Clear(); txtSalary.Clear(); txtPhone.Clear(); ClearSelection(); }
        private void ClearSelection() { _selectedId = null; lblSelectedId.Text = "Seçili ID: -"; }
        private void WarnSelect() { MessageBox.Show("Lütfen listeden bir kayıt seçin.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); }
        private void ShowError(string action, Exception ex) { MessageBox.Show(action + " hata oluştu:\n" + ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error); }
    }
}
