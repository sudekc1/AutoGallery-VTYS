namespace AutoGalleryTemiz
{
    partial class DmlAuditLog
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
            this.dgvAudit = new System.Windows.Forms.DataGridView();
            this.panelBottom = new System.Windows.Forms.Panel();
            this.lblTotal = new System.Windows.Forms.Label();
            this.lblInfo = new System.Windows.Forms.Label();
            this.grpSearch.SuspendLayout(); ((System.ComponentModel.ISupportInitialize)(this.dgvAudit)).BeginInit(); this.panelBottom.SuspendLayout(); this.SuspendLayout();
            this.grpSearch.Anchor = ((System.Windows.Forms.AnchorStyles)(((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.grpSearch.Controls.Add(this.btnRefresh); this.grpSearch.Controls.Add(this.btnSearch); this.grpSearch.Controls.Add(this.txtSearch); this.grpSearch.Controls.Add(this.lblSearch);
            this.grpSearch.Font = new System.Drawing.Font("Segoe UI", 9.5F); this.grpSearch.Location = new System.Drawing.Point(20, 20); this.grpSearch.Name = "grpSearch"; this.grpSearch.Size = new System.Drawing.Size(960, 65); this.grpSearch.TabIndex = 0; this.grpSearch.TabStop = false; this.grpSearch.Text = "Filtre";
            this.btnRefresh.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(107)))), ((int)(((byte)(114)))), ((int)(((byte)(128))))); this.btnRefresh.FlatAppearance.BorderSize = 0; this.btnRefresh.FlatStyle = System.Windows.Forms.FlatStyle.Flat; this.btnRefresh.ForeColor = System.Drawing.Color.White; this.btnRefresh.Location = new System.Drawing.Point(540, 24); this.btnRefresh.Name = "btnRefresh"; this.btnRefresh.Size = new System.Drawing.Size(100, 30); this.btnRefresh.TabIndex = 3; this.btnRefresh.Text = "Yenile"; this.btnRefresh.UseVisualStyleBackColor = false;
            this.btnSearch.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(59)))), ((int)(((byte)(130)))), ((int)(((byte)(246))))); this.btnSearch.FlatAppearance.BorderSize = 0; this.btnSearch.FlatStyle = System.Windows.Forms.FlatStyle.Flat; this.btnSearch.ForeColor = System.Drawing.Color.White; this.btnSearch.Location = new System.Drawing.Point(420, 24); this.btnSearch.Name = "btnSearch"; this.btnSearch.Size = new System.Drawing.Size(100, 30); this.btnSearch.TabIndex = 2; this.btnSearch.Text = "Filtrele"; this.btnSearch.UseVisualStyleBackColor = false;
            this.txtSearch.Location = new System.Drawing.Point(120, 26); this.txtSearch.Name = "txtSearch"; this.txtSearch.Size = new System.Drawing.Size(280, 29); this.txtSearch.TabIndex = 1;
            this.lblSearch.AutoSize = true; this.lblSearch.Location = new System.Drawing.Point(20, 29); this.lblSearch.Name = "lblSearch"; this.lblSearch.Size = new System.Drawing.Size(92, 21); this.lblSearch.TabIndex = 0; this.lblSearch.Text = "Tablo/İşlem:";
            this.dgvAudit.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) | System.Windows.Forms.AnchorStyles.Left) | System.Windows.Forms.AnchorStyles.Right)));
            this.dgvAudit.AutoSizeColumnsMode = System.Windows.Forms.DataGridViewAutoSizeColumnsMode.Fill; this.dgvAudit.BackgroundColor = System.Drawing.Color.White; this.dgvAudit.BorderStyle = System.Windows.Forms.BorderStyle.None; this.dgvAudit.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize; this.dgvAudit.Location = new System.Drawing.Point(20, 100); this.dgvAudit.MultiSelect = false; this.dgvAudit.Name = "dgvAudit"; this.dgvAudit.ReadOnly = true; this.dgvAudit.RowHeadersVisible = false; this.dgvAudit.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect; this.dgvAudit.Size = new System.Drawing.Size(960, 440); this.dgvAudit.TabIndex = 1;
            this.panelBottom.BackColor = System.Drawing.Color.FromArgb(((int)(((byte)(249)))), ((int)(((byte)(250)))), ((int)(((byte)(251))))); this.panelBottom.Controls.Add(this.lblTotal); this.panelBottom.Controls.Add(this.lblInfo); this.panelBottom.Dock = System.Windows.Forms.DockStyle.Bottom; this.panelBottom.Location = new System.Drawing.Point(0, 555); this.panelBottom.Name = "panelBottom"; this.panelBottom.Size = new System.Drawing.Size(1000, 40); this.panelBottom.TabIndex = 2;
            this.lblTotal.Anchor = ((System.Windows.Forms.AnchorStyles)((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Right))); this.lblTotal.AutoSize = true; this.lblTotal.Font = new System.Drawing.Font("Segoe UI", 9F); this.lblTotal.Location = new System.Drawing.Point(880, 10); this.lblTotal.Name = "lblTotal"; this.lblTotal.Size = new System.Drawing.Size(70, 20); this.lblTotal.TabIndex = 1; this.lblTotal.Text = "Toplam: 0";
            this.lblInfo.AutoSize = true; this.lblInfo.Font = new System.Drawing.Font("Segoe UI", 9F); this.lblInfo.ForeColor = System.Drawing.Color.FromArgb(((int)(((byte)(107)))), ((int)(((byte)(114)))), ((int)(((byte)(128))))); this.lblInfo.Location = new System.Drawing.Point(20, 10); this.lblInfo.Name = "lblInfo"; this.lblInfo.Size = new System.Drawing.Size(301, 20); this.lblInfo.TabIndex = 0; this.lblInfo.Text = "Trigger ile otomatik tutulan işlem kayıtları (salt okunur)";
            this.AutoScaleDimensions = new System.Drawing.SizeF(8F, 16F); this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font; this.BackColor = System.Drawing.Color.White; this.ClientSize = new System.Drawing.Size(1000, 595);
            this.Controls.Add(this.panelBottom); this.Controls.Add(this.dgvAudit); this.Controls.Add(this.grpSearch);
            this.Font = new System.Drawing.Font("Microsoft Sans Serif", 7.8F); this.Name = "DmlAuditLog"; this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen; this.Text = "Denetim Kayıtları"; this.Load += new System.EventHandler(this.DmlAuditLog_Load);
            this.grpSearch.ResumeLayout(false); this.grpSearch.PerformLayout(); ((System.ComponentModel.ISupportInitialize)(this.dgvAudit)).EndInit(); this.panelBottom.ResumeLayout(false); this.panelBottom.PerformLayout(); this.ResumeLayout(false);
        }
        #endregion
        private System.Windows.Forms.GroupBox grpSearch; private System.Windows.Forms.Button btnRefresh; private System.Windows.Forms.Button btnSearch; private System.Windows.Forms.TextBox txtSearch; private System.Windows.Forms.Label lblSearch; private System.Windows.Forms.DataGridView dgvAudit; private System.Windows.Forms.Panel panelBottom; private System.Windows.Forms.Label lblTotal; private System.Windows.Forms.Label lblInfo;
    }
}
