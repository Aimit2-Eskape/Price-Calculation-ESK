pageextension 90014 "Vendor Card ESK" extends "Vendor Card"//26
{
    actions
    {
        modify(Prices)
        {
            Visible = false;
        }
        addafter(Prices)
        {
            action(PricesESK)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Prices';
                Image = Price;
                ToolTip = 'View or set up different prices for items that you buy from the vendor. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
                RunObject = Page "Purchase Prices ESK";
                RunPageLink = "Vendor No." = field("No.");
                RunPageView = sorting("Vendor No.");
            }
        }
        modify(Prices_Promoted)
        {
            Visible = false;
        }
        addafter(Prices_Promoted)
        {
            actionref(PricesESK_Promoted; PricesESK) { }
        }
        modify("Line Discounts")
        {
            Visible = false;
        }
        addafter("Line Discounts")
        {
            action("Line Discounts ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Line Discounts';
                Image = LineDiscount;
                RunObject = Page "Purchase Line Discounts ESK";
                RunPageLink = "Vendor No." = field("No.");
                RunPageView = sorting("Vendor No.");
                ToolTip = 'View or set up different discounts for items that you buy from the vendor. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';

            }
        }
        modify("Line Discounts_Promoted")
        {
            Visible = false;
        }

        addafter("Line Discounts_Promoted")
        {
            actionref(LineDiscountESK_Promoted; "Line Discounts ESK") { }
        }
    }
}