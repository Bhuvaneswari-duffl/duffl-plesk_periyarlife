<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Form1.aspx.cs" Inherits="Form1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <link href="images/fav-icon.png" rel="shortcut icon">

        <!-- CSS FILES -->
    <link rel="stylesheet" type="text/css" href="css/index.css" />
        <link rel="stylesheet" type="text/css" href="css/bootstrap.min.css" />
        <link rel="stylesheet" type="text/css" href="css/font-awesome.min.css" />
        <link rel="stylesheet" type="text/css" href="css/multiselect-checkbox.css" />
            <link rel="stylesheet" type="text/css" href="css/aos.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <style>
        .error
        {
            color:red;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
         <div class="main-banner"><h1>Form</h1>
                <%--<img src="images/banner-bg-2022.png" class="w-100">--%>
            </div>
                        <div class="form_section" style="width:400px">
                            
                            
               
                            <div class="form-group">
                                <label>First Name *</label>
                                <asp:TextBox ID="txtfname" runat="server" autocomplete="off" CssClass="form-control" MaxLength="50" ClientIDMode="Static"></asp:TextBox>
                                <span class="error"><asp:RequiredFieldValidator ID="RvName" runat="server" ControlToValidate="txtfname"
                                    ErrorMessage="Please Enter First Name"  ValidationGroup="UserValidationGroup" Display="Dynamic" SetFocusOnError="true">
                                </asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" Display="Dynamic" SetFocusOnError="true" runat="server" 
                                    ValidationGroup="UserValidationGroup"  ControlToValidate="txtfname" ErrorMessage="Please enter valid First Name" ValidationExpression="^[a-zA-Z\s.]+$">
                                </asp:RegularExpressionValidator></span>
                            </div>
                        <div class="form-group">
                                <label>Last Name </label>
                                <asp:TextBox ID="txtlname" runat="server" autocomplete="off" CssClass="form-control" MaxLength="50"></asp:TextBox>
                                <span class="error"><%--<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtlname"
                                    ErrorMessage="Please Enter Last name"  ValidationGroup="UserValidationGroup" Display="Dynamic" SetFocusOnError="true">
                                </asp:RequiredFieldValidator>--%>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" Display="Dynamic" SetFocusOnError="true" runat="server" 
                                    ValidationGroup="UserValidationGroup"  ControlToValidate="txtlname" ErrorMessage="Please enter valid Last Name" ValidationExpression="^[a-zA-Z\s.]+$">
                                </asp:RegularExpressionValidator></span>
                            </div>                            
                  
                                <div class="form-group">
                                    <label>WhatsApp / Mobile Number *</label>
                                    <asp:TextBox ID="txtmobileno" runat="server" autocomplete="off" CssClass="form-control" MaxLength="10"></asp:TextBox>
                                    <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server"
                                    ValidationGroup="UserValidationGroup"  ControlToValidate="txtmobileno" ErrorMessage="Please Enter Mobile No" Display="Dynamic"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator4" Display="Dynamic" SetFocusOnError="true" runat="server" 
                                    ValidationGroup="UserValidationGroup"  ControlToValidate="txtmobileno" ErrorMessage="Please Enter valid Mobile No" ValidationExpression="[0-9]{10}">
                                </asp:RegularExpressionValidator></span>
                                </div>
                             <div class="form-group">
                                <label>Email ID *</label>
                                <asp:TextBox ID="txtemail" runat="server" autocomplete="off" CssClass="form-control"></asp:TextBox>
                                <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtemail"
                                    ErrorMessage="Please Enter email"  ValidationGroup="UserValidationGroup" Display="Dynamic" SetFocusOnError="true">
                                </asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="regEmailId" runat="server" ControlToValidate="txtemail" ValidationGroup="UserValidationGroup" SetFocusOnError="true" ForeColor="Red" ValidationExpression="^([a-zA-Z0-9_\-\.]+)@[a-z0-9-]+(\.[a-z0-9-]+)*(\.[a-z]{2,3})$"
    ErrorMessage="Enter Your Valid Email Id" Display="Dynamic"></asp:RegularExpressionValidator>
                        </span>
                            </div>
                    <div class="form-group">
                                <label>Address 1 *</label>
                                <asp:TextBox ID="txtadddress1" runat="server" autocomplete="off" CssClass="form-control"></asp:TextBox>
                                <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtadddress1"
                                    ErrorMessage="Please Enter Address 1"  ValidationGroup="UserValidationGroup" Display="Dynamic" SetFocusOnError="true">
                                </asp:RequiredFieldValidator>
                        </span>
                            </div>
                    <div class="form-group">
                                <label>Address 2</label>
                                <asp:TextBox ID="txtadddress2" runat="server" autocomplete="off" CssClass="form-control"></asp:TextBox>
                               <%-- <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtadddress2"
                                    ErrorMessage="Please Enter Address 2"  ValidationGroup="UserValidationGroup" Display="Dynamic" SetFocusOnError="true">
                                </asp:RequiredFieldValidator>
                            </span>--%>
                            </div>
                            <div class="form-group medium-s">
                                <label>City ​/ ​Town/ District *</label>
                            <asp:TextBox ID="txtcity" runat="server" autocomplete="off" CssClass="form-control"></asp:TextBox>
                            <span class="error"> <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server"
                                    ValidationGroup="UserValidationGroup"  ControlToValidate="txtcity" ErrorMessage="Please Enter City​/​Town/District" Display="Dynamic"></asp:RequiredFieldValidator>
                                </span> 
                            </div>
                            
                        <div class="form-group">
                                <label>State  *</label>
                                <asp:DropDownList ID="ddlstate" runat="server" CssClass="form-control">
                                         <asp:ListItem value="">Select</asp:ListItem>
                                        <asp:ListItem value="Tamil Nadu">Tamil Nadu</asp:ListItem>
                                        <asp:ListItem value="Andhra Pradesh">Andhra Pradesh</asp:ListItem>
                                        <asp:ListItem value="Arunachal Pradesh">Arunachal Pradesh</asp:ListItem>
                                        <asp:ListItem value="Assam">Assam</asp:ListItem>
                                        <asp:ListItem value="Bihar">Bihar</asp:ListItem>
                                        <asp:ListItem value="Chattisgarh">Chattisgarh</asp:ListItem>
                                        <asp:ListItem value="Delhi">Delhi</asp:ListItem>
                                        <asp:ListItem value="Goa">Goa</asp:ListItem>
                                        <asp:ListItem value="Gujarat">Gujarat</asp:ListItem>
                                        <asp:ListItem value="Haryana">Haryana</asp:ListItem>
                                        <asp:ListItem value="Himachal Pradesh">Himachal Pradesh</asp:ListItem>
                                        <asp:ListItem value="Jammu and Kashmir">Jammu and Kashmir</asp:ListItem>
                                        <asp:ListItem value="Jharkhand">Jharkhand</asp:ListItem>
                                        <asp:ListItem value="Karnataka">Karnataka</asp:ListItem>
                                        <asp:ListItem value="Kerala">Kerala</asp:ListItem>
                                        <asp:ListItem value="Madhya Pradesh">Madhya Pradesh</asp:ListItem>
                                        <asp:ListItem value="Maharashtra">Maharashtra</asp:ListItem>
                                        <asp:ListItem value="Karnataka">Karnataka</asp:ListItem>
                                        <asp:ListItem value="Kerala">Kerala</asp:ListItem>
                                        <asp:ListItem value="Madhya Pradesh">Madhya Pradesh</asp:ListItem>
                                        <asp:ListItem value="Manipur">Manipur</asp:ListItem>
                                        <asp:ListItem value="Meghalaya">Meghalaya</asp:ListItem>
                                        <asp:ListItem value="Mizoram">Mizoram</asp:ListItem>
                                        <asp:ListItem value="Nagaland">Nagaland</asp:ListItem>
                                        <asp:ListItem value="Orissa">Orissa</asp:ListItem>
                                        <asp:ListItem value="Punjab">Punjab</asp:ListItem>
                                        <asp:ListItem value="Rajasthan">Rajasthan</asp:ListItem>
                                        <asp:ListItem value="Sikkim">Sikkim</asp:ListItem>
                                        <asp:ListItem value="Tripura">Tripura</asp:ListItem>
                                        <asp:ListItem value="Uttar Pradesh">Uttar Pradesh</asp:ListItem>
                                        <asp:ListItem value="Uttaranchal">Uttaranchal</asp:ListItem>
                                        <asp:ListItem value="West Bengal">West Bengal</asp:ListItem>
                                        <asp:ListItem value="Andaman and nicobar islands (UT)">Andaman and nicobar
                                            islands (UT)</asp:ListItem>
                                        <asp:ListItem value="Chandigarh (UT)">Chandigarh (UT)</asp:ListItem>
                                        <asp:ListItem value="Dadra and Nagar Haveli (UT)">Dadra and Nagar Haveli (UT)
                                        </asp:ListItem>
                                        <asp:ListItem value="Daman and Diu (UT)">Daman and Diu (UT)</asp:ListItem>
                                        <asp:ListItem value="Lakshadweep (UT)-44">Lakshadweep (UT)</asp:ListItem>
                                        <asp:ListItem value="Puducherry (UT)">Puducherry (UT)</asp:ListItem>
                                        <asp:ListItem value="Other countries">Other countries</asp:ListItem>
                                    </asp:DropDownList>
                            <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server"
                                    ValidationGroup="UserValidationGroup" ControlToValidate="ddlstate" ErrorMessage="Please Select State  " Display="Dynamic"
                                SetFocusOnError="True" InitialValue=""></asp:RequiredFieldValidator></span>
                            </div>

                            <div class="form-group">
                                <label>What would you intend to Donate?  *</label>
                                <asp:ListBox ID="lstOrgans" runat="server" name="multicheckbox[]"
                                        SelectionMode="Multiple" class="form-control">
                                        <asp:ListItem Value="Eyes">Eyes</asp:ListItem>
                                        <asp:ListItem Value="Blood">Blood</asp:ListItem>
                                        <asp:ListItem Value="Other Organs">Other Organs</asp:ListItem>
                                    </asp:ListBox>
                                <span class="error"><asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                                    ValidationGroup="UserValidationGroup" ControlToValidate="lstOrgans" ErrorMessage="Please Select Organ" Display="Dynamic"
                                SetFocusOnError="True" InitialValue=""></asp:RequiredFieldValidator></span>
                            </div>

                         <div class="form-group">
                               <label style="position: unset;">Please verify the captcha below</label>
                            <span class="captcha-border align-self-center">
                            <asp:Label ID="lblQue1"  runat="server" style="margin-right: 5px;"></asp:Label>                          
                            <span id="enquiry_Label1" style="margin-left: 5px;">+</span>&nbsp;&nbsp;
                            <asp:Label ID="lblQue2" runat="server" style="margin-right: 5px;"></asp:Label>
                            <span style="margin-left: 5px;">= &nbsp;</span> </span>
                             <asp:HiddenField ID="hdnAns" ClientIDMode="Static" runat="server" />
                              <asp:TextBox ID="txtAnswer" ClientIDMode="Static" MaxLength="3" autocomplete="off" style="width: 55px; text-align: center;border: 1px solid solid;height: 35px;padding: 0;" tabindex="0" runat="server"></asp:TextBox>
                         
                            <span class="error" style="position: unset;"><asp:RequiredFieldValidator ID="reqcaptcha" runat="server" ControlToValidate="txtAnswer"
                        ValidationGroup="UserValidationGroup" ErrorMessage="Please enter verification answer" Display="Dynamic" SetFocusOnError="true"></asp:RequiredFieldValidator></span>
                            <div id="fail" class="error" style="font-size: 12px; color: red;"></div>

                          </div>
                          
                           
                            <div class="form_submit pt-4">
                                <asp:Button ID="btnSubmit" runat="server" CssClass="submit_btn" Text="Submit" ValidationGroup="UserValidationGroup" 
                                    OnClick="btnSubmit_Click" OnClientClick="if (validatePage()) { this.value='Please wait..';this.style.display='none';getElementById('bWait').style.display = ''; return true; } else { return false; } "  />

                                    <input type="button" class="submitButton whiteColor semiBoldFont upperCase" id="bWait"  value="Please wait..." disabled="disabled" style="display:none" />  
                            <asp:Label ID="lblmsg" runat="server" CssClass="error"></asp:Label>
                            </div>
                        </div>
    </form>
    <div id="thankyou" class="overlay-popup-bg" runat="server">
            <div class="popup col-lg-4 col-sm-6 col-11">
                <a class="close" id="closethankyou">&times;</a>
                <div class="content font-weight-bold my-30">
                    <h4>Thank you,</h4>
                    <h3>Your query has been submitted!</h3>
                </div>
            </div>
        </div>

     <script src="js/jquery.min.js"></script>
        <script src="js/popper.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/aos.js"></script>
        <script src="js/jquery.js"></script>
      <script type="text/javascript" src="js/jquery-3.4.1.min.js"></script>
      <script src="js/multiselect-checkbox.js"></script>
       <script type="text/javascript" src="js/fancybox.js"></script>

        <script src="https://code.jquery.com/ui/1.13.2/jquery-ui.js"></script>

    <script>AOS.init();</script>

<script>
    $(document).ready(function () {
                $(".successPopup").click(function () {
                    $("#thankyou").css("display", "block");
                });
                $("#closethankyou").click(function () {
                    $("#thankyou").css("display", "none");
                });
            });

        $(document).ready(function () {
        $('[id^=txtmobileno]').keypress(validateNumber);
        $('#<%=txtfname.ClientID %>').keypress(validateName);    
        $('#<%=txtlname.ClientID %>').keypress(validateName);    
        $('[id^=txtAnswer]').keypress(validateNumber); 
    });

    $('select[multiple]').multiselect();

function validatePage() {
    document.getElementById("fail").innerHTML = "";
    var flag = window.Page_ClientValidate('UserValidationGroup');
    if (flag)
    {
        //alert("flag");
        var userentered = $("#txtAnswer").val();
        var answer = $("#hdnAns").val();
        if (userentered != answer) {
                document.getElementById("fail").innerHTML = "Wrong Verification Answer";
                flag = false;
            }
    }
    return flag;
} 

function validateNumber(event) {
        var key = window.event ? event.keyCode : event.which;

        if (event.keyCode == 8 || event.keyCode == 46
|| event.keyCode == 37 || event.keyCode == 39) {
            return true;
        }
        else if (key < 48 || key > 57) {
            return false;
        }
        else return true;
};

function validateName(e) {
    var keyCode = e.keyCode || e.which;
    var emailReg = /^[a-zA-Z\s.]+$/;
    var isValid = emailReg.test(String.fromCharCode(keyCode));
    return isValid;
}
    </script>
</body>
</html>
