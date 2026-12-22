using System;
using System.Drawing;
using System.Windows.Forms;

namespace AutoGalleryTemiz
{
    public partial class Form2 : Form
    {
        private Button _activeButton;
        private Form _activeForm;

        public Form2()
        {
            InitializeComponent();
        }

        private void Form2_Load(object sender, EventArgs e)
        {
            ActivateButton(btnCars);
            ShowPage(new Cars());
        }

        private void ActivateButton(Button btn)
        {
            if (_activeButton != null)
            {
                _activeButton.BackColor = Color.FromArgb(31, 41, 55);
                _activeButton.ForeColor = Color.FromArgb(209, 213, 219);
                _activeButton.Font = new Font("Segoe UI", 10.5F, FontStyle.Regular);
            }

            _activeButton = btn;
            _activeButton.BackColor = Color.FromArgb(59, 130, 246);
            _activeButton.ForeColor = Color.White;
            _activeButton.Font = new Font("Segoe UI", 10.5F, FontStyle.Bold);
        }

        private void ShowPage(Form page)
        {
            if (_activeForm != null)
            {
                _activeForm.Close();
                _activeForm.Dispose();
            }

            _activeForm = page;
            page.TopLevel = false;
            page.FormBorderStyle = FormBorderStyle.None;
            page.Dock = DockStyle.Fill;
            page.BackColor = Color.FromArgb(244, 246, 249);
            panelContent.Controls.Clear();
            panelContent.Controls.Add(page);
            page.Show();
        }

        private void btnCars_Click(object sender, EventArgs e) { ActivateButton(btnCars); ShowPage(new Cars()); }
        private void btnBrands_Click(object sender, EventArgs e) { ActivateButton(btnBrands); ShowPage(new Brands()); }
        private void btnCustomers_Click(object sender, EventArgs e) { ActivateButton(btnCustomers); ShowPage(new Customers()); }
        private void btnEmployees_Click(object sender, EventArgs e) { ActivateButton(btnEmployees); ShowPage(new Employees()); }
        private void btnSales_Click(object sender, EventArgs e) { ActivateButton(btnSales); ShowPage(new Sales()); }
        private void btnDamages_Click(object sender, EventArgs e) { ActivateButton(btnDamages); ShowPage(new CarDamageDetails()); }
        private void btnAudit_Click(object sender, EventArgs e) { ActivateButton(btnAudit); ShowPage(new DmlAuditLog()); }

        private void btnExit_Click(object sender, EventArgs e)
        {
            var result = MessageBox.Show("Uygulamadan çıkmak istiyor musunuz?", "Çıkış",
                MessageBoxButtons.YesNo, MessageBoxIcon.Question);
            if (result == DialogResult.Yes)
                Application.Exit();
        }
    }
}
