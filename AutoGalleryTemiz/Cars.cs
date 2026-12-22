using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Windows.Forms;

namespace AutoGalleryTemiz
{
    public partial class Cars : Form
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["AutoGalleryConnectionString"]?.ConnectionString
            ?? @"Data Source=localhost;Initial Catalog=AutoGallery;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;";
        private int? _selectedId = null;

        public Cars()
        {
            InitializeComponent();
            btnRefresh.Click += (s, e) => { txtSearch.Clear(); ClearForm(); LoadData(); };
            btnSearch.Click += (s, e) => LoadData(txtSearch.Text.Trim(), false);
            btnUnsoldonly.Click += (s, e) => LoadData(txtSearch.Text.Trim(), true);
            txtSearch.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; LoadData(txtSearch.Text.Trim(), false); } };
            dgvCars.SelectionChanged += DgvCars_SelectionChanged;
            btnAdd.Click += BtnAdd_Click;
            btnUpdate.Click += BtnUpdate_Click;
            btnDelete.Click += BtnDelete_Click;
        }

        private void Cars_Load(object sender, EventArgs e)
        {
            LoadBrands();
            LoadLookups();
            ClearForm();
            LoadData();
        }

        private void LoadBrands()
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter("SELECT Brand_id, Brand_name FROM dbo.Brands ORDER BY Brand_name", conn))
                {
                    var dt = new DataTable(); da.Fill(dt);
                    cmbBrand.DataSource = dt; cmbBrand.DisplayMember = "Brand_name"; cmbBrand.ValueMember = "Brand_id"; cmbBrand.SelectedIndex = -1;
                }
            }
            catch { }
        }

        private void LoadLookups()
        {
            cmbFuel.Items.Clear(); cmbFuel.Items.AddRange(new object[] { "Benzin", "Dizel", "LPG", "Elektrik", "Hibrit" });
            cmbTransmission.Items.Clear(); cmbTransmission.Items.AddRange(new object[] { "Manuel", "Otomatik", "Yarı Otomatik" });
            cmbStatus.Items.Clear(); cmbStatus.Items.AddRange(new object[] { "Satılık", "Satıldı", "Kirada", "Rezerve" });
        }

        private void LoadData(string search = "", bool unsoldOnly = false)
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter(@"
SELECT c.Car_id AS [ID], b.Brand_name AS [Marka], c.Model AS [Model], c.Year AS [Yıl],
       c.Mileage AS [KM], c.Fuel_type AS [Yakıt], c.Transmission AS [Vites],
       c.Color AS [Renk], c.Purchase_price AS [Alış Fiyatı], c.Sale_price AS [Satış Fiyatı],
       c.Status AS [Durum], c.Plate AS [Plaka], c.Brand_id
FROM dbo.Cars c
LEFT JOIN dbo.Brands b ON b.Brand_id = c.Brand_id
WHERE (@q = '' OR c.Model LIKE '%' + @q + '%' OR c.Plate LIKE '%' + @q + '%' OR b.Brand_name LIKE '%' + @q + '%')
  AND (@unsold = 0 OR c.Status <> 'Satıldı')
ORDER BY c.Car_id DESC", conn))
                {
                    da.SelectCommand.Parameters.AddWithValue("@q", search ?? "");
                    da.SelectCommand.Parameters.AddWithValue("@unsold", unsoldOnly ? 1 : 0);
                    var dt = new DataTable(); da.Fill(dt);
                    dgvCars.DataSource = dt;
                    if (dgvCars.Columns["Brand_id"] != null) dgvCars.Columns["Brand_id"].Visible = false;
                    lblStats.Text = "Toplam: " + dt.Rows.Count;
                }
                ClearSelection();
            }
            catch (Exception ex) { ShowError("Veriler yüklenirken", ex); }
        }

        private void DgvCars_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvCars.CurrentRow == null || dgvCars.CurrentRow.Index < 0) return;
            var row = dgvCars.CurrentRow;
            if (row.Cells["ID"].Value == null || row.Cells["ID"].Value == DBNull.Value) return;
            _selectedId = Convert.ToInt32(row.Cells["ID"].Value);
            lblSelectedId.Text = "Seçili ID: " + _selectedId;

            if (row.Cells["Brand_id"].Value != null && row.Cells["Brand_id"].Value != DBNull.Value)
                cmbBrand.SelectedValue = Convert.ToInt32(row.Cells["Brand_id"].Value);
            txtModel.Text = row.Cells["Model"].Value?.ToString() ?? "";
            if (row.Cells["Yıl"].Value != null && row.Cells["Yıl"].Value != DBNull.Value)
                nudYear.Value = Clamp(nudYear, Convert.ToDecimal(row.Cells["Yıl"].Value));
            if (row.Cells["KM"].Value != null && row.Cells["KM"].Value != DBNull.Value)
                nudMileage.Value = Clamp(nudMileage, Convert.ToDecimal(row.Cells["KM"].Value));
            cmbFuel.Text = row.Cells["Yakıt"].Value?.ToString() ?? "";
            cmbTransmission.Text = row.Cells["Vites"].Value?.ToString() ?? "";
            txtColor.Text = row.Cells["Renk"].Value?.ToString() ?? "";
            txtPurchase.Text = row.Cells["Alış Fiyatı"].Value?.ToString() ?? "";
            txtSale.Text = row.Cells["Satış Fiyatı"].Value?.ToString() ?? "";
            cmbStatus.Text = row.Cells["Durum"].Value?.ToString() ?? "";
            txtPlate.Text = row.Cells["Plaka"].Value?.ToString() ?? "";
        }

        private void BtnAdd_Click(object sender, EventArgs e)
        {
            if (!TryReadForm(out var brandId, out var model, out var year, out var km, out var fuel, out var trans, out var color, out var purchase, out var sale, out var status, out var plate)) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Cars_Insert", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Brand_id", brandId);
                    cmd.Parameters.AddWithValue("@Model", model);
                    cmd.Parameters.AddWithValue("@Year", year);
                    cmd.Parameters.AddWithValue("@Mileage", km);
                    cmd.Parameters.AddWithValue("@Fuel_type", fuel);
                    cmd.Parameters.AddWithValue("@Transmission", trans);
                    cmd.Parameters.AddWithValue("@Color", color);
                    cmd.Parameters.AddWithValue("@Purchase_price", purchase);
                    cmd.Parameters.AddWithValue("@Sale_price", sale);
                    cmd.Parameters.AddWithValue("@Status", status);
                    cmd.Parameters.AddWithValue("@Plate", plate);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim()); ClearForm();
                MessageBox.Show("Araç eklendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Ekleme sırasında", ex); }
        }

        private void BtnUpdate_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (!TryReadForm(out var brandId, out var model, out var year, out var km, out var fuel, out var trans, out var color, out var purchase, out var sale, out var status, out var plate)) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Cars_Update", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Car_id", _selectedId.Value);
                    cmd.Parameters.AddWithValue("@Brand_id", brandId);
                    cmd.Parameters.AddWithValue("@Model", model);
                    cmd.Parameters.AddWithValue("@Year", year);
                    cmd.Parameters.AddWithValue("@Mileage", km);
                    cmd.Parameters.AddWithValue("@Fuel_type", fuel);
                    cmd.Parameters.AddWithValue("@Transmission", trans);
                    cmd.Parameters.AddWithValue("@Color", color);
                    cmd.Parameters.AddWithValue("@Purchase_price", purchase);
                    cmd.Parameters.AddWithValue("@Sale_price", sale);
                    cmd.Parameters.AddWithValue("@Status", status);
                    cmd.Parameters.AddWithValue("@Plate", plate);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                MessageBox.Show("Araç güncellendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Güncelleme sırasında", ex); }
        }

        private void BtnDelete_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (MessageBox.Show("Seçili araç silinsin mi?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Cars_Delete", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Car_id", _selectedId.Value);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim()); ClearForm();
                MessageBox.Show("Araç silindi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Silme sırasında", ex); }
        }

        private bool TryReadForm(out int brandId, out string model, out int year, out int km, out string fuel, out string trans, out string color, out decimal purchase, out decimal sale, out string status, out string plate)
        {
            brandId = 0; model = txtModel.Text.Trim(); year = (int)nudYear.Value; km = (int)nudMileage.Value;
            fuel = cmbFuel.Text.Trim(); trans = cmbTransmission.Text.Trim(); color = txtColor.Text.Trim();
            status = cmbStatus.Text.Trim(); plate = txtPlate.Text.Trim(); purchase = 0; sale = 0;
            if (cmbBrand.SelectedValue == null) { MessageBox.Show("Marka seçilmelidir.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            brandId = Convert.ToInt32(cmbBrand.SelectedValue);
            if (string.IsNullOrWhiteSpace(model)) { MessageBox.Show("Model zorunludur.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            if (!TryParseDecimal(txtPurchase.Text, out purchase) || !TryParseDecimal(txtSale.Text, out sale))
            { MessageBox.Show("Alış/Satış fiyatı geçerli bir sayı olmalıdır.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            if (string.IsNullOrWhiteSpace(status)) { MessageBox.Show("Durum seçilmelidir.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            if (string.IsNullOrWhiteSpace(plate)) { MessageBox.Show("Plaka zorunludur.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            return true;
        }

        private static bool TryParseDecimal(string text, out decimal value)
        {
            var t = (text ?? "").Trim().Replace(",", ".");
            return decimal.TryParse(t, NumberStyles.Any, CultureInfo.InvariantCulture, out value);
        }

        private static decimal Clamp(NumericUpDown nud, decimal v) { return Math.Max(nud.Minimum, Math.Min(nud.Maximum, v)); }
        private void ClearForm() { if (cmbBrand.DataSource != null) cmbBrand.SelectedIndex = -1; txtModel.Clear(); nudYear.Value = nudYear.Minimum < 2024 && nudYear.Maximum >= 2024 ? 2024 : nudYear.Minimum; nudMileage.Value = 0; cmbFuel.SelectedIndex = -1; cmbTransmission.SelectedIndex = -1; txtColor.Clear(); txtPurchase.Clear(); txtSale.Clear(); cmbStatus.SelectedIndex = -1; txtPlate.Clear(); ClearSelection(); }
        private void ClearSelection() { _selectedId = null; lblSelectedId.Text = "Seçili ID: -"; }
        private void WarnSelect() { MessageBox.Show("Lütfen listeden bir kayıt seçin.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); }
        private void ShowError(string action, Exception ex) { MessageBox.Show(action + " hata oluştu:\n" + ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error); }

        private void dgvCars_CellContentClick(object sender, DataGridViewCellEventArgs e) { }
    }
}
