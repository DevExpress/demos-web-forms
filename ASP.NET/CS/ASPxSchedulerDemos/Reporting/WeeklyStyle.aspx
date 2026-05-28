<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Reporting_WeeklyStyle" Codebehind="WeeklyStyle.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <demo:ReportsDataSource runat="server" ID="ReportsDataSource1" />
    <dx:ASPxDocumentViewer ID="DocumentViewer" runat="server" ClientInstanceName="ClientDocumentViewer"></dx:ASPxDocumentViewer>
    <script type="text/javascript">
        // <![CDATA[
        function ValidateDates() {
            var startDate = clientEdtStart.GetDate();
            var endDate = clientEdtEnd.GetDate();
            if(endDate < startDate)
                clientEdtEnd.SetDate(startDate);
        }
        // ]]> 
    </script>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout ID="OptionsFormLayout" runat="server">
        <Items>
            <dx:LayoutGroup Caption="Weekly Style Options">
                <Items>
                    <dx:LayoutItem Caption="Start">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxDateEdit ID="edtStart" runat="server" ClientInstanceName="clientEdtStart">
                                    <ClientSideEvents DateChanged="function(s, e) { ValidateDates(); ClientDocumentViewer.Refresh(); }"></ClientSideEvents>
                                </dx:ASPxDateEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="End">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxDateEdit ID="edtEnd" runat="server" ClientInstanceName="clientEdtEnd">
                                    <ClientSideEvents DateChanged="function(s, e) { ValidateDates(); ClientDocumentViewer.Refresh(); }"></ClientSideEvents>
                                </dx:ASPxDateEdit>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Resource Count">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbResourceCount" runat="server" ValueType="System.Int32" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientDocumentViewer.Refresh(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="1" Value="1"></dx:ListEditItem>
                                        <dx:ListEditItem Text="2" Value="2"></dx:ListEditItem>
                                        <dx:ListEditItem Text="3" Value="3"></dx:ListEditItem>
                                        <dx:ListEditItem Text="4" Value="4"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Layout">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxComboBox ID="cbLayout" runat="server" ValueType="System.Int32" SelectedIndex="0">
                                    <ClientSideEvents SelectedIndexChanged="function(s, e) { ClientDocumentViewer.Refresh(); }" />
                                    <Items>
                                        <dx:ListEditItem Text="1 page/week" Value="1"></dx:ListEditItem>
                                        <dx:ListEditItem Text="2 pages/week" Value="2"></dx:ListEditItem>
                                    </Items>
                                </dx:ASPxComboBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
