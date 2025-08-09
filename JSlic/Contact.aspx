<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="JSlic.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .contact-section {
            padding: 2rem;
            background: #f9f9f9;
            border-radius: 8px;
            margin: 2rem auto;
            max-width: 1000px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        input,textarea {
            max-width: none;
        }

        .contact-section h2 {
            margin-bottom: 1rem;
        }

        .contact-form .form-group {
            margin-bottom: 1rem;
        }

        .contact-form label {
            font-weight: bold;
        }

        .contact-form .form-control {
            border-radius: 4px;
        }

        .btn {
            transition: background 0.3s ease;
        }

            .btn:hover {
                background: #0069d9;
            }

        .result-message {
            margin-top: 1rem;
        }
    </style>
    <div class="contact-section container animate-on-scroll">
    <asp:UpdatePanel ID="upContactForm" runat="server">
        <ContentTemplate>
            <h2 class="text-center">Contact Us</h2>
            <p class="lead text-center">We'd love to hear from you! Fill out the form below and we'll get back to you.</p>
            <div class="contact-form">

                <!-- Name -->
                <div class="form-group">
                    <label for="txtName">Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Your Name" />
                    <asp:RequiredFieldValidator ID="rfvName" runat="server"
                        ControlToValidate="txtName"
                        ErrorMessage="Name is required"
                        ForeColor="Red"
                        ValidationGroup="ContactGroup" />
                </div>

                <!-- Email -->
                <div class="form-group">
                    <label for="txtEmail">Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Your Email" />
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Email is required"
                        ForeColor="Red"
                        ValidationGroup="ContactGroup" />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server"
                        ControlToValidate="txtEmail"
                        ErrorMessage="Invalid Email"
                        ValidationExpression="\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ForeColor="Red"
                        ValidationGroup="ContactGroup" />
                </div>

                <!-- Phone -->
                <div class="form-group">
                    <label for="txtPhone">Phone</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Your Phone Number" />
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server"
                        ControlToValidate="txtPhone"
                        ErrorMessage="Phone is required"
                        ForeColor="Red"
                        ValidationGroup="ContactGroup" />
                    <asp:RegularExpressionValidator ID="revPhone" runat="server"
                        ControlToValidate="txtPhone"
                        ErrorMessage="Invalid phone"
                        ValidationExpression="^\d{10}$"
                        ForeColor="Red"
                        ValidationGroup="ContactGroup" />
                </div>

                <!-- Subject (Dropdown for LIC Agent topics) -->
                <div class="form-group">
                    <label for="ddlSubject">Subject</label>
                    <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control">
                        <asp:ListItem Text="-- Select Topic --" Value="" />
                        <asp:ListItem Text="New Policy Inquiry" Value="New Policy Inquiry" />
                        <asp:ListItem Text="Premium Payment" Value="Premium Payment" />
                        <asp:ListItem Text="Claim Status" Value="Claim Status" />
                        <asp:ListItem Text="Agent Support" Value="Agent Support" />
                        <asp:ListItem Text="Other" Value="Other" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvSubject" runat="server"
                        ControlToValidate="ddlSubject"
                        InitialValue=""
                        ErrorMessage="Please select a subject"
                        ForeColor="Red"
                        ValidationGroup="ContactGroup" />
                </div>

                <!-- Preferred Time Slot -->
                <div class="form-group">
                    <label for="ddlTimeSlot">Preferred Call Time</label>
                    <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-control">
                        <asp:ListItem Text="-- Select Time --" Value="" />
                        <asp:ListItem Text="09:00 AM - 11:00 AM" Value="09:00 AM - 11:00 AM" />
                        <asp:ListItem Text="11:00 AM - 01:00 PM" Value="11:00 AM - 01:00 PM" />
                        <asp:ListItem Text="02:00 PM - 04:00 PM" Value="02:00 PM - 04:00 PM" />
                        <asp:ListItem Text="04:00 PM - 06:00 PM" Value="04:00 PM - 06:00 PM" />
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvTimeSlot" runat="server"
                        ControlToValidate="ddlTimeSlot"
                        InitialValue=""
                        ErrorMessage="Please pick a time slot"
                        ForeColor="Red"
                        ValidationGroup="ContactGroup" />
                </div>

                <!-- Message -->
                <div class="form-group">
                    <label for="txtMessage">Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5"
                        CssClass="form-control" placeholder="Your Message" />
                    <asp:RequiredFieldValidator ID="rfvMessage" runat="server"
                        ControlToValidate="txtMessage"
                        ErrorMessage="Message is required"
                        ForeColor="Red"
                        ValidationGroup="ContactGroup" />
                </div>

                <!-- Submit -->
                <div class="form-group text-center">
                    <asp:Button ID="btnSubmit" runat="server" Text="Send Message"
                        OnClick="btnSubmit_Click"
                        CssClass="btn btn-primary"
                        ValidationGroup="ContactGroup" />
                </div>

                <asp:Panel ID="Panel1" runat="server" Visible="false">
                    <div class="alert alert-success text-center result-message" role="alert">
                        <asp:Label ID="lblResult" runat="server" Text="" />
                    </div>
                </asp:Panel>

            </div>
        </ContentTemplate>
    </asp:UpdatePanel>
</div>
</asp:Content>
