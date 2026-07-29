using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Examen.DA
{
    public class Libro
    {
        public int Id { get; set; }
        public string Titulo { get; set; }
        public string Autor { get; set; }
        public string Editorial { get; set; }
        public string Idioma { get; set; }
        public DateTime FechaLanzamiento { get; set; }
        public int CategoriaId { get; set; }
    }

    public class LibroDA
    {
        private string connection = ConfigurationManager.ConnectionStrings["examen"].ConnectionString;

        public void Insert(Libro l)
        {
            using (SqlConnection con = new SqlConnection(connection))
            using (SqlCommand cmd = new SqlCommand("sp_Libro_Create", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Titulo", l.Titulo);
                cmd.Parameters.AddWithValue("@Autor", l.Autor);
                cmd.Parameters.AddWithValue("@Editorial", l.Editorial);
                cmd.Parameters.AddWithValue("@Idioma", l.Idioma);
                cmd.Parameters.AddWithValue("@Fecha_lanzamiento", l.FechaLanzamiento);
                cmd.Parameters.AddWithValue("@CategoriaId", l.CategoriaId);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public DataTable GetAll()
        {
            DataTable dt = new DataTable();
            using (SqlConnection con = new SqlConnection(connection))
            using (SqlCommand cmd = new SqlCommand("sp_Libro_GetAll", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }
            return dt;
        }

        public Libro GetById(int id)
        {
            Libro l = null;
            using (SqlConnection conn = new SqlConnection(connection))
            using (SqlCommand cmd = new SqlCommand("sp_Libro_GetById", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Id", id);
                conn.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        l = new Libro()
                        {
                            Id = Convert.ToInt32(reader["Id"]),
                            Titulo = reader["Titulo"].ToString(),
                            Autor = reader["Autor"].ToString(),
                            Editorial = reader["Editorial"].ToString(),
                            Idioma = reader["Idioma"].ToString(),
                            FechaLanzamiento = Convert.ToDateTime(reader["Fecha_lanzamiento"]),
                            CategoriaId = Convert.ToInt32(reader["CategoriaId"])
                        };
                    }
                }
            }
            return l;
        }

        public void Update(Libro l)
        {
            using (SqlConnection conn = new SqlConnection(connection))
            using (SqlCommand cmd = new SqlCommand("sp_Libros_Update", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Id", l.Id);
                cmd.Parameters.AddWithValue("@Titulo", l.Titulo);
                cmd.Parameters.AddWithValue("@Autor", l.Autor);
                cmd.Parameters.AddWithValue("@Editorial", l.Editorial);
                cmd.Parameters.AddWithValue("@Idioma", l.Idioma);
                cmd.Parameters.AddWithValue("@Fecha_lanzamiento", l.FechaLanzamiento);
                cmd.Parameters.AddWithValue("@CategoriaId", l.CategoriaId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public void Delete(int id)
        {
            using (SqlConnection conn = new SqlConnection(connection))
            using (SqlCommand cmd = new SqlCommand("sp_Libros_Delete", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.AddWithValue("@Id", id);
                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public DataTable GetCategorias()
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = new SqlConnection(connection))
            using (SqlCommand cmd = new SqlCommand("sp_Categorias_GetAll", conn))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }
            return dt;
        }
    }
}