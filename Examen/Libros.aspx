<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Libros.aspx.cs" Inherits="Examen.Libros" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Gestión de Libros</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <h2>Gestion de Libros</h2>

            <asp:Literal ID="litMensaje" runat="server"></asp:Literal>

            <asp:HiddenField ID="hfId" runat="server" Value="0" />

            <div class="row mb-3">
                <div class="col-md-4">
                    <label>Título</label>
                    <asp:TextBox ID="txtTitulo" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ControlToValidate="txtTitulo" runat="server" ErrorMessage="* Requerido" CssClass="text-danger" Display="Dynamic" />
                </div>

                <div class="col-md-4">
                    <label>Autor</label>
                    <asp:TextBox ID="txtAutor" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ControlToValidate="txtAutor" runat="server" ErrorMessage="* Requerido" CssClass="text-danger" Display="Dynamic" />
                </div>

                <div class="col-md-4">
                    <label>Editorial</label>
                    <asp:TextBox ID="txtEditorial" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ControlToValidate="txtEditorial" runat="server" ErrorMessage="* Requerido" CssClass="text-danger" Display="Dynamic" />
                </div>

                <div class="col-md-4 mt-2">
                    <label>Idioma</label>
                    <asp:TextBox ID="txtIdioma" runat="server" CssClass="form-control" />
                    <asp:RequiredFieldValidator ControlToValidate="txtIdioma" runat="server" ErrorMessage="* Requerido" CssClass="text-danger" Display="Dynamic" />
                </div>

                <div class="col-md-4 mt-2">
                    <label>Categoría</label>
                    <asp:DropDownList ID="ddlCategoria" runat="server" CssClass="form-select" DataTextField="Nombre" DataValueField="Id" AppendDataBoundItems="true">
                        <asp:ListItem Text="Seleccione." Value="" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ControlToValidate="ddlCategoria" runat="server" ErrorMessage="* Requerido" CssClass="text-danger" Display="Dynamic" />
                </div>

                <div class="col-md-4 mt-2">
                    <label>Fecha de Lanzamiento</label>
                    <asp:TextBox ID="txtFecha" runat="server" CssClass="form-control" TextMode="Date" />
                    <asp:RequiredFieldValidator ControlToValidate="txtFecha" runat="server" ErrorMessage="* Requerido" CssClass="text-danger" Display="Dynamic" />
                </div>

                <div class="col-12 mt-3">
                    <asp:Button ID="btnGuardar" Text="Guardar" runat="server" CssClass="btn btn-primary" OnClick="btnGuardar_Click" />
                    <asp:Button ID="btnLimpiar" Text="Limpiar" runat="server" CssClass="btn btn-secondary ms-2" OnClick="btnLimpiar_Click" CausesValidation="false" />
                </div>
            </div>

            <asp:GridView ID="gvLibros" CssClass="table table-striped table-hover mt-4" runat="server"
                AutoGenerateColumns="false" DataKeyNames="Id" OnRowCommand="gvLibros_RowCommand">
                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" />
                    <asp:BoundField DataField="Titulo" HeaderText="Título" />
                    <asp:BoundField DataField="Autor" HeaderText="Autor" />
                    <asp:BoundField DataField="Editorial" HeaderText="Editorial" />
                    <asp:BoundField DataField="Idioma" HeaderText="Idioma" />
                    <asp:BoundField DataField="fecha_lanzamiento" HeaderText="Fecha" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="CategoriaNombre" HeaderText="Categoría" />
                    <asp:TemplateField HeaderText="Acciones">
                        <ItemTemplate>
                            <asp:Button runat="server" Text="Editar" CssClass="btn btn-warning btn-sm"
                                CommandName="Editar" CommandArgument='<%#Eval("Id") %>' CausesValidation="false" />
                            <asp:Button runat="server" Text="Eliminar" CssClass="btn btn-danger btn-sm"
                                CommandName="Eliminar" CommandArgument='<%#Eval("Id") %>' CausesValidation="false"
                                OnClientClick="return confirm('Esta seguro de eliminar este registro?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
