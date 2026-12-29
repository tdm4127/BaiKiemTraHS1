using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QLBanSach
{
    public partial class ThemSach : System.Web.UI.Page
    {
        protected void btXuLy_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            //luu anh bia vao thu muc Bia_sach (ten moi de khong trung)
            string tenHinh = Guid.NewGuid().ToString("N") + Path.GetExtension(FHinh.FileName);
            FHinh.SaveAs(Server.MapPath("~/Bia_sach/" + tenHinh));

            dsSach.InsertParameters["Hinh"].DefaultValue = tenHinh;
            dsSach.Insert();
            Response.Redirect("QTSach.aspx");
        }
    }
}
