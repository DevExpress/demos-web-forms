<%@ Control Language="C#" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Reporting_ReportPreview" Codebehind="ReportPreview.ascx.cs" %>
<div id="ClientArea" style="overflow: auto; overflow-x: hidden; padding-right: 20px;">
    <script type="text/javascript" id="dxss_s1">
        // <![CDATA[
        window.OnClientDocumentViewerLoad = function() {
            var maxSizeRatio = 0.8;
            var maxPCWidth = document.documentElement.clientWidth * maxSizeRatio;
            var maxPCHeight = document.documentElement.clientHeight * maxSizeRatio;
            scheduler.HideLoadingPanel();
            ASPxPopupControl1.Show();
            ClientDocumentViewer.AdjustControl();
            if(ASPxClientUtils.touchUI)
                ASPxPopupControl1.SetSize(0, 0);
            ASPxPopupControl1.UpdatePosition();
        }
        // ]]> 
    </script>
    <dx:ASPxDocumentViewer ID="DocumentViewer" runat="server" ClientInstanceName="ClientDocumentViewer">
        <ClientSideEvents PageLoad="function(s, e) { window.setTimeout('OnClientDocumentViewerLoad()', 0) }" />
    </dx:ASPxDocumentViewer>
</div>
