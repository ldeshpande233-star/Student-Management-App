<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Students.aspx.cs" Inherits="StudentApplication.Students" MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        h2 {
            margin-bottom: 20px;
            color: #0056b3;
        }
        .action-buttons .btn {
            margin-right: 5px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Student List</h2>

    <div class="table-responsive">
        <asp:GridView ID="gvStudents" runat="server" 
            CssClass="table table-bordered table-striped table-hover"
            AutoGenerateColumns="False"
            DataKeyNames="StudentId"
            OnRowEditing="gvStudents_RowEditing"
            OnRowCancelingEdit="gvStudents_RowCancelingEdit"
            OnRowUpdating="gvStudents_RowUpdating"
            OnRowDeleting="gvStudents_RowDeleting"
            OnRowDataBound="gvStudents_RowDataBound">

            <Columns>
                
                <asp:TemplateField HeaderText="ID">
                    <ItemTemplate>
                        <%# Container.DataItemIndex + 1 %>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Unique ID">
                    <ItemTemplate><%# Eval("StudentUniqueId") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtStudentUniqueId" runat="server" CssClass="form-control" Text='<%# Bind("StudentUniqueId") %>' />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Full Name">
                    <ItemTemplate><%# Eval("FullName") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" Text='<%# Bind("FullName") %>' />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Date of Birth">
                    <ItemTemplate>
                        <%# Eval("DateOfBirth") != DBNull.Value ? String.Format("{0:yyyy-MM-dd}", Eval("DateOfBirth")) : "" %>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtDateOfBirth" runat="server" CssClass="form-control" Text='<%# Bind("DateOfBirth", "{0:yyyy-MM-dd}") %>' />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Gender">
                    <ItemTemplate><%# Eval("Gender") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="txtGender" runat="server" CssClass="form-select">
                            <asp:ListItem Text="Male" Value="Male" />
                            <asp:ListItem Text="Female" Value="Female" />
                            <asp:ListItem Text="Other" Value="Other" />
                        </asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Email">
                    <ItemTemplate><%# Eval("Email") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Text='<%# Bind("Email") %>' />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Phone">
                    <ItemTemplate><%# GetPhone(Eval("Phone")) %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" Text='<%# GetPhone(Eval("Phone")) %>' MaxLength="10" />
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Department">
                    <ItemTemplate><%# Eval("DepartmentName") %></ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-select"></asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <div class="action-buttons">
                            <asp:LinkButton ID="lnkEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-sm btn-primary"></asp:LinkButton>
                            <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="btn btn-sm btn-danger"></asp:LinkButton>
                        </div>
                    </ItemTemplate>
                    <EditItemTemplate>
                        <div class="action-buttons">
                            <asp:LinkButton ID="lnkUpdate" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-sm btn-success"></asp:LinkButton>
                            <asp:LinkButton ID="lnkCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-sm btn-secondary"></asp:LinkButton>
                        </div>
                    </EditItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
