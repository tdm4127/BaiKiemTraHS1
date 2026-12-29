<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemSach.aspx.cs" Inherits="QLBanSach.ThemSach" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <h2>THÊM SÁCH MỚI</h2>
    <hr />
    <div class="w-100">

        <div class="form-group">
            <label class="font-weight-bold">Tên sách</label>
            <asp:TextBox ID="txtTen" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTen" ErrorMessage="Nhập tên sách" CssClass="text-danger" Display="Dynamic" />
        </div>
        <div class="form-group">
            <label class="font-weight-bold">Đơn giá</label>
            <asp:TextBox ID="txtDonGia" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDonGia" ErrorMessage="Nhập đơn giá" CssClass="text-danger" Display="Dynamic" />
            <asp:RangeValidator runat="server" ControlToValidate="txtDonGia" Type="Integer" MinimumValue="0" MaximumValue="2000000000"
                ErrorMessage="Đơn giá phải là số nguyên không âm" CssClass="text-danger" Display="Dynamic" />
        </div>
        <div class="form-group">
            <label class="font-weight-bold">Chủ đề</label>
            <asp:DropDownList ID="ddlChuDe" runat="server" DataSourceID="dsChuDe" DataTextField="TenCD" DataValueField="MaCD" CssClass="form-control"></asp:DropDownList>
        </div>
        <div class="form-group">
            <label class="font-weight-bold">Ảnh bìa sách</label>
            <asp:FileUpload ID="FHinh" runat="server" CssClass="form-control-file" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="FHinh" ErrorMessage="Hãy chọn ảnh bìa" CssClass="text-danger" Display="Dynamic" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="FHinh" ValidationExpression=".*\.([jJ][pP][gG]|[jJ][pP][eE][gG]|[pP][nN][gG]|[gG][iI][fF])$"
                ErrorMessage="Ảnh bìa phải là file jpg, png hoặc gif" CssClass="text-danger" Display="Dynamic" />
        </div>
        <div class="form-group">
            <label class="font-weight-bold">Khuyến mãi</label>
            <asp:CheckBox ID="chkKhuyenMai" runat="server" Checked="true" CssClass="form-check" />
        </div>
        <asp:Button ID="btXuLy" runat="server" Text="Lưu" CssClass="btn btn-success" OnClick="btXuLy_Click" />
        <a href="QTSach.aspx" class="btn btn-secondary">Quay lại</a>

    </div>
    <br />
    <asp:SqlDataSource ID="dsChuDe" runat="server" ConnectionString="<%$ ConnectionStrings:MSSQL %>"
        SelectCommand="SELECT MaCD, TenCD FROM ChuDe">
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="dsSach" runat="server" ConnectionString="<%$ ConnectionStrings:MSSQL %>"
        InsertCommand="INSERT INTO Sach(TenSach, Dongia, MaCD, Hinh, KhuyenMai, NgayCapNhat)
                       VALUES(@TenSach, @Dongia, @MaCD, @Hinh, @KhuyenMai, GETDATE())">
        <InsertParameters>
            <asp:ControlParameter Name="TenSach" ControlID="txtTen" PropertyName="Text" />
            <asp:ControlParameter Name="Dongia" ControlID="txtDonGia" PropertyName="Text" Type="Int32" />
            <asp:ControlParameter Name="MaCD" ControlID="ddlChuDe" PropertyName="SelectedValue" Type="Int32" />
            <asp:ControlParameter Name="KhuyenMai" ControlID="chkKhuyenMai" PropertyName="Checked" Type="Boolean" />
            <asp:Parameter Name="Hinh" Type="String" />
        </InsertParameters>
    </asp:SqlDataSource>
</asp:Content>
