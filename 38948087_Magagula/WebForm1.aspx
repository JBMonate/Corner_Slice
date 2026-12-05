<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="_38948087_Magagula.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Corner Slice | Order Pizza</title>
    <style>
        :root { --red:#b83b2e; --dark:#282421; --cream:#fffaf2; --muted:#746e67; --line:#e8dfd4; }
        * { box-sizing:border-box; }
        body { margin:0; background:#f3eee7; color:var(--dark); font-family:Arial,Helvetica,sans-serif; }
        .topbar { background:#282421; color:#fff; padding:17px 24px; }
        .topbar-inner { max-width:1050px; margin:auto; display:flex; align-items:center; justify-content:space-between; }
        .brand { font-size:22px; font-weight:700; letter-spacing:.4px; }
        .brand span { color:#f0a35e; }
        .top-note { color:#d8cec3; font-size:13px; }
        .page { max-width:1050px; margin:32px auto; padding:0 18px 35px; }
        .intro { margin-bottom:22px; }
        .intro h1 { margin:0 0 7px; font-size:30px; }
        .intro p { margin:0; color:var(--muted); line-height:1.5; }
        .layout { display:grid; grid-template-columns:minmax(0,1.65fr) minmax(260px,.85fr); gap:22px; align-items:start; }
        .panel { background:#fff; border:1px solid var(--line); border-radius:9px; padding:23px; box-shadow:0 3px 12px rgba(40,36,33,.04); }
        .section-title { margin:0 0 17px; font-size:18px; }
        .section { padding-bottom:20px; margin-bottom:20px; border-bottom:1px solid var(--line); }
        .section:last-child { border:0; padding:0; margin:0; }
        .field-grid { display:grid; grid-template-columns:1fr 1fr; gap:15px; }
        .field { margin-bottom:14px; }
        .field:last-child { margin-bottom:0; }
        .field label, .field-label { display:block; font-size:13px; font-weight:700; margin-bottom:7px; }
        .input { width:100%; border:1px solid #d8d0c7; border-radius:5px; padding:11px 12px; background:#fff; color:var(--dark); font-size:14px; }
        .input:focus { outline:2px solid #f1c2a0; border-color:var(--red); }
        .hint { display:block; color:var(--muted); font-size:12px; margin-top:5px; }
        .choices { display:grid; grid-template-columns:1fr 1fr; gap:9px 14px; }
        .choices label { font-weight:400; font-size:14px; margin-left:5px; }
        .choices input { accent-color:var(--red); }
        .choice-line { margin:8px 0; font-size:14px; }
        .validation { color:#b3261e; font-size:12px; display:block; margin-top:5px; }
        .error-box { background:#fff0ed; border:1px solid #efc0b8; color:#8e261d; padding:11px 13px; border-radius:5px; margin-bottom:17px; font-size:13px; }
        .summary { background:#fffaf2; border:1px solid #eadbca; border-radius:8px; padding:19px; position:sticky; top:18px; }
        .summary h2 { margin:0 0 15px; font-size:19px; }
        .summary-note { font-size:13px; color:var(--muted); line-height:1.5; }
        .price-note { margin-top:15px; padding-top:13px; border-top:1px solid #eadbca; font-size:12px; color:var(--muted); line-height:1.5; }
        .btn { border:0; border-radius:5px; padding:12px 19px; font-size:14px; font-weight:700; cursor:pointer; }
        .btn-primary { background:var(--red); color:#fff; }
        .btn-primary:hover { background:#982f25; }
        .btn-secondary { background:#eee8e0; color:var(--dark); margin-left:8px; }
        .actions { margin-top:20px; }
        .success { background:#edf7ed; border:1px solid #c6e2c6; border-radius:8px; padding:19px; margin-top:22px; }
        .success h2 { margin:0 0 8px; color:#27632b; font-size:19px; }
        .success p { margin:5px 0; font-size:14px; line-height:1.5; }
        .order-details { white-space:pre-line; line-height:1.6; font-size:13px; margin-top:12px; }
        .footer { text-align:center; color:#8a8178; font-size:12px; padding:12px; }
        @media(max-width:760px) { .layout { grid-template-columns:1fr; } .summary { position:static; } .field-grid { grid-template-columns:1fr; } .top-note { display:none; } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header class="topbar">
            <div class="topbar-inner">
                <div class="brand">CORNER <span>SLICE</span></div>
                <div class="top-note">Fresh from our oven · Made when you order</div>
            </div>
        </header>
        <main class="page">
            <div class="intro">
                <h1>Build your pizza</h1>
                <p>Choose your favourite, add a few extras and tell us how you would like to receive your order.</p>
            </div>

            <asp:Panel ID="ErrorPanel" runat="server" CssClass="error-box" Visible="false">
                <asp:Label ID="ErrorLabel" runat="server" />
            </asp:Panel>

            <asp:Panel ID="OrderFormPanel" runat="server">
            <div class="layout">
                <section class="panel">
                    <div class="section">
                        <h2 class="section-title">1. Your pizza</h2>
                        <div class="field-grid">
                            <div class="field">
                                <label for="PizzaTypeList">Pizza type</label>
                                <asp:DropDownList ID="PizzaTypeList" runat="server" CssClass="input">
                                    <asp:ListItem Text="Margherita" Value="Margherita" />
                                    <asp:ListItem Text="Classic Pepperoni" Value="Classic Pepperoni" />
                                    <asp:ListItem Text="BBQ Chicken" Value="BBQ Chicken" />
                                    <asp:ListItem Text="Vegetarian" Value="Vegetarian" />
                                </asp:DropDownList>
                            </div>
                            <div class="field">
                                <label for="SizeList">Pizza size</label>
                                <asp:DropDownList ID="SizeList" runat="server" CssClass="input">
                                    <asp:ListItem Text="Small" Value="Small" />
                                    <asp:ListItem Text="Medium" Value="Medium" Selected="True" />
                                    <asp:ListItem Text="Large" Value="Large" />
                                </asp:DropDownList>
                            </div>
                        </div>
                        <div class="field">
                            <span class="field-label">Extra toppings</span>
                            <asp:CheckBoxList ID="ToppingsList" runat="server" CssClass="choices" RepeatLayout="Flow" RepeatDirection="Horizontal">
                                <asp:ListItem Text="Extra cheese (+R12)" Value="Extra cheese" />
                                <asp:ListItem Text="Mushrooms (+R8)" Value="Mushrooms" />
                                <asp:ListItem Text="Olives (+R8)" Value="Olives" />
                                <asp:ListItem Text="Jalapeños (+R8)" Value="Jalapeños" />
                                <asp:ListItem Text="Bacon (+R15)" Value="Bacon" />
                                <asp:ListItem Text="Pineapple (+R8)" Value="Pineapple" />
                            </asp:CheckBoxList>
                            <span class="hint">Choose as many as you like. Topping prices are charged per pizza.</span>
                        </div>
                        <div class="field-grid">
                            <div class="field">
                                <label for="CrustList">Crust</label>
                                <asp:DropDownList ID="CrustList" runat="server" CssClass="input">
                                    <asp:ListItem Text="Classic thin – included" Value="Thin" />
                                    <asp:ListItem Text="Thick – R8" Value="Thick" />
                                    <asp:ListItem Text="Stuffed cheese – R18" Value="Stuffed" />
                                </asp:DropDownList>
                            </div>
                            <div class="field">
                                <label for="QuantityTextBox">Quantity</label>
                                <asp:TextBox ID="QuantityTextBox" runat="server" CssClass="input" Text="1" TextMode="Number" min="1" max="10" step="1" />
                                <asp:Label ID="QuantityError" runat="server" CssClass="validation" />
                            </div>
                        </div>
                    </div>

                    <div class="section">
                        <h2 class="section-title">2. How should we get it to you?</h2>
                        <div class="choice-line">
                            <asp:RadioButtonList ID="OrderMethodList" runat="server" RepeatDirection="Vertical" AutoPostBack="true" OnSelectedIndexChanged="OrderMethodList_SelectedIndexChanged">
                                <asp:ListItem Text="Delivery – R25" Value="Delivery" Selected="True" />
                                <asp:ListItem Text="Collect from the store – Free" Value="Collection" />
                            </asp:RadioButtonList>
                        </div>
                        <asp:Panel ID="AddressPanel" runat="server">
                            <div class="field">
                                <label for="AddressTextBox">Delivery address</label>
                                <asp:TextBox ID="AddressTextBox" runat="server" CssClass="input" placeholder="Street, suburb and area" />
                                <asp:Label ID="AddressError" runat="server" CssClass="validation" />
                            </div>
                        </asp:Panel>
                        <div class="field-grid">
                            <div class="field">
                                <label for="CustomerNameTextBox">Your name</label>
                                <asp:TextBox ID="CustomerNameTextBox" runat="server" CssClass="input" MaxLength="60" placeholder="Name and surname" />
                                <asp:Label ID="NameError" runat="server" CssClass="validation" />
                            </div>
                            <div class="field">
                                <label for="PhoneTextBox">Contact number</label>
                                <asp:TextBox ID="PhoneTextBox" runat="server" CssClass="input" TextMode="Phone" MaxLength="15" placeholder="e.g. 082 123 4567" />
                                <asp:Label ID="PhoneError" runat="server" CssClass="validation" />
                            </div>
                        </div>
                    </div>

                    <div class="section">
                        <h2 class="section-title">3. Payment and extras</h2>
                        <div class="field-grid">
                            <div class="field">
                                <label for="PaymentList">Payment method</label>
                                <asp:DropDownList ID="PaymentList" runat="server" CssClass="input">
                                    <asp:ListItem Text="Cash on delivery / collection" Value="Cash" />
                                    <asp:ListItem Text="Card on delivery / collection" Value="Card" />
                                </asp:DropDownList>
                            </div>
                            <div class="field">
                                <label for="TipTextBox">Tip (optional, R)</label>
                                <asp:TextBox ID="TipTextBox" runat="server" CssClass="input" Text="0" />
                                <asp:Label ID="TipError" runat="server" CssClass="validation" />
                            </div>
                        </div>
                        <div class="field">
                            <label for="InstructionsTextBox">Special instructions (optional)</label>
                            <asp:TextBox ID="InstructionsTextBox" runat="server" CssClass="input" MaxLength="200" placeholder="e.g. Please don't add chilli" />
                        </div>
                    </div>
                    <div class="actions">
                        <asp:Button ID="PlaceOrderButton" runat="server" Text="Place my order" CssClass="btn btn-primary" OnClick="PlaceOrderButton_Click" />
                        <asp:Button ID="ClearButton" runat="server" Text="Clear form" CssClass="btn btn-secondary" CausesValidation="false" OnClick="ClearButton_Click" />
                    </div>
                </section>

                <aside class="summary">
                    <h2>A quick note</h2>
                    <p class="summary-note">Your order is prepared after it is placed. Please make sure your contact number and delivery details are correct so the store can reach you if anything needs checking.</p>
                    <div class="price-note">
                        <strong>Starting prices</strong><br />
                        Small – R69<br />
                        Medium – R99<br />
                        Large – R129<br /><br />
                        Delivery is R25. Collection is free.
                    </div>
                </aside>
            </div>

            </asp:Panel>

            <asp:Panel ID="ConfirmationPanel" runat="server" CssClass="success" Visible="false">
                <h2>Order received - thank you!</h2>
                <p><strong>Time left to edit or cancel:</strong> <span id="orderTimer">10:00</span></p>
                <p class="summary-note">You have 10 minutes to make changes. After that, the order is treated as confirmed.</p>
                <p><strong>Estimated time:</strong> <asp:Label ID="EstimatedTimeLabel" runat="server" /></p>
                <p><strong>Order number:</strong> <asp:Label ID="OrderNumberLabel" runat="server" /></p>
                <p><asp:Label ID="ConfirmationMessageLabel" runat="server" /></p>
                <asp:Label ID="OrderDetailsLabel" runat="server" CssClass="order-details" />
                <div class="actions">
                    <asp:Button ID="EditOrderButton" runat="server" Text="Edit order" CssClass="btn btn-secondary" CausesValidation="false" OnClick="EditOrderButton_Click" />
                    <asp:Button ID="CancelOrderButton" runat="server" Text="Cancel order" CssClass="btn btn-primary" CausesValidation="false" OnClick="CancelOrderButton_Click" />
                </div>
                <asp:Label ID="OrderStatusLabel" runat="server" CssClass="summary-note" />
                <p class="summary-note">This is a demo ordering system. No online payment has been processed. Payment is made when the order is delivered or collected.</p>
            </asp:Panel>
        </main>
        <asp:HiddenField ID="RemainingSecondsField" runat="server" />
        <script type="text/javascript">
            (function () {
                var timer = document.getElementById("orderTimer");
                var field = document.getElementById("RemainingSecondsField");
                if (!timer || !field || !field.value) return;
                var seconds = parseInt(field.value, 10);
                function updateTimer() {
                    if (seconds < 0) seconds = 0;
                    var mins = Math.floor(seconds / 60);
                    var secs = seconds % 60;
                    timer.textContent = mins + ":" + (secs < 10 ? "0" : "") + secs;
                    var buttons = document.querySelectorAll("input[id$=EditOrderButton], input[id$=CancelOrderButton]");
                    if (seconds === 0) {
                        for (var i = 0; i < buttons.length; i++) buttons[i].disabled = true;
                        timer.textContent = "Time expired";
                        return;
                    }
                    seconds--;
                    window.setTimeout(updateTimer, 1000);
                }
                updateTimer();
            })();
        </script>
        <div class="footer">Corner Slice · Made fresh, one order at a time</div>
    </form>
</body>
</html>
