 <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Ejercicio_6._1.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label runat="server" Font-Bold="true" Text="Customer" /><br />

<asp:Table runat="server">
    <asp:TableRow>
        <asp:TableCell>
            <asp:Label runat="server" Text="Zip Code" />
        </asp:TableCell>
        <asp:TableCell>
            <asp:TextBox runat="server" ID="txtZipCode" />
            
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtZipCode" Display="Dynamic"
                ShowMessageBox="Zip code is a required field. Please enter a zip code." 
                ForeColor="Red" SetFocusOnError="true" Text=" * " />
                
            <asp:RegularExpressionValidator runat="server"
                ControlToValidate="txtZipCode" Display="Dynamic"
                ShowMessageBox="Zip code is invalid. Please enter a zip code of the form: #####." 
                ForeColor="Red" SetFocusOnError="true" Text=" * "
                ValidationExpression="\d{5}" />
        </asp:TableCell>
    </asp:TableRow>
    <asp:TableRow>
        <asp:TableCell>
            <asp:Label runat="server" Text="Phone" />
        </asp:TableCell>
        <asp:TableCell>
            <asp:TextBox runat="server" ID="txtPhone" />
            
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtPhone" Display="Dynamic"
                ShowMessageBox="Phone number is a required field. Please enter a phone number." 
                ForeColor="Red" SetFocusOnError="true" Text=" * " />
                
            <asp:RegularExpressionValidator runat="server"
                ControlToValidate="txtPhone" Display="Dynamic"
                ShowMessageBox="Phone number is invalid. Please enter a phone number of the form: ###-###-####." 
                ForeColor="Red" SetFocusOnError="true" Text=" * "
                ValidationExpression="\d{3}-\d{3}-\d{4}" />
        </asp:TableCell>
    </asp:TableRow>
</asp:Table>

<asp:Button runat="server" ID="btnSave" OnClick="btnSave_Click" Text="Save" /><br /><br />

<asp:ValidationSummary runat="server" DisplayMode="BulletList"
    ForeColor="Red" HeaderText="The following errors have occurred on this page. Please correct them." 
    ShowMessageBox="true" ShowSummary="false" />
        </div>
    </form>
</body>
</html>
