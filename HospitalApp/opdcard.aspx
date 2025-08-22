<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="opdcard.aspx.cs" Inherits="HospitalApp.opdcard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body
        {
            background-color:antiquewhite
        }
 .fixed-header thead th {
        position: sticky;
        top: 0;
        background-color: #198754;
        color: white;
        z-index: 2;
        white-space: nowrap;
    }

    /* 👇 Prevent table from expanding beyond div */
    .table {
        table-layout: fixed;
        width: 100%;
    }

    /* 👇 Wrap long content inside cells */
    .table td, .table th {
        word-wrap: break-word;
        white-space: normal;
    }

        body {
        margin: 0;
        padding: 0;
        overflow-x: hidden; /* Prevent whole body from scrolling horizontally */
    }

    .table {
        width: 100%;
        table-layout: auto;
        word-wrap: break-word;
    }

</style>

</head>

<body>
    <form id="form1" runat="server">
        <div>
            <div class="container-fluid  text-center d-flex 
                justify-content-center align-items-center" style="height:100px; background-color:#9929EA; ">
                <h1>Hospital Management</h1>
            </div>

            <div class="container-fluid m-3 d-flex align-items-center justify-content-center text-danger">
                <h1>OPD RECEIPT</h1>
            </div>

            <div class="container-fluid m-3" >
                <div class="row">
                    <div class="col-4 border ml-5 border-black p-4 rounded">
  
  <div class="mb-3">
    <label for="txtname" class="form-label">Patient Name</label>
      <asp:TextBox ID="txtname" class="form-control" runat="server"></asp:TextBox>
  </div>
    <div class="mb-3">
  <label for="txtage" class="form-label">Patient Age</label>
  <asp:TextBox ID="txtage" class="form-control" TextMode="Number" runat="server"></asp:TextBox>
</div>
  <div class="mb-3">
  <label for="txtmobile" class="form-label">Patient Mobile no</label>
  <asp:TextBox ID="txtmobile" class="form-control" TextMode="Phone" runat="server"></asp:TextBox>
</div>
  <div class="mb-3">
  <label for="txtmobile" class="form-label">Disease :</label>
      <asp:DropDownList ID="DropDownList1" runat="server" Height="33px" Width="115px">
          <asp:ListItem>--Select--</asp:ListItem>
          <asp:ListItem>Cough</asp:ListItem>
          <asp:ListItem>Allergi</asp:ListItem>
          <asp:ListItem>Pain</asp:ListItem>
          <asp:ListItem>Fever</asp:ListItem>
      </asp:DropDownList>
</div>
                        <asp:Button ID="Button1" runat="server" class="btn btn-primary" Text="Add" OnClick="Button1_Click" Width="138px" />
                        <asp:Button ID="Button2" runat="server"  class="btn btn-primary" Text="Update" OnClick="Button2_Click" Width="138px" />

                    </div>

                     <div class="col-8 table-responsive border border-4 border-success rounded-3 shadow"
                         style="max-height: 400px; overflow-y: auto; overflow-x: hidden;">
                        
                         <asp:HiddenField ID="HiddenField1" runat="server" />
<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
    CssClass="table table-bordered fixed-header table-striped" Width="102%"
    OnRowCommand="GridView1_RowCommand">
    <Columns>
        <asp:BoundField DataField="id" HeaderText="ID" />
        <asp:BoundField DataField="PatientName" HeaderText="Patient Name" />
        <asp:BoundField DataField="PatientAge" HeaderText="Patient Age" />
        <asp:BoundField DataField="Patientmob" HeaderText="Mobile No" ItemStyle-Width="150px"  />
        <asp:TemplateField>
            <ItemTemplate>
                <asp:Button ID="btnEdit" runat="server" CommandName="EditRow"
                CommandArgument='<%# Eval("id") %>' Text="Edit" CssClass="btn btn-sm btn-warning"/> 
                
            </ItemTemplate>
        </asp:TemplateField>
    </Columns>
</asp:GridView>
                          </div>

                    </div>
            </div>
        </div>
    </form>


        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
