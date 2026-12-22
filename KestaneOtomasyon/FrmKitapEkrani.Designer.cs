namespace KestaneOtomasyon
{
    partial class FrmKitapEkrani
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.label1 = new System.Windows.Forms.Label();
            this.btnAnaMenuyeDon = new System.Windows.Forms.Button();
            this.txtKitapAdi = new System.Windows.Forms.Label();
            this.textBox1 = new System.Windows.Forms.TextBox();
            this.label3 = new System.Windows.Forms.Label();
            this.txtYazarID = new System.Windows.Forms.Label();
            this.textBox2 = new System.Windows.Forms.TextBox();
            this.txtKategoriID = new System.Windows.Forms.Label();
            this.textBox3 = new System.Windows.Forms.TextBox();
            this.txtYayineviID = new System.Windows.Forms.Label();
            this.textBox4 = new System.Windows.Forms.TextBox();
            this.txtISBN = new System.Windows.Forms.Label();
            this.textBox5 = new System.Windows.Forms.TextBox();
            this.txtSayfaSayisi = new System.Windows.Forms.Label();
            this.textBox6 = new System.Windows.Forms.TextBox();
            this.txtYayinYili = new System.Windows.Forms.Label();
            this.textBox7 = new System.Windows.Forms.TextBox();
            this.dgvKitaplar = new System.Windows.Forms.DataGridView();
            this.btnKitapEkle = new System.Windows.Forms.Button();
            this.btnKitapGuncelle = new System.Windows.Forms.Button();
            this.btnKitapSil = new System.Windows.Forms.Button();
            this.btnKitaplariListele = new System.Windows.Forms.Button();
            ((System.ComponentModel.ISupportInitialize)(this.dgvKitaplar)).BeginInit();
            this.SuspendLayout();
            // 
            // label1
            // 
            this.label1.AutoSize = true;
            this.label1.Location = new System.Drawing.Point(221, 25);
            this.label1.Name = "label1";
            this.label1.Size = new System.Drawing.Size(97, 13);
            this.label1.TabIndex = 0;
            this.label1.Text = "KİTAP İŞLEMLERİ";
            // 
            // btnAnaMenuyeDon
            // 
            this.btnAnaMenuyeDon.Location = new System.Drawing.Point(60, 350);
            this.btnAnaMenuyeDon.Name = "btnAnaMenuyeDon";
            this.btnAnaMenuyeDon.Size = new System.Drawing.Size(114, 23);
            this.btnAnaMenuyeDon.TabIndex = 1;
            this.btnAnaMenuyeDon.Text = "Ana Menüye Dön";
            this.btnAnaMenuyeDon.UseVisualStyleBackColor = true;
            // 
            // txtKitapAdi
            // 
            this.txtKitapAdi.AutoSize = true;
            this.txtKitapAdi.Location = new System.Drawing.Point(33, 86);
            this.txtKitapAdi.Name = "txtKitapAdi";
            this.txtKitapAdi.Size = new System.Drawing.Size(55, 13);
            this.txtKitapAdi.TabIndex = 2;
            this.txtKitapAdi.Text = "Kitap Adı :";
            // 
            // textBox1
            // 
            this.textBox1.Location = new System.Drawing.Point(106, 116);
            this.textBox1.Name = "textBox1";
            this.textBox1.Size = new System.Drawing.Size(100, 20);
            this.textBox1.TabIndex = 3;
            // 
            // label3
            // 
            this.label3.AutoSize = true;
            this.label3.Location = new System.Drawing.Point(0, 0);
            this.label3.Name = "label3";
            this.label3.Size = new System.Drawing.Size(35, 13);
            this.label3.TabIndex = 4;
            this.label3.Text = "label3";
            // 
            // txtYazarID
            // 
            this.txtYazarID.AutoSize = true;
            this.txtYazarID.Location = new System.Drawing.Point(34, 121);
            this.txtYazarID.Name = "txtYazarID";
            this.txtYazarID.Size = new System.Drawing.Size(54, 13);
            this.txtYazarID.TabIndex = 5;
            this.txtYazarID.Text = "Yazar ID :";
            // 
            // textBox2
            // 
            this.textBox2.Location = new System.Drawing.Point(106, 151);
            this.textBox2.Name = "textBox2";
            this.textBox2.Size = new System.Drawing.Size(100, 20);
            this.textBox2.TabIndex = 6;
            // 
            // txtKategoriID
            // 
            this.txtKategoriID.AutoSize = true;
            this.txtKategoriID.Location = new System.Drawing.Point(34, 154);
            this.txtKategoriID.Name = "txtKategoriID";
            this.txtKategoriID.Size = new System.Drawing.Size(66, 13);
            this.txtKategoriID.TabIndex = 7;
            this.txtKategoriID.Text = "Kategori ID :";
            // 
            // textBox3
            // 
            this.textBox3.Location = new System.Drawing.Point(106, 187);
            this.textBox3.Name = "textBox3";
            this.textBox3.Size = new System.Drawing.Size(100, 20);
            this.textBox3.TabIndex = 8;
            // 
            // txtYayineviID
            // 
            this.txtYayineviID.AutoSize = true;
            this.txtYayineviID.Location = new System.Drawing.Point(33, 187);
            this.txtYayineviID.Name = "txtYayineviID";
            this.txtYayineviID.Size = new System.Drawing.Size(67, 13);
            this.txtYayineviID.TabIndex = 9;
            this.txtYayineviID.Text = "Yayınevi ID :";
            // 
            // textBox4
            // 
            this.textBox4.Location = new System.Drawing.Point(106, 86);
            this.textBox4.Name = "textBox4";
            this.textBox4.Size = new System.Drawing.Size(100, 20);
            this.textBox4.TabIndex = 10;
            // 
            // txtISBN
            // 
            this.txtISBN.AutoSize = true;
            this.txtISBN.Location = new System.Drawing.Point(34, 222);
            this.txtISBN.Name = "txtISBN";
            this.txtISBN.Size = new System.Drawing.Size(38, 13);
            this.txtISBN.TabIndex = 11;
            this.txtISBN.Text = "ISBN :";
            // 
            // textBox5
            // 
            this.textBox5.Location = new System.Drawing.Point(106, 219);
            this.textBox5.Name = "textBox5";
            this.textBox5.Size = new System.Drawing.Size(100, 20);
            this.textBox5.TabIndex = 12;
            // 
            // txtSayfaSayisi
            // 
            this.txtSayfaSayisi.AutoSize = true;
            this.txtSayfaSayisi.Location = new System.Drawing.Point(33, 255);
            this.txtSayfaSayisi.Name = "txtSayfaSayisi";
            this.txtSayfaSayisi.Size = new System.Drawing.Size(70, 13);
            this.txtSayfaSayisi.TabIndex = 13;
            this.txtSayfaSayisi.Text = "Sayfa Sayısı :";
            // 
            // textBox6
            // 
            this.textBox6.Location = new System.Drawing.Point(106, 252);
            this.textBox6.Name = "textBox6";
            this.textBox6.Size = new System.Drawing.Size(100, 20);
            this.textBox6.TabIndex = 14;
            // 
            // txtYayinYili
            // 
            this.txtYayinYili.AutoSize = true;
            this.txtYayinYili.Location = new System.Drawing.Point(34, 288);
            this.txtYayinYili.Name = "txtYayinYili";
            this.txtYayinYili.Size = new System.Drawing.Size(55, 13);
            this.txtYayinYili.TabIndex = 15;
            this.txtYayinYili.Text = "Yayın Yılı :";
            // 
            // textBox7
            // 
            this.textBox7.Location = new System.Drawing.Point(106, 285);
            this.textBox7.Name = "textBox7";
            this.textBox7.Size = new System.Drawing.Size(100, 20);
            this.textBox7.TabIndex = 16;
            // 
            // dgvKitaplar
            // 
            this.dgvKitaplar.ColumnHeadersHeightSizeMode = System.Windows.Forms.DataGridViewColumnHeadersHeightSizeMode.AutoSize;
            this.dgvKitaplar.Location = new System.Drawing.Point(253, 86);
            this.dgvKitaplar.Name = "dgvKitaplar";
            this.dgvKitaplar.Size = new System.Drawing.Size(240, 286);
            this.dgvKitaplar.TabIndex = 17;
            // 
            // btnKitapEkle
            // 
            this.btnKitapEkle.Location = new System.Drawing.Point(282, 111);
            this.btnKitapEkle.Name = "btnKitapEkle";
            this.btnKitapEkle.Size = new System.Drawing.Size(85, 23);
            this.btnKitapEkle.TabIndex = 18;
            this.btnKitapEkle.Text = "Kitap Ekle";
            this.btnKitapEkle.UseVisualStyleBackColor = true;
            // 
            // btnKitapGuncelle
            // 
            this.btnKitapGuncelle.Location = new System.Drawing.Point(382, 111);
            this.btnKitapGuncelle.Name = "btnKitapGuncelle";
            this.btnKitapGuncelle.Size = new System.Drawing.Size(85, 23);
            this.btnKitapGuncelle.TabIndex = 19;
            this.btnKitapGuncelle.Text = "Kitap Güncelle";
            this.btnKitapGuncelle.UseVisualStyleBackColor = true;
            // 
            // btnKitapSil
            // 
            this.btnKitapSil.Location = new System.Drawing.Point(282, 154);
            this.btnKitapSil.Name = "btnKitapSil";
            this.btnKitapSil.Size = new System.Drawing.Size(85, 23);
            this.btnKitapSil.TabIndex = 20;
            this.btnKitapSil.Text = "Kitap Sil";
            this.btnKitapSil.UseVisualStyleBackColor = true;
            // 
            // btnKitaplariListele
            // 
            this.btnKitaplariListele.Location = new System.Drawing.Point(382, 154);
            this.btnKitaplariListele.Name = "btnKitaplariListele";
            this.btnKitaplariListele.Size = new System.Drawing.Size(85, 23);
            this.btnKitaplariListele.TabIndex = 21;
            this.btnKitaplariListele.Text = "Kitapları Listele";
            this.btnKitaplariListele.UseVisualStyleBackColor = true;
            // 
            // FrmKitapEkrani
            // 
            this.AutoScaleDimensions = new System.Drawing.SizeF(6F, 13F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(800, 450);
            this.Controls.Add(this.btnKitaplariListele);
            this.Controls.Add(this.btnKitapSil);
            this.Controls.Add(this.btnKitapGuncelle);
            this.Controls.Add(this.btnKitapEkle);
            this.Controls.Add(this.dgvKitaplar);
            this.Controls.Add(this.textBox7);
            this.Controls.Add(this.txtYayinYili);
            this.Controls.Add(this.textBox6);
            this.Controls.Add(this.txtSayfaSayisi);
            this.Controls.Add(this.textBox5);
            this.Controls.Add(this.txtISBN);
            this.Controls.Add(this.textBox4);
            this.Controls.Add(this.txtYayineviID);
            this.Controls.Add(this.textBox3);
            this.Controls.Add(this.txtKategoriID);
            this.Controls.Add(this.textBox2);
            this.Controls.Add(this.txtYazarID);
            this.Controls.Add(this.label3);
            this.Controls.Add(this.textBox1);
            this.Controls.Add(this.txtKitapAdi);
            this.Controls.Add(this.btnAnaMenuyeDon);
            this.Controls.Add(this.label1);
            this.Name = "FrmKitapEkrani";
            this.Text = "Form2";
            this.Load += new System.EventHandler(this.FrmKitapEkrani_Load);
            ((System.ComponentModel.ISupportInitialize)(this.dgvKitaplar)).EndInit();
            this.ResumeLayout(false);
            this.PerformLayout();

        }

        #endregion

        private System.Windows.Forms.Label label1;
        private System.Windows.Forms.Button btnAnaMenuyeDon;
        private System.Windows.Forms.Label txtKitapAdi;
        private System.Windows.Forms.TextBox textBox1;
        private System.Windows.Forms.Label label3;
        private System.Windows.Forms.Label txtYazarID;
        private System.Windows.Forms.TextBox textBox2;
        private System.Windows.Forms.Label txtKategoriID;
        private System.Windows.Forms.TextBox textBox3;
        private System.Windows.Forms.Label txtYayineviID;
        private System.Windows.Forms.TextBox textBox4;
        private System.Windows.Forms.Label txtISBN;
        private System.Windows.Forms.TextBox textBox5;
        private System.Windows.Forms.Label txtSayfaSayisi;
        private System.Windows.Forms.TextBox textBox6;
        private System.Windows.Forms.Label txtYayinYili;
        private System.Windows.Forms.TextBox textBox7;
        private System.Windows.Forms.DataGridView dgvKitaplar;
        private System.Windows.Forms.Button btnKitapEkle;
        private System.Windows.Forms.Button btnKitapGuncelle;
        private System.Windows.Forms.Button btnKitapSil;
        private System.Windows.Forms.Button btnKitaplariListele;
    }
}