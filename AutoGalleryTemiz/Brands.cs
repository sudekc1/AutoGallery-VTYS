using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace AutoGalleryTemiz
{
    public partial class Brands : Form
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["AutoGalleryConnectionString"]?.ConnectionString
            ?? @"Data Source=localhost;Initial Catalog=AutoGallery;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;";
        private int? _selectedId = null;

        public Brands()
        {
            InitializeComponent();
            btnRefresh.Click += (s, e) => { txtSearch.Clear(); ClearForm(); LoadData(); };
            btnSearch.Click += (s, e) => LoadData(txtSearch.Text.Trim());
            txtSearch.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; LoadData(txtSearch.Text.Trim()); } };
            dgvBrands.SelectionChanged += DgvBrands_SelectionChanged;
            btnAdd.Click += BtnAdd_Click;
            btnUpdate.Click += BtnUpdate_Click;
            btnDelete.Click += BtnDelete_Click;
        }

        private void Brands_Load(object sender, EventArgs e)
        {
            ClearForm();
            LoadData();
        }

        private void LoadData(string search = "")
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter(@"SELECT Brand_id AS [ID], Brand_name AS [Marka Adı]
FROM dbo.Brands
WHERE (@q = '' OR Brand_name LIKE '%' + @q + '%')
ORDER BY Brand_id DESC", conn))
                {
                    da.SelectCommand.Parameters.AddWithValue("@q", search ?? "");
                    var dt = new DataTable();
                    da.Fill(dt);
                    dgvBrands.DataSource = dt;
                    lblTotalBrands.Text = "Toplam: " + dt.Rows.Count;
                }
                ClearSelection();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Veriler yüklenirken hata oluştu:\n" + ex.Message, "Hata",
                    MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
        }

        private void DgvBrands_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvBrands.CurrentRow == null || dgvBrands.CurrentRow.Index < 0) return;
            var row = dgvBrands.CurrentRow;
            if (row.Cells["ID"].Value == null || row.Cells["ID"].Value == DBNull.Value) return;
            _selectedId = Convert.ToInt32(row.Cells["ID"].Value);
            lblSelectedId.Text = "Seçili ID: " + _selectedId;
            txtBrandName.Text = row.Cells["Marka Adı"].Value?.ToString() ?? "";
        }

        private void BtnAdd_Click(object sender, EventArgs e)
        {
            var name = txtBrandName.Text.Trim();
            if (string.IsNullOrWhiteSpace(name)) { MessageBox.Show("Marka adı boş olamaz.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return; }
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Brands_Insert", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Brand_name", name);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                ClearForm();
                MessageBox.Show("Marka eklendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowDbError("Ekleme", ex); }
        }

        private void BtnUpdate_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { MessageBox.Show("Güncellenecek markayı listeden seçin.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return; }
            var name = txtBrandName.Text.Trim();
            if (string.IsNullOrWhiteSpace(name)) { MessageBox.Show("Marka adı boş olamaz.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return; }
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Brands_Update", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Brand_id", _selectedId.Value);
                    cmd.Parameters.AddWithValue("@Brand_name", name);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                MessageBox.Show("Marka güncellendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowDbError("Güncelleme", ex); }
        }

        private void BtnDelete_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { MessageBox.Show("Silinecek markayı listeden seçin.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return; }
            if (MessageBox.Show("Seçili marka silinsin mi?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Brands_Delete", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Brand_id", _selectedId.Value);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                ClearForm();
                MessageBox.Show("Marka silindi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowDbError("Silme", ex); }
        }

        private void ClearForm()
        {
            txtBrandName.Clear();
            ClearSelection();
        }

        private void ClearSelection()
        {
            _selectedId = null;
            lblSelectedId.Text = "Seçili ID: -";
        }

        private void ShowDbError(string action, Exception ex)
        {
            MessageBox.Show(action + " sırasında hata oluştu:\n" + ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error);
        }

        private void dgvBrands_CellContentClick(object sender, DataGridViewCellEventArgs e) { }
    }
}
