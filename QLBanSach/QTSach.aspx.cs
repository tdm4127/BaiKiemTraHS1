using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QLBanSach
{
    public partial class QTSach : System.Web.UI.Page
    {
        //Sua, Xoa, Luu, Huy, phan trang: GridView va SqlDataSource tu xu ly
        protected void btTraCuu_Click(object sender, EventArgs e)
        {
            gvSach.PageIndex = 0;
            gvSach.EditIndex = -1;
        }
    }
}
