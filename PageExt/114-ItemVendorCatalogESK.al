pageextension 90024 "Item Vendor Catalog ESK" extends "Item Vendor Catalog"//114
{
    actions
    {
        modify("Purch. &Prices")
        {
            Visible = false;
        }
        modify("Purch. Line &Discounts")
        {
            Visible = false;
        }
        modify("Purch. &Prices_Promoted")
        {
            Visible = false;
        }
        modify("Purch. Line &Discounts_Promoted")
        {
            Visible = false;
        }

        addfirst("&Item Vendor")
        {
            action("Purch. &PricesESK")
            {
                ApplicationArea = Planning;
                Caption = 'Purch. &Prices';
                Image = Price;
                RunObject = Page "Purchase Prices ESK";
                RunPageLink = "Item No." = field("Item No."),
                                  "Vendor No." = field("Vendor No.");
                RunPageView = sorting("Item No.", "Vendor No.");
                ToolTip = 'Define purchase price agreements with vendors for specific items.';
            }
            action("Purch. Line &DiscountsESK")
            {
                ApplicationArea = Planning;
                Caption = 'Purch. Line &Discounts';
                Image = LineDiscount;
                RunObject = Page "Purchase Line Discounts ESK";
                RunPageLink = "Item No." = field("Item No."),
                                  "Vendor No." = field("Vendor No.");
                RunPageView = sorting("Item No.", "Vendor No.");
                ToolTip = 'Define purchase line discounts with vendors. For example, you may get for a line discount if you buy items from a vendor in large quantities.';
            }
        }
        addlast(Category_Category4)
        {
            actionref("Purch. &PricesESK_Promoted"; "Purch. &PricesESK")
            {
            }
            actionref("Purch. Line &DiscountsESK_Promoted"; "Purch. Line &DiscountsESK")
            {
            }
        }
    }
}