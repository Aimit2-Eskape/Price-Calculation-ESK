pageextension 90026 "Vendor Item List ESK" extends "Vendor Item List"//298
{

    actions
    {
        modify("Purch. Prices")
        {
            Visible = false;
        }
        modify("Purch. Line Discounts")
        {
            Visible = false;
        }
        addfirst("Vendor Item")
        {
            action("Purch. PricesESK")
            {
                ApplicationArea = Suite;
                Caption = 'Purch. Prices';
                Image = Price;
                RunObject = Page "Purchase Prices ESK";
                RunPageLink = "Item No." = field("Item No."),
                                  "Vendor No." = field("Vendor No.");
                RunPageView = sorting("Item No.", "Vendor No.");
                ToolTip = 'Define purchase price agreements with vendors for specific items.';
            }
            action("Purch. Line DiscountsESK")
            {
                ApplicationArea = Suite;
                Caption = 'Purch. Line Discounts';
                Image = LineDiscount;
                RunObject = Page "Purchase Line Discounts ESK";
                RunPageLink = "Item No." = field("Item No."),
                                  "Vendor No." = field("Vendor No.");
                ToolTip = 'Define purchase line discounts with vendors. For example, you may get for a line discount if you buy items from a vendor in large quantities.';
            }
        }
    }

}