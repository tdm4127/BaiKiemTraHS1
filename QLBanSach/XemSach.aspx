<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="XemSach.aspx.cs" Inherits="QLBanSach.XemSach" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <h3>Trang xem sách</h3>
    <hr />
    <div class="alert alert-info">
         <div class="form-inline justify-content-center">
              <label class="font-weight-bold">Chủ đề</label>
             <asp:DropDownList ID="ddlChuDe" CssClass="form-control ml-2" runat="server" AutoPostBack="True" DataSourceID="dsChuDe" DataTextField="TenCD" DataValueField="MaCD"></asp:DropDownList>
         </div>
    </div>

   
    <div class="row mt-2">
        <asp:Repeater ID="rptSach" runat="server" DataSourceID="dsSach">
            <ItemTemplate>
                <div class="col-md-4">
                    <div class="card mb-2">
                        <div class="card-header">
                            <img class="img-fluid" src='<%# "Bia_sach/" + HttpUtility.UrlPathEncode(Eval("Hinh").ToString()) %>' alt="Bìa sách" />
                        </div>
                        <div class="card-body">
                            Tên sách: <span class="font-weight-bold"><%#: Eval("TenSach") %></span>
                            <br />
                            Giá bán: <span class="price"><%# Eval("Dongia", "{0:N0}") %> VNĐ</span>
                        </div>
                        <div class="card-footer text-center">
                            <a href="#" class="btn btn-success mr-3">Xem chi tiết</a>
                            <a href="#" class="btn btn-info">Đặt mua</a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <asp:SqlDataSource ID="dsChuDe" runat="server" ConnectionString="<%$ ConnectionStrings:MSSQL %>"
        SelectCommand="SELECT MaCD, TenCD FROM ChuDe">
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="dsSach" runat="server" ConnectionString="<%$ ConnectionStrings:MSSQL %>"
        SelectCommand="SELECT * FROM Sach WHERE MaCD=@MaCD ORDER BY MaSach">
        <SelectParameters>
            <asp:ControlParameter Name="MaCD" ControlID="ddlChuDe" PropertyName="SelectedValue" Type="Int32" />
        </SelectParameters>
    </asp:SqlDataSource>

</asp:Content>
