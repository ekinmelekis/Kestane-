using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Data.SqlClient;
using System.Runtime.CompilerServices;
using System.Data.SqlClient;
namespace KestaneOtomasyon
{
    public partial class Form1 : Form
    {
        string connectionString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=Kestane;Integrated Security=True";
        public Form1()
        {
            InitializeComponent();
            this.Text = "Kestane - Kitap İşlemleri";
        }
        

        private void button4_Click(object sender, EventArgs e)
        {
            string connectionString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=Kestane;Integrated Security=True;";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();

                SqlCommand command = new SqlCommand("usp_deletebook", connection);
                command.CommandType = CommandType.StoredProcedure;

                command.Parameters.AddWithValue("@BookID", int.Parse(txtBookID.Text));

                command.ExecuteNonQuery();

                MessageBox.Show("Kitap başarıyla silindi!");
            }
        }

        private void button1_Click(object sender, EventArgs e)
        {
            string connectionString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=Kestane;Integrated Security=True;";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();

                SqlCommand command = new SqlCommand("usp_getallbooks", connection);
                command.CommandType = CommandType.StoredProcedure;

                SqlDataAdapter adapter = new SqlDataAdapter(command);
                DataTable table = new DataTable();
                adapter.Fill(table);

                dataGridView1.DataSource = table;
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            using (SqlConnection baglanti = new SqlConnection(
    @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=Kestane;Integrated Security=True;"))
            {
                try
                {
                    baglanti.Open();

                    using (SqlCommand komut = new SqlCommand("usp_insertbook", baglanti))
                    {
                        komut.CommandType = CommandType.StoredProcedure;

                        komut.Parameters.AddWithValue("@Title", txtTitle.Text);
                        komut.Parameters.AddWithValue("@ISBN", DBNull.Value);
                        komut.Parameters.AddWithValue("@PublicationYear", DBNull.Value);
                        komut.Parameters.AddWithValue("@PageCount", DBNull.Value);

                        if (string.IsNullOrWhiteSpace(txtCategoryID.Text))
                            komut.Parameters.AddWithValue("@CategoryID", DBNull.Value);
                        else
                            komut.Parameters.AddWithValue("@CategoryID", int.Parse(txtCategoryID.Text));

                        if (string.IsNullOrWhiteSpace(txtPublisherID.Text))
                            komut.Parameters.AddWithValue("@PublisherID", DBNull.Value);
                        else
                            komut.Parameters.AddWithValue("@PublisherID", int.Parse(txtPublisherID.Text));

                        komut.ExecuteNonQuery();

                        MessageBox.Show("Kitap başarıyla eklendi!");
                    }
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Hata: " + ex.Message);
                }
            }
        }

        private void button3_Click(object sender, EventArgs e)
        {
            string connectionString = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=Kestane;Integrated Security=True;";

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();

                SqlCommand command = new SqlCommand("usp_updatebook", connection);
                command.CommandType = CommandType.StoredProcedure;

                using (SqlCommand komut = new SqlCommand("usp_updatebook", connection))
                {
                    komut.CommandType = CommandType.StoredProcedure;

                    komut.Parameters.AddWithValue("@BookID", int.Parse(txtBookID.Text));
                    komut.Parameters.AddWithValue("@Title", txtTitle.Text);
                    komut.Parameters.AddWithValue("@ISBN", DBNull.Value);
                    komut.Parameters.AddWithValue("@PublicationYear", DBNull.Value);
                    komut.Parameters.AddWithValue("@PageCount", DBNull.Value);
                    komut.Parameters.AddWithValue("@PublisherID", int.Parse(txtPublisherID.Text));
                    komut.Parameters.AddWithValue("@CategoryID", int.Parse(txtCategoryID.Text));

                    komut.ExecuteNonQuery();

                    MessageBox.Show("Kitap başarıyla güncellendi!");
                }
                    }
        }

        private void label5_Click(object sender, EventArgs e)
        {

        }

        private void button5_Click(object sender, EventArgs e)
        {
            FrmKitapEkrani kitap = new FrmKitapEkrani();
            kitap.ShowDialog();
        }
    }
}
