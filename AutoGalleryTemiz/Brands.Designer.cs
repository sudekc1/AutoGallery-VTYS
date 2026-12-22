namespace AutoGalleryTemiz
{
    partial class Brands
    {
        private System.ComponentModel.IContainer components = null;
        protected override void Dispose(bool disposing) { if (disposing && (components != null)) components.Dispose(); base.Dispose(disposing); }
        #region Windows Form Designer generated code
        private void InitializeComponent()
        {
            this.grpSearch = new System.Windows.Forms.GroupBox();
            this.btnRefresh = new System.Windows.Forms.Button();
            this.btnSearch = new System.Windows.Forms.Button();
            this.txtSearch = new System.Windows.Forms.TextBox();
            this.lblSearch = new System.Windows.Forms.Label();
            this.grpForm = new System.Windows.Forms.GroupBox();
            this.btnDelete = new System.Windows.Forms.Button();
            this.btnUpdate = new System.Windows.Forms.Button();
            this.btnAdd = new System.Windows.Forms.Button();
            this.txtBrandName = new System.Windows.Forms.TextBox();
            this.lblBrandName = new System.Windows.Forms.Label();
            this.dgvBrands = new System.Windows.Forms.DataGridView();
            this.panelBottom = new System.Windows.Forms.Panel();
            this.lblTotalBrands = new System.Windows.Forms.Label();
            this.lblSelectedId = new System.Windows.Forms.Label();
            this.grpSearch.SuspendLayout(); this.grpForm.SuspendLayout(); ((System.ComponentModel.ISupportInitialize)(this.dgvBrands)).BeginInit(); this.panelBottom.SuspendLayout(); this.SuspendLayout();
            this.grpSearch.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.grpSearch.Controls.Add(this.btnRefresh); this.grpSearch.Controls.Add(this.btnSearch); this.grpSearch.Controls.Add(this.txtSearch); this.grpSearch.Controls.Add(this.lblSearch);
            this.grpSearch.Font = new System.Drawing.Font("Segoe UI", 9.5F); this.grpSearch.Location = new System.Drawing.Point(20, 20); this.grpSearch.Name = "grpSearch"; this.grpSearch.Size = new System.Drawing.Size(860, 70); this.grpSearch.TabIndex = 0; this.grpSearch.TabStop = false; this.grpSearch.Text = "Arama";
            this.btnRefresh.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(107)))), ((int)(((byte)(114)))), ((int)(((byte)(128))))); this.btnRefresh.FlatAppearance.BorderSize = 0; this.btnRefresh.FlatStyle = System.Windows.Forms.FlatStyle.Flat; this.btnRefresh.ForeColor = System.Drawing.Color.White; this.btnRefresh.Location = new System.Drawing.Point(520, 26); this.btnRefresh.Name = "btnRefresh"; this.btnRefresh.Size = new System.Drawing.Size(100, 30); this.btnRefresh.TabIndex = 3; this.btnRefresh.Text = "Yenile"; this.btnRefresh.UseVisualStyleBackColor = false;
            this.btnSearch.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(59)))), ((int)(((byte)(130)))), ((int)(((byte)(246))))); this.btnSearch.FlatAppearance.BorderSize = 0; this.btnSearch.FlatStyle = System.Windows.Forms.FlatStyle.Flat; this.btnSearch.ForeColor = System.Drawing.Color.White; this.btnSearch.Location = new System.Drawing.Point(400, 26); this.btnSearch.Name = "btnSearch"; this.btnSearch.Size = new System.Drawing.Size(100, 30); this.btnSearch.TabIndex = 2; this.btnSearch.Text = "Ara"; this.btnSearch.UseVisualStyleBackColor = false;
            this.txtSearch.Location = new System.Drawing.Point(100, 28); this.txtSearch.Name = "txtSearch"; this.txtSearch.Size = new System.Drawing.Size(280, 29); this.txtSearch.TabIndex = 1;
            this.lblSearch.AutoSize = true; this.lblSearch.Location = new System.Drawing.Point(20, 31); this.lblSearch.Name = "lblSearch"; this.lblSearch.Size = new System.Drawing.Size(80, 21); this.lblSearch.TabIndex = 0; this.lblSearch.Text = "Marka adı:";
            this.grpForm.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.grpForm.Controls.Add(this.btnDelete); this.grpForm.Controls.Add(this.btnUpdate); this.grpForm.Controls.Add(this.btnAdd); this.grpForm.Controls.Add(this.txtBrandName); this.grpForm.Controls.Add(this.lblBrandName);
            this.grpForm.Font = new System.Drawing.Font("Segoe UI", 9.5F); this.grpForm.Location = new System.Drawing.Point(20, 100); this.grpForm.Name = "grpForm"; this.grpForm.Size = new System.Drawing.Size(860, 80); this.grpForm.TabIndex = 1; this.grpForm.TabStop = false; this.grpForm.Text = "Marka Bilgisi";
            this.btnDelete.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(239)))), ((int)(((byte)(68)))), ((int)(((byte)(68))))); this.btnDelete.FlatAppearance.BorderSize = 0; this.btnDelete.FlatStyle = System.Windows.Forms.FlatStyle.Flat; this.btnDelete.ForeColor = System.Drawing.Color.White; this.btnDelete.Location = new System.Drawing.Point(660, 30); this.btnDelete.Name = "btnDelete"; this.btnDelete.Size = new System.Drawing.Size(100, 32); this.btnDelete.TabIndex = 4; this.btnDelete.Text = "Sil"; this.btnDelete.UseVisualStyleBackColor = false;
            this.btnUpdate.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(245)))), ((int)(((byte)(158)))), ((int)(((byte)(11))))); this.btnUpdate.FlatAppearance.BorderSize = 0; this.btnUpdate.FlatStyle = System.Windows.Forms.FlatStyle.Flat; this.btnUpdate.ForeColor = System.Drawing.Color.White; this.btnUpdate.Location = new System.Drawing.Point(545, 30); this.btnUpdate.Name = "btnUpdate"; this.btnUpdate.Size = new System.Drawing.Size(100, 32); this.btnUpdate.TabIndex = 3; this.btnUpdate.Text = "Güncelle"; this.btnUpdate.UseVisualStyleBackColor = false;
            this.btnAdd.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(16)))), ((int)(((byte)(185)))), ((int)(((byte)(129))))); this.btnAdd.FlatAppearance.BorderSize = 0; this.btnAdd.FlatStyle = System.Windows.Forms.FlatStyle.Flat; this.btnAdd.ForeColor = System.Drawing.Color.White; this.btnAdd.Location = new System.Drawing.Point(430, 30); this.btnAdd.Name = "btnAdd"; this.btnAdd.Size = new System.Drawing.Size(100, 32); this.btnAdd.TabIndex = 2; this.btnAdd.Text = "Ekle"; this.btnAdd.UseVisualStyleBackColor = false;
            this.txtBrandName.Location = new System.Drawing.Point(100, 32); this.txtBrandName.Name = "txtBrandName"; this.txtBrandName.Size = new System.Drawing.Size(280, 29); this.txtBrandName.TabIndex = 1;
            this.lblBrandName.AutoSize = true; this.lblBrandName.Location = new System.Drawing.Point(20, 35); this.lblBrandName.Name = "lblBrandName"; this.lblBrandName.Size = new System.Drawing.Size(80, 21); this.lblBrandName.TabIndex = 0; this.lblBrandName.Text = "Marka adı:";
            this.dgvBrands.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.dgvBrands.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill; this.dgvBrands.BackgroundColor = System.Drawing.Color.White; this.dgvBrands.BorderStyle = System.Windows.Forms.BorderStyle.None;
            this.dgvBrands.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvBrands.Location = new System.Drawing.Point(20, 195); this.dgvBrands.MultiSelect = false; this.dgvBrands.Name = "dgvBrands"; this.dgvBrands.ReadOnly = true; this.dgvBrands.RowHeadersVisible = false; this.dgvBrands.RowHeadersWidth = 51; this.dgvBrands.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect; this.dgvBrands.Size = new System.Drawing.Size(860, 320); this.dgvBrands.TabIndex = 2; this.dgvBrands.CellContentClick += new System.Windows.Forms.DataGridViewCellEventHandler(this.dgvBrands_CellContentClick);
            this.panelBottom.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(249)))), ((int)(((byte)(250)))), ((int)(((byte)(251))))); this.panelBottom.Controls.Add(this.lblTotalBrands); this.panelBottom.Controls.Add(this.lblSelectedId); this.panelBottom.Dock = System.Windows.Forms.DockStyle.Bottom; this.panelBottom.Location = new System.Drawing.Point(0, 530); this.panelBottom.Name = "panelBottom"; this.panelBottom.Size = new System.Drawing.Size(900, 40); this.panelBottom.TabIndex = 3;
            this.lblTotalBrands.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right))); this.lblTotalBrands.AutoSize = true; this.lblTotalBrands.Font = new System.Drawing.Font("Segoe UI", 9F); this.lblTotalBrands.Location = new System.Drawing.Point(780, 10); this.lblTotalBrands.Name = "lblTotalBrands"; this.lblTotalBrands.Size = new System.Drawing.Size(70, 20); this.lblTotalBrands.TabIndex = 1; this.lblTotalBrands.Text = "Toplam: 0";
            this.lblSelectedId.AutoSize = true; this.lblSelectedId.Font = new System.Drawing.Font("Segoe UI", 9F); this.lblSelectedId.Location = new System.Drawing.Point(20, 10); this.lblSelectedId.Name = "lblSelectedId"; this.lblSelectedId.Size = new System.Drawing.Size(76, 20); this.lblSelectedId.TabIndex = 0; this.lblSelectedId.Text = "Seçili ID: -";
            this.AutoScaleDimensions = new System.Drawing.SizeF(8F, 16F); this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font; this.BackColor = System.Drawing.Color.White; this.ClientSize = new System.Drawing.Size(900, 570);
            this.Controls.Add(this.panelBottom); this.Controls.Add(this.dgvBrands); this.Controls.Add(this.grpForm); this.Controls.Add(this.grpSearch);
            this.Font = new System.Drawing.Font("Microsoft Sans Serif", 7.8F); this.Name = "Brands"; this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen; this.Text = "Markalar"; this.Load += new System.EventHandler(this.Brands_Load);
            this.grpSearch.ResumeLayout(false); this.grpSearch.PerformLayout(); this.grpForm.ResumeLayout(false); this.grpForm.PerformLayout(); ((System.ComponentModel.ISupportInitialize)(this.dgvBrands)).EndInit(); this.panelBottom.ResumeLayout(false); this.panelBottom.PerformLayout(); this.ResumeLayout(false);
        }
        #endregion
        private System.Windows.Forms.GroupBox grpSearch; private System.Windows.Forms.Button btnRefresh; private System.Windows.Forms.Button btnSearch; private System.Windows.Forms.TextBox txtSearch; private System.Windows.Forms.Label lblSearch; private System.Windows.Forms.GroupBox grpForm; private System.Windows.Forms.Button btnDelete; private System.Windows.Forms.Button btnUpdate; private System.Windows.Forms.Button btnAdd; private System.Windows.Forms.TextBox txtBrandName; private System.Windows.Forms.Label lblBrandName; private System.Windows.Forms.DataGridView dgvBrands; private System.Windows.Forms.Panel panelBottom; private System.Windows.Forms.Label lblTotalBrands; private System.Windows.Forms.Label lblSelectedId;
    }
}
