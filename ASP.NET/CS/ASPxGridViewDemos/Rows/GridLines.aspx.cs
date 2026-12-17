using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class Rows_GridLines : Page {
        protected void Page_Load(object sender, EventArgs e) {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
            infoPanel.Visible = !Utils.CanChangeGridViewGridLines();
            infoPanel.InnerHtml = Utils.GetInfoMessageForGridViewNoGridLinesThemes();
            ddlGridLines.Theme = DemoHelper.Instance.Theme;
        }
        protected void ddlGridLines_SelectedIndexChanged(object sender, EventArgs e) {
            grid.Settings.GridLines = (GridLines)Enum.Parse(typeof(GridLines), ddlGridLines.Text, true);
        }
    }
}
