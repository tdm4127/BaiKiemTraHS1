<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTSach.aspx.cs" Inherits="QLBanSach.QTSach" %>
<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
     <h2>TRANG QUẢN TRỊ SÁCH</h2>
     <hr />   
     <div class="row mb-2">
         <div class="col-md-6">
              <div class="form-inline">
                   Tựa sách <asp:TextBox ID="txtTen" runat="server" placeholder="Nhập tựa sách cần tìm" CssClass="form-control ml-2" Width="300"></asp:TextBox>
                  <asp:Button ID="btTraCuu" runat="server" Text="Tra cứu" CssClass="btn btn-info ml-2" OnClick="btTraCuu_Click" />                 
              </div>
         </div>
        <div class="col-md-6 text-right">
             <a href="ThemSach.aspx" class="btn btn-success">Thêm sách mới</a>
        </div>
    </div>

    <asp:SqlDataSource ID="dsSach" runat="server" ConnectionString="<%$ ConnectionStrings:MSSQL %>"
        SelectCommand="SELECT MaSach, TenSach, ISNULL(Dongia, 0) AS Dongia, Hinh, ISNULL(KhuyenMai, 0) AS KhuyenMai
                       FROM Sach WHERE TenSach LIKE N'%' + @TenSach + N'%' ORDER BY MaSach"
        UpdateCommand="UPDATE Sach SET TenSach=@TenSach, Dongia=@Dongia, KhuyenMai=@KhuyenMai, NgayCapNhat=GETDATE() WHERE MaSach=@MaSach"
        DeleteCommand="DELETE FROM Sach WHERE MaSach=@MaSach">
        <SelectParameters>
            <asp:ControlParameter Name="TenSach" ControlID="txtTen" PropertyName="Text" ConvertEmptyStringToNull="false" />
        </SelectParameters>
        <UpdateParameters>
            <asp:Parameter Name="TenSach" Type="String" />
            <asp:Parameter Name="Dongia" Type="Int32" />
            <asp:Parameter Name="KhuyenMai" Type="Boolean" />
            <asp:Parameter Name="MaSach" Type="Int32" />
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="MaSach" Type="Int32" />
        </DeleteParameters>
    </asp:SqlDataSource>

    <asp:GridView ID="gvSach" runat="server" DataSourceID="dsSach" AutoGenerateColumns="False" DataKeyNames="MaSach"
        CssClass="table table-bordered table-hover" AllowPaging="True" PageSize="5"
        EmptyDataText="Không tìm thấy sách nào.">
        <Columns>
            <asp:TemplateField HeaderText="Ảnh bìa">
                <ItemTemplate>
                    <img src='<%# "Bia_sach/" + HttpUtility.UrlPathEncode(Eval("Hinh").ToString()) %>' width="60" alt="Bìa sách" />
                </ItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Tựa sách">
                <ItemTemplate><%#: Eval("TenSach") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtSuaTen" runat="server" CssClass="form-control" MaxLength="255" Text='<%# Bind("TenSach") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtSuaTen" ValidationGroup="sua"
                        ErrorMessage="Nhập tựa sách" CssClass="text-danger" Display="Dynamic" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Đơn giá">
                <ItemTemplate><%# Eval("Dongia", "{0:N0}") %></ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtSuaGia" runat="server" CssClass="form-control" Text='<%# Bind("Dongia") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator runat="server" ControlToValidate="txtSuaGia" ValidationGroup="sua"
                        ErrorMessage="Nhập đơn giá" CssClass="text-danger" Display="Dynamic" />
                    <asp:RangeValidator runat="server" ControlToValidate="txtSuaGia" ValidationGroup="sua"
                        Type="Integer" MinimumValue="0" MaximumValue="2000000000"
                        ErrorMessage="Đơn giá phải là số nguyên không âm" CssClass="text-danger" Display="Dynamic" />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Khuyến mãi">
                <ItemTemplate>
                    <asp:CheckBox runat="server" Checked='<%# Eval("KhuyenMai") %>' Enabled="false" />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:CheckBox ID="chkSuaKM" runat="server" Checked='<%# Bind("KhuyenMai") %>' />
                </EditItemTemplate>
            </asp:TemplateField>
            <asp:TemplateField HeaderText="Thao tác">
                <ItemTemplate>
                    <asp:Button runat="server" CommandName="Edit" Text="Sửa" CssClass="btn btn-sm btn-warning" />
                    <asp:Button runat="server" CommandName="Delete" Text="Xóa" CssClass="btn btn-sm btn-danger"
                        OnClientClick="return confirm('Bạn chắc chắn muốn xóa sách này?');" />
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:Button runat="server" CommandName="Update" ValidationGroup="sua" Text="Lưu" CssClass="btn btn-sm btn-success" />
                    <asp:Button runat="server" CommandName="Cancel" Text="Hủy" CssClass="btn btn-sm btn-secondary" />
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</asp:Content>
