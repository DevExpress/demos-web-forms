<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Rows_GridLines" Codebehind="GridLines.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="ddlGridLines" AutoPostBack="true" OnSelectedIndexChanged="ddlGridLines_SelectedIndexChanged"
                SelectedIndex="2" Caption="Grid lines" >
                <RootStyle CssClass="OptionsBottomMargin" />
                <CaptionCellStyle>
                    <Paddings PaddingRight="4px" />
                </CaptionCellStyle>
                <Items>
                    <dx:ListEditItem Value="Both" />
                    <dx:ListEditItem Value="Horizontal" />
                    <dx:ListEditItem Value="Vertical" />
                    <dx:ListEditItem Value="None" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <div id="infoPanel" runat="server" class="info-panel"/>
    <br />
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" />
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Region" />
            <dx:GridViewDataColumn FieldName="Country" />
        </Columns>
        <Settings GridLines="Vertical" ShowGroupPanel="true" ShowFilterRow="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
