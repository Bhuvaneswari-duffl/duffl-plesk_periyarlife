using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Text;
using System.Net.Mail;
using System.Net;

public partial class index : System.Web.UI.Page
{
    private static string _numbers = "0123456789";
    private static string _numbers1 = "123456789";
    Contact cont = new Contact();
    protected void Page_Load(object sender, EventArgs e)
    {
        thankyou.Attributes.Add("style", "display:none");
        if (!IsPostBack)
        {
            lblQue1.Text = GenerateQue1();
            lblQue2.Text = GenerateQue2();
            hdnAns.Value = Convert.ToString(Convert.ToInt32(lblQue1.Text) + Convert.ToInt32(lblQue2.Text));
        }
    }
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string strError = string.Empty;
            string stfname = txtfname.Text.Trim();
            string stlname = txtlname.Text.Trim();
            string stemail = txtemail.Text.Trim();
            string stmobile = txtmobileno.Text.Trim();
            string staddress1 = txtadddress1.Text.Trim();
            string staddress2 = txtadddress2.Text.Trim();
            string stcity = txtcity.Text.Trim();
            string ststate = ddlstate.SelectedValue;
            string stans = txtAnswer.Text.Trim();

            string storgan = string.Empty;
            string[] storganarr = new string[5];
            int i = 0;
            foreach (ListItem item in lstOrgans.Items)
            {
                if (item.Selected)
                {
                    if (i == 0) storgan = item.Text;
                    else storgan += "," + item.Text;

                    //storganarr[i] = item.Text;
                    i++;
                }
            }

            if (string.IsNullOrEmpty(stfname))
                strError = "Enter First Name";
            // if (string.IsNullOrEmpty(stlname))
            //     strError = "Enter Last Name";
            else if (string.IsNullOrEmpty(stmobile))
                strError = "Enter Mobile no";
            else if (string.IsNullOrEmpty(stemail))
                strError = "Enter Email Id";
            else if (string.IsNullOrEmpty(staddress1))
                strError = "Enter Address1";
            else if (string.IsNullOrEmpty(stcity))
                strError = "Enter City";
            else if (string.IsNullOrEmpty(ststate))
                strError = "Enter State";
            else if (string.IsNullOrEmpty(storgan))
                strError = "Select Organ intend to Donate";
            else if (string.IsNullOrEmpty(stans))
                strError = "Enter verification answer";
            else if (!string.Equals(txtAnswer.Text.Trim(), hdnAns.Value.Trim()))
                strError = "Wrong Verification Answer";

            if (string.IsNullOrEmpty(strError))
            {
                cont.FName = stfname;
                cont.LName = stlname;
                cont.EmailId = stemail;
                cont.Mobile = stmobile;
                cont.Address1 = staddress1;
                cont.Address2 = staddress2;
                cont.City = stcity;
                cont.State = ststate;
                cont.Organ = storgan;
                cont.AddedDate = Utility.IndianTime;

                int ret = 0;
                ret = cont.AddContact(cont);
                if (ret == -1)
                {
                    string emailbody = PopulateEmailBody();
                    string Adminemailbody = PopulateAdminEmailBody(storgan);
                    string AdminEmailID = "dkheadquarters@gmail.com";
                    SendMail("Periyar Life - Registration Form Submission", Adminemailbody, AdminEmailID);
                    SendMail("Periyar Life - Your Request Submitted", emailbody, stemail);
                    thankyou.Attributes.Add("style", "display:block");
                    clear();
                }
            }
            else
            {
                lblmsg.Text = strError;
            }
        }
        catch (Exception ex)
        {
        }
    }

    public void SendMail(string subject, string body, string stTomail)
    {
        try
        {
            var SmtpClient = new SmtpClient();
            System.Net.Mail.MailMessage message = new System.Net.Mail.MailMessage();
            message.From = new MailAddress("forms@quick-query.info", subject);
            message.Subject = subject;
            message.To.Add(stTomail);
            message.Bcc.Add("veni@duffldigital.com");
            message.Body = body;
            message.IsBodyHtml = true;
            SmtpClient.EnableSsl = false;
            SmtpClient.Send(message);

        }
        catch (Exception ex)
        {

        }
    }
    private string PopulateAdminEmailBody(string storgan)
    {
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/contactform.html")))
        {
            body = reader.ReadToEnd();
        }

        body = body.Replace("{Name}", txtfname.Text.Trim());
        body = body.Replace("{Email}", txtemail.Text.Trim());
        body = body.Replace("{Mobile}", txtmobileno.Text.Trim());
        body = body.Replace("{Address1}", txtadddress1.Text.Trim());
        body = body.Replace("{City}", txtcity.Text.Trim());
        body = body.Replace("{State}", ddlstate.SelectedValue);
        body = body.Replace("{Organs}", storgan);

        return body;
    }

    private string PopulateEmailBody()
    {
        string body = string.Empty;

        using (StreamReader reader = new StreamReader(Server.MapPath("mailtemplate/thankyou.html")))
        {
            body = reader.ReadToEnd();
        }
        body = body.Replace("{Name}", txtfname.Text.Trim());

        return body;
    }
    public static string GenerateQue1()
    {
        Random random = new Random();
        StringBuilder builder = new StringBuilder(6);
        string OTPCode = "";
        for (int i = 0; i < 1; i++)
        {
            builder.Append(_numbers[random.Next(0, _numbers.Length)]);
        }
        OTPCode = builder.ToString();
        return OTPCode;
    }
    public static string GenerateQue2()
    {
        Random random = new Random();
        StringBuilder builder = new StringBuilder(6);
        string OTPCode = "";
        for (int i = 1; i < 2; i++)
        {
            builder.Append(_numbers1[random.Next(0, _numbers1.Length)]);
        }
        OTPCode = builder.ToString();
        return OTPCode;
    }
    public void clear()
    {
        txtfname.Text = "";
        txtlname.Text = "";
        txtmobileno.Text = "";
        txtemail.Text = "";
        txtadddress1.Text = "";
        txtadddress2.Text = "";
        txtAnswer.Text = "";
        ddlstate.SelectedIndex = 0;
        txtcity.Text = "";
        lstOrgans.SelectedIndex = -1;
        lblQue1.Text = GenerateQue1();
        lblQue2.Text = GenerateQue2();
        hdnAns.Value = Convert.ToString(Convert.ToInt32(lblQue1.Text) + Convert.ToInt32(lblQue2.Text));
        chkopt1.Checked = false;

    }
}
