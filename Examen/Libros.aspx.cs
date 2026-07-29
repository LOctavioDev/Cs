using Examen.DA;
using System;

namespace Examen
{
    public partial class Libros : System.Web.UI.Page
    {
        LibroDA libroDA = new LibroDA();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtFecha.Text = DateTime.Now.ToString("yyyy-MM-dd");
                BindCategorias();
                BindGrid();
            }
            litMensaje.Text = "";
        }

        private void BindGrid()
        {
            gvLibros.DataSource = libroDA.GetAll();
            gvLibros.DataBind();
        }

        private void BindCategorias()
        {
            ddlCategoria.DataSource = libroDA.GetCategorias();
            ddlCategoria.DataBind();
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {
                Libro l = new Libro()
                {
                    Id = Convert.ToInt32(hfId.Value),
                    Titulo = txtTitulo.Text.Trim(),
                    Autor = txtAutor.Text.Trim(),
                    Editorial = txtEditorial.Text.Trim(),
                    Idioma = txtIdioma.Text.Trim(),
                    FechaLanzamiento = Convert.ToDateTime(txtFecha.Text),
                    CategoriaId = Convert.ToInt32(ddlCategoria.SelectedValue)
                };

                if (l.Id == 0)
                {
                    libroDA.Insert(l);
                    MostrarMensaje("Libro registrado exitosamente.", "success");
                }
                else
                {
                    libroDA.Update(l);
                    MostrarMensaje("Libro actualizado exitosamente.", "success");
                }

                BindGrid();
                LimpiarCampos();
            }
            catch (Exception ex)
            {
                MostrarMensaje("Ocurrió un error: " + ex.Message, "danger");
            }
        }

        protected void gvLibros_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "Editar")
            {
                Libro l = libroDA.GetById(id);
                if (l != null)
                {
                    hfId.Value = l.Id.ToString();
                    txtTitulo.Text = l.Titulo;
                    txtAutor.Text = l.Autor;
                    txtEditorial.Text = l.Editorial;
                    txtIdioma.Text = l.Idioma;
                    txtFecha.Text = l.FechaLanzamiento.ToString("yyyy-MM-dd");
                    ddlCategoria.SelectedValue = l.CategoriaId.ToString();
                }
            }
            else if (e.CommandName == "Eliminar")
            {
                try
                {
                    libroDA.Delete(id);
                    BindGrid();
                    MostrarMensaje("Libro eliminado correctamente.", "warning");
                }
                catch (Exception ex)
                {
                    MostrarMensaje("Error al eliminar: " + ex.Message, "danger");
                }
            }
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            LimpiarCampos();
        }

        private void LimpiarCampos()
        {
            hfId.Value = "0";
            txtTitulo.Text = "";
            txtAutor.Text = "";
            txtIdioma.Text = "";
            txtEditorial.Text = "";
            txtFecha.Text = DateTime.Now.ToString("yyyy-MM-dd");
            ddlCategoria.SelectedIndex = 0;
        }

        private void MostrarMensaje(string mensaje, string tipoAlerta)
        {
            litMensaje.Text = $"<div class='alert alert-{tipoAlerta} alert-dismissible fade show mt-3' role='alert'>{mensaje}<button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button></div>";
        }
    }
}