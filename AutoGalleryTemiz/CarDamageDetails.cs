using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;
using System.Configuration;
namespace AutoGalleryTemiz
{
    public partial class CarDamageDetails : Form
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["AutoGalleryConnectionString"]?.ConnectionString
            ?? @"Data Source=localhost;Initial Catalog=AutoGallery;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;";
        private int? _selectedId = null;

        public CarDamageDetails()
        {
            InitializeComponent();
            btnRefresh.Click += (s, e) => { txtSearch.Clear(); ClearForm(); LoadData(); };
            btnSearch.Click += (s, e) => LoadData(txtSearch.Text.Trim());
            txtSearch.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; LoadData(txtSearch.Text.Trim()); } };
            dgvDamages.SelectionChanged += DgvDamages_SelectionChanged;
            btnAdd.Click += BtnAdd_Click;
            btnUpdate.Click += BtnUpdate_Click;
            btnDelete.Click += BtnDelete_Click;
        }

        private void CarDamageDetails_Load(object sender, EventArgs e)
        {
            LoadLookups();
            ClearForm();
            LoadData();
        }

        private void LoadLookups()
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter("SELECT Car_id, (ISNULL(Plate,'-') + ' - ' + ISNULL(Model,'')) AS Display FROM dbo.Cars ORDER BY Car_id DESC", conn))
                {
                    var dt = new DataTable();
                    da.Fill(dt);
                    cmbCar.DataSource = dt;
                    cmbCar.DisplayMember = "Display";
                    cmbCar.ValueMember = "Car_id";
                    cmbCar.SelectedIndex = -1;
                }
                cmbOperationType.Items.Clear();
                cmbOperationType.Items.AddRange(new object[] { "Boyalı", "Değişen", "Lokal Boyalı", "Orijinal" });
            }
            catch { }
        }

        private void LoadData(string search = "")
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter(@"
SELECT d.Car_damage_detail_id AS [ID],
       (ISNULL(c.Plate,'-') + ' - ' + ISNULL(c.Model,'')) AS [Araç],
       d.Part_name AS [Parça], d.Operation_type AS [İşlem Tipi], d.Description AS [Açıklama],
       d.Car_id
FROM dbo.CarDamageDetails d
LEFT JOIN dbo.Cars c ON c.Car_id = d.Car_id
WHERE (@q = '' OR d.Part_name LIKE '%' + @q + '%' OR c.Plate LIKE '%' + @q + '%' OR c.Model LIKE '%' + @q + '%')
ORDER BY d.Car_damage_detail_id DESC", conn))
                {
                    da.SelectCommand.Parameters.AddWithValue("@q", search ?? "");
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvDamages.DataSource = dt;
                    if (dgvDamages.Columns["Car_id"] != null) dgvDamages.Columns["Car_id"].Visible = false;
                    lblTotal.Text = "Toplam: " + dt.Rows.Count;
                }
                ClearSelection();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Hasar detayları yüklenirken hata oluştu:\n" + ex.Message, "Hata",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void DgvDamages_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvDamages.CurrentRow == null || dgvDamages.CurrentRow.Index < 0) return;
            var r = dgvDamages.CurrentRow;
            if (r.Cells["ID"].Value == null || r.Cells["ID"].Value == DBNull.Value) return;
            _selectedId = Convert.ToInt32(r.Cells["ID"].Value);
            lblSelectedId.Text = "Seçili ID: " + _selectedId;
            if (r.Cells["Car_id"].Value != DBNull.Value && cmbCar.DataSource != null)
                cmbCar.SelectedValue = Convert.ToInt32(r.Cells["Car_id"].Value);
            txtPartName.Text = r.Cells["Parça"].Value?.ToString() ?? "";
            cmbOperationType.Text = r.Cells["İşlem Tipi"].Value?.ToString() ?? "";
            txtDescription.Text = r.Cells["Açıklama"].Value?.ToString() ?? "";
        }

        private void BtnAdd_Click(object sender, EventArgs e)
        {
            if (!TryReadForm(out var carId, out var part, out var op, out var desc)) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_CarDamageDetails_Insert", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Car_id", carId);
                    cmd.Parameters.AddWithValue("@Part_name", part);
                    cmd.Parameters.AddWithValue("@Operation_type", op);
                    cmd.Parameters.AddWithValue("@Description", (object)desc ?? DBNull.Value);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                ClearForm();
                MessageBox.Show("Hasar kaydı eklendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Ekleme sırasında", ex); }
        }

        private void BtnUpdate_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (!TryReadForm(out var carId, out var part, out var op, out var desc)) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_CarDamageDetails_Update", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Car_damage_detail_id", _selectedId.Value);
                    cmd.Parameters.AddWithValue("@Car_id", carId);
                    cmd.Parameters.AddWithValue("@Part_name", part);
                    cmd.Parameters.AddWithValue("@Operation_type", op);
                    cmd.Parameters.AddWithValue("@Description", (object)desc ?? DBNull.Value);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                MessageBox.Show("Hasar kaydı güncellendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Güncelleme sırasında", ex); }
        }

        private void BtnDelete_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (MessageBox.Show("Seçili hasar kaydı silinsin mi?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_CarDamageDetails_Delete", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Car_damage_detail_id", _selectedId.Value);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                ClearForm();
                MessageBox.Show("Hasar kaydı silindi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Silme sırasında", ex); }
        }

        private bool TryReadForm(out int carId, out string part, out string op, out string desc)
        {
            carId = 0; part = txtPartName.Text.Trim(); op = cmbOperationType.Text.Trim(); desc = txtDescription.Text.Trim();
            if (cmbCar.SelectedValue == null) { MessageBox.Show("Araç seçilmelidir.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            carId = Convert.ToInt32(cmbCar.SelectedValue);
            if (string.IsNullOrWhiteSpace(part)) { MessageBox.Show("Parça adı zorunludur.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            if (string.IsNullOrWhiteSpace(op)) { MessageBox.Show("İşlem tipi seçilmelidir.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            return true;
        }

        private void ClearForm()
        {
            if (cmbCar.DataSource != null) cmbCar.SelectedIndex = -1;
            txtPartName.Clear();
            cmbOperationType.SelectedIndex = -1;
            txtDescription.Clear();
            ClearSelection();
        }

        private void ClearSelection() { _selectedId = null; lblSelectedId.Text = "Seçili ID: -"; }
        private void WarnSelect() { MessageBox.Show("Lütfen listeden bir kayıt seçin.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); }
        private void ShowError(string action, Exception ex) { MessageBox.Show(action + " hata oluştu:\n" + ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error); }
    }
}
