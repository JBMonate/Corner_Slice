using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _38948087_Magagula
{
    public partial class WebForm1 : Page
    {
        private static readonly Dictionary<string, decimal> ToppingPrices = new Dictionary<string, decimal>
        {
            { "Extra cheese", 12m }, { "Mushrooms", 8m }, { "Olives", 8m },
            { "Jalapeños", 8m }, { "Bacon", 15m }, { "Pineapple", 8m }
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                OrderMethodList.SelectedValue = "Delivery";
                AddressPanel.Visible = true;
                QuantityTextBox.Text = "1";
                TipTextBox.Text = "0";
            }
        }

        protected void OrderMethodList_SelectedIndexChanged(object sender, EventArgs e)
        {
            AddressPanel.Visible = OrderMethodList.SelectedValue == "Delivery";
            AddressError.Text = "";
        }

        protected void PlaceOrderButton_Click(object sender, EventArgs e)
        {
            ClearMessages();
            ErrorPanel.Visible = false;
            ConfirmationPanel.Visible = false;
            OrderStatusLabel.Text = "";

            int quantity;
            decimal tip;
            bool valid = true;

            if (string.IsNullOrWhiteSpace(CustomerNameTextBox.Text))
            {
                NameError.Text = "Please enter your name.";
                valid = false;
            }

            string phone = PhoneTextBox.Text.Trim();
            string digits = new string(phone.Where(char.IsDigit).ToArray());
            if (digits.Length < 9 || digits.Length > 15)
            {
                PhoneError.Text = "Enter a valid contact number.";
                valid = false;
            }

            if (!int.TryParse(QuantityTextBox.Text, out quantity) || quantity < 1 || quantity > 10)
            {
                QuantityError.Text = "Choose a quantity between 1 and 10.";
                valid = false;
                quantity = 1;
            }

            if (OrderMethodList.SelectedValue == "Delivery" && string.IsNullOrWhiteSpace(AddressTextBox.Text))
            {
                AddressError.Text = "A delivery address is needed.";
                valid = false;
            }

            if (!decimal.TryParse(TipTextBox.Text, NumberStyles.Number, CultureInfo.InvariantCulture, out tip) || tip < 0 || tip > 500)
            {
                TipError.Text = "Enter a tip from R0 to R500.";
                valid = false;
                tip = 0;
            }

            if (!valid)
            {
                ErrorLabel.Text = "Please check the highlighted details before placing your order.";
                ErrorPanel.Visible = true;
                return;
            }

            decimal basePrice = GetBasePrice(SizeList.SelectedValue);
            decimal pizzaExtra = GetPizzaExtra(PizzaTypeList.SelectedValue);
            decimal crustPrice = GetCrustPrice(CrustList.SelectedValue);
            List<string> selectedToppings = ToppingsList.Items.Cast<ListItem>()
                .Where(item => item.Selected)
                .Select(item => item.Value)
                .ToList();
            decimal toppingsPrice = selectedToppings.Sum(item => ToppingPrices[item]);

            decimal onePizza = basePrice + pizzaExtra + crustPrice + toppingsPrice;
            decimal foodTotal = onePizza * quantity;
            decimal deliveryFee = OrderMethodList.SelectedValue == "Delivery" ? 25m : 0m;
            decimal total = foodTotal + deliveryFee + tip;

            string orderNumber = "CS" + DateTime.Now.ToString("yyMMdd") + "-" + Guid.NewGuid().ToString("N").Substring(0, 5).ToUpperInvariant();
            string toppingText = selectedToppings.Count == 0 ? "No extra toppings" : string.Join(", ", selectedToppings);
            string methodText = OrderMethodList.SelectedValue == "Delivery" ? "Delivery" : "Collection";
            string addressText = OrderMethodList.SelectedValue == "Delivery" ? AddressTextBox.Text.Trim() : "Collect at the store";
            string instructions = string.IsNullOrWhiteSpace(InstructionsTextBox.Text) ? "None" : InstructionsTextBox.Text.Trim();

            OrderNumberLabel.Text = orderNumber;
            DateTime orderDeadline = DateTime.Now.AddMinutes(10);
            Session["CornerSliceOrderDeadline"] = orderDeadline;
            RemainingSecondsField.Value = "600";
            EstimatedTimeLabel.Text = OrderMethodList.SelectedValue == "Delivery"
                ? DateTime.Now.AddMinutes(40).ToString("h:mm tt") + " (about 35-45 minutes)"
                : DateTime.Now.AddMinutes(25).ToString("h:mm tt") + " (about 20-30 minutes)";
            OrderFormPanel.Visible = false;
            ConfirmationMessageLabel.Text = "Thanks " + HttpUtility.HtmlEncode(CustomerNameTextBox.Text.Trim()) + ". Your " + methodText.ToLowerInvariant() + " order summary is ready.";
            OrderDetailsLabel.Text =
                "Pizza: " + PizzaTypeList.SelectedValue + " (" + SizeList.SelectedValue + ")\n" +
                "Crust: " + CrustList.SelectedItem.Text + "\n" +
                "Toppings: " + toppingText + "\n" +
                "Quantity: " + quantity + "\n" +
                "Price per pizza: " + Money(onePizza) + "\n" +
                "Pizza subtotal: " + Money(foodTotal) + "\n" +
                methodText + ": " + Money(deliveryFee) + "\n" +
                "Tip: " + Money(tip) + "\n" +
                "Total to pay: " + Money(total) + "\n" +
                "Contact: " + HttpUtility.HtmlEncode(phone) + "\n" +
                "Address / collection: " + HttpUtility.HtmlEncode(addressText) + "\n" +
                "Payment: " + PaymentList.SelectedItem.Text + "\n" +
                "Instructions: " + HttpUtility.HtmlEncode(instructions);

            ConfirmationPanel.Visible = true;
        }

        protected void EditOrderButton_Click(object sender, EventArgs e)
        {
            DateTime deadline = Session["CornerSliceOrderDeadline"] is DateTime
                ? (DateTime)Session["CornerSliceOrderDeadline"] : DateTime.MinValue;

            if (DateTime.Now > deadline)
            {
                OrderStatusLabel.Text = "The 10-minute editing period has ended. Please contact the store if you need to change this order.";
                EditOrderButton.Enabled = false;
                CancelOrderButton.Enabled = false;
                return;
            }

            OrderFormPanel.Visible = true;
            ConfirmationPanel.Visible = false;
        }

        protected void CancelOrderButton_Click(object sender, EventArgs e)
        {
            DateTime deadline = Session["CornerSliceOrderDeadline"] is DateTime
                ? (DateTime)Session["CornerSliceOrderDeadline"] : DateTime.MinValue;

            if (DateTime.Now > deadline)
            {
                OrderStatusLabel.Text = "The 10-minute cancellation period has ended. Please contact the store.";
                EditOrderButton.Enabled = false;
                CancelOrderButton.Enabled = false;
                return;
            }

            Session.Remove("CornerSliceOrderDeadline");
            ConfirmationPanel.Visible = false;
            OrderFormPanel.Visible = true;
            ClearButton_Click(sender, e);
            ErrorPanel.Visible = false;
            OrderStatusLabel.Text = "Your order has been cancelled.";
        }

        protected void ClearButton_Click(object sender, EventArgs e)
        {
            CustomerNameTextBox.Text = "";
            PhoneTextBox.Text = "";
            AddressTextBox.Text = "";
            InstructionsTextBox.Text = "";
            QuantityTextBox.Text = "1";
            TipTextBox.Text = "0";
            PizzaTypeList.SelectedIndex = 0;
            SizeList.SelectedValue = "Medium";
            CrustList.SelectedValue = "Thin";
            PaymentList.SelectedIndex = 0;
            OrderMethodList.SelectedValue = "Delivery";
            foreach (ListItem item in ToppingsList.Items) item.Selected = false;
            AddressPanel.Visible = true;
            ConfirmationPanel.Visible = false;
            OrderFormPanel.Visible = true;
            ErrorPanel.Visible = false;
            ClearMessages();
        }

        private decimal GetBasePrice(string size)
        {
            switch (size)
            {
                case "Small": return 69m;
                case "Large": return 129m;
                default: return 99m;
            }
        }

        private decimal GetPizzaExtra(string pizza)
        {
            switch (pizza)
            {
                case "Classic Pepperoni": return 12m;
                case "BBQ Chicken": return 18m;
                case "Vegetarian": return 8m;
                default: return 0m;
            }
        }

        private decimal GetCrustPrice(string crust)
        {
            switch (crust)
            {
                case "Thick": return 8m;
                case "Stuffed": return 18m;
                default: return 0m;
            }
        }

        private string Money(decimal amount)
        {
            return amount.ToString("C2", CultureInfo.GetCultureInfo("en-ZA"));
        }

        private void ClearMessages()
        {
            NameError.Text = "";
            PhoneError.Text = "";
            AddressError.Text = "";
            QuantityError.Text = "";
            TipError.Text = "";
        }
    }
}
