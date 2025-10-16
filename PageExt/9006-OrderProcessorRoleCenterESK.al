pageextension 90027 "Order Processor Role CenterESK" extends "Order Processor Role Center"//9006
{
    actions
    {
        modify("&Prices")
        {
            Visible = false;
        }
        modify("&Line Discounts")
        {
            Visible = false;
        }
        addfirst(Action42)
        {
            action("Prices ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Prices';
                Image = SalesPrices;
                RunObject = Page "Sales Prices ESK";
                ToolTip = 'Set up different prices for items that you sell to the customer. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
            }
            action("Line Discounts ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Line Discounts';
                Image = SalesLineDisc;
                RunObject = Page "Sales Line Discounts ESK";
                ToolTip = 'Set up different discounts for items that you sell to the customer. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
            }
        }
    }
}