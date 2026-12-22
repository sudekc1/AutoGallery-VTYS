using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Windows.Forms;

namespace AutoGalleryTemiz
{
    public partial class Sales : Form
    {
        private readonly string _cs = ConfigurationManager.ConnectionStrings["AutoGalleryConnectionString"]?.ConnectionString
            ?? @"Data Source=localhost;Initial Catalog=AutoGallery;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;";
        private int? _selectedId = null;

        public Sales()
        {
            InitializeComponent();
            btnRefresh.Click += (s, e) => { txtSearch.Clear(); ClearForm(); LoadData(); };
            btnSearch.Click += (s, e) => LoadData(txtSearch.Text.Trim());
            txtSearch.KeyDown += (s, e) => { if (e.KeyCode == Keys.Enter) { e.SuppressKeyPress = true; LoadData(txtSearch.Text.Trim()); } };
            dgvSales.SelectionChanged += DgvSales_SelectionChanged;
            btnAdd.Click += BtnAdd_Click;
            btnUpdate.Click += BtnUpdate_Click;
            btnDelete.Click += BtnDelete_Click;
        }

        private void Sales_Load(object sender, EventArgs e) { LoadLookups(); ClearForm(); LoadData(); }

        private void LoadLookups()
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                {
                    conn.Open();
                    using (var da = new SqlDataAdapter("SELECT Car_id, (ISNULL(Plate,'-') + ' - ' + ISNULL(Model,'')) AS Display FROM dbo.Cars ORDER BY Car_id DESC", conn))
                    { var dt = new DataTable(); da.Fill(dt); cmbCar.DataSource = dt; cmbCar.DisplayMember = "Display"; cmbCar.ValueMember = "Car_id"; cmbCar.SelectedIndex = -1; }
                    using (var da = new SqlDataAdapter("SELECT Customer_id, (First_name + ' ' + Last_name) AS Display FROM dbo.Customers ORDER BY First_name", conn))
                    { var dt = new DataTable(); da.Fill(dt); cmbCustomer.DataSource = dt; cmbCustomer.DisplayMember = "Display"; cmbCustomer.ValueMember = "Customer_id"; cmbCustomer.SelectedIndex = -1; }
                    using (var da = new SqlDataAdapter("SELECT Employee_id, (First_name + ' ' + Last_name) AS Display FROM dbo.Employees ORDER BY First_name", conn))
                    { var dt = new DataTable(); da.Fill(dt); cmbEmployee.DataSource = dt; cmbEmployee.DisplayMember = "Display"; cmbEmployee.ValueMember = "Employee_id"; cmbEmployee.SelectedIndex = -1; }
                }
                cmbPaymentType.Items.Clear();
                cmbPaymentType.Items.AddRange(new object[] { "Nakit", "Kredi Kartı", "Havale", "Taksit" });
            }
            catch { }
        }

        private void LoadData(string search = "")
        {
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var da = new SqlDataAdapter(@"
SELECT s.Sale_id AS [ID],
       (ISNULL(c.Plate,'-') + ' - ' + ISNULL(c.Model,'')) AS [Araç],
       (cu.First_name + ' ' + cu.Last_name) AS [Müşteri],
       (e.First_name + ' ' + e.Last_name) AS [Çalışan],
       s.Sale_date AS [Tarih], s.Sale_price AS [Fiyat], s.Payment_type AS [Ödeme],
       s.Car_id, s.Customer_id, s.Employee_id
FROM dbo.Sales s
LEFT JOIN dbo.Cars c ON c.Car_id = s.Car_id
LEFT JOIN dbo.Customers cu ON cu.Customer_id = s.Customer_id
LEFT JOIN dbo.Employees e ON e.Employee_id = s.Employee_id
WHERE (@q = '' OR c.Plate LIKE '%' + @q + '%' OR c.Model LIKE '%' + @q + '%'
       OR cu.First_name LIKE '%' + @q + '%' OR cu.Last_name LIKE '%' + @q + '%')
ORDER BY s.Sale_id DESC", conn))
                {
                    da.SelectCommand.Parameters.AddWithValue("@q", search ?? "");
                    var dt = new DataTable(); da.Fill(dt);
                    dgvSales.DataSource = dt;
                    foreach (var col in new[] { "Car_id", "Customer_id", "Employee_id" })
                        if (dgvSales.Columns[col] != null) dgvSales.Columns[col].Visible = false;
                    lblTotal.Text = "Toplam: " + dt.Rows.Count;
                }
                ClearSelection();
            }
            catch (Exception ex) { ShowError("Veriler yüklenirken", ex); }
        }

        private void DgvSales_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvSales.CurrentRow == null || dgvSales.CurrentRow.Index < 0) return;
            var r = dgvSales.CurrentRow;
            if (r.Cells["ID"].Value == null || r.Cells["ID"].Value == DBNull.Value) return;
            _selectedId = Convert.ToInt32(r.Cells["ID"].Value);
            lblSelectedId.Text = "Seçili ID: " + _selectedId;
            if (r.Cells["Car_id"].Value != DBNull.Value) cmbCar.SelectedValue = Convert.ToInt32(r.Cells["Car_id"].Value);
            if (r.Cells["Customer_id"].Value != DBNull.Value) cmbCustomer.SelectedValue = Convert.ToInt32(r.Cells["Customer_id"].Value);
            if (r.Cells["Employee_id"].Value != DBNull.Value) cmbEmployee.SelectedValue = Convert.ToInt32(r.Cells["Employee_id"].Value);
            if (r.Cells["Tarih"].Value != DBNull.Value) dtpSaleDate.Value = Convert.ToDateTime(r.Cells["Tarih"].Value);
            txtSalePrice.Text = r.Cells["Fiyat"].Value?.ToString() ?? "";
            cmbPaymentType.Text = r.Cells["Ödeme"].Value?.ToString() ?? "";
        }

        private void BtnAdd_Click(object sender, EventArgs e)
        {
            if (!TryReadForm(out var carId, out var custId, out var empId, out var date, out var price, out var pay)) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Sales_Insert", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Car_id", carId);
                    cmd.Parameters.AddWithValue("@Customer_id", custId);
                    cmd.Parameters.AddWithValue("@Employee_id", empId);
                    cmd.Parameters.AddWithValue("@Sale_date", date);
                    cmd.Parameters.AddWithValue("@Sale_price", price);
                    cmd.Parameters.AddWithValue("@Payment_type", pay);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim()); ClearForm();
                MessageBox.Show("Satış eklendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Ekleme sırasında", ex); }
        }

        private void BtnUpdate_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (!TryReadForm(out var carId, out var custId, out var empId, out var date, out var price, out var pay)) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Sales_Update", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Sale_id", _selectedId.Value);
                    cmd.Parameters.AddWithValue("@Car_id", carId);
                    cmd.Parameters.AddWithValue("@Customer_id", custId);
                    cmd.Parameters.AddWithValue("@Employee_id", empId);
                    cmd.Parameters.AddWithValue("@Sale_date", date);
                    cmd.Parameters.AddWithValue("@Sale_price", price);
                    cmd.Parameters.AddWithValue("@Payment_type", pay);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim());
                MessageBox.Show("Satış güncellendi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Güncelleme sırasında", ex); }
        }

        private void BtnDelete_Click(object sender, EventArgs e)
        {
            if (_selectedId == null) { WarnSelect(); return; }
            if (MessageBox.Show("Seçili satış silinsin mi?", "Onay", MessageBoxButtons.YesNo, MessageBoxIcon.Question) != DialogResult.Yes) return;
            try
            {
                using (var conn = new SqlConnection(_cs))
                using (var cmd = new SqlCommand("sp_Sales_Delete", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Sale_id", _selectedId.Value);
                    conn.Open(); cmd.ExecuteNonQuery();
                }
                LoadData(txtSearch.Text.Trim()); ClearForm();
                MessageBox.Show("Satış silindi.", "Bilgi", MessageBoxButtons.OK, MessageBoxIcon.Information);
            }
            catch (Exception ex) { ShowError("Silme sırasında", ex); }
        }

        private bool TryReadForm(out int carId, out int custId, out int empId, out DateTime date, out decimal price, out string pay)
        {
            carId = custId = empId = 0; date = dtpSaleDate.Value.Date; price = 0; pay = cmbPaymentType.Text.Trim();
            if (cmbCar.SelectedValue == null || cmbCustomer.SelectedValue == null || cmbEmployee.SelectedValue == null)
            { MessageBox.Show("Araç, Müşteri ve Çalışan seçilmelidir.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            carId = Convert.ToInt32(cmbCar.SelectedValue);
            custId = Convert.ToInt32(cmbCustomer.SelectedValue);
            empId = Convert.ToInt32(cmbEmployee.SelectedValue);
            var pText = txtSalePrice.Text.Trim().Replace(",", ".");
            if (!decimal.TryParse(pText, NumberStyles.Any, CultureInfo.InvariantCulture, out price))
            { MessageBox.Show("Satış fiyatı geçerli bir sayı olmalıdır.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            if (string.IsNullOrWhiteSpace(pay)) { MessageBox.Show("Ödeme tipi seçilmelidir.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); return false; }
            return true;
        }

        private void ClearForm() { if (cmbCar.DataSource != null) cmbCar.SelectedIndex = -1; if (cmbCustomer.DataSource != null) cmbCustomer.SelectedIndex = -1; if (cmbEmployee.DataSource != null) cmbEmployee.SelectedIndex = -1; dtpSaleDate.Value = DateTime.Today; txtSalePrice.Clear(); cmbPaymentType.SelectedIndex = -1; ClearSelection(); }
        private void ClearSelection() { _selectedId = null; lblSelectedId.Text = "Seçili ID: -"; }
        private void WarnSelect() { MessageBox.Show("Lütfen listeden bir kayıt seçin.", "Uyarı", MessageBoxButtons.OK, MessageBoxIcon.Warning); }
        private void ShowError(string action, Exception ex) { MessageBox.Show(action + " hata oluştu:\n" + ex.Message, "Hata", MessageBoxButtons.OK, MessageBoxIcon.Error); }
    }
}
