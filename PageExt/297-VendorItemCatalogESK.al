pageextension 90025 "Vendor Item Catalog ESK" extends "Vendor Item Catalog"//297
{

    actions
    {
        modify("Purch. Prices")
        {
            Visible = false;
        }
        modify("P&urch. Line Discounts")
        {
            Visible = false;
        }
        modify("Purch. Prices_Promoted")
        {
            Visible = false;
        }
        modify("P&urch. Line Discounts_Promoted")
        {
            Visible = false;
        }
        addfirst("Ve&ndor Item")
        {
            action("Purch. PricesESK")
            {
                ApplicationArea = Planning;
                Caption = 'Purch. Prices';
                Image = Price;
                RunObject = Page "Purchase Prices ESK";
                RunPageLink = "Item No." = field("Item No."),
                "Vendor No." = field("Vendor No.");
                RunPageView = sorting("Item No.", "Vendor No.");
                ToolTip = 'Define purchase price agreements with vendors for specific items.';
            }
            action("P&urch. Line DiscountsESK")
            {
                ApplicationArea = Planning;
                Caption = 'P&urch. Line Discounts';
                Image = LineDiscount;
                RunObject = Page "Purchase Line Discounts ESK";
                RunPageLink = "Item No." = field("Item No."),
                                  "Vendor No." = field("Vendor No.");
                ToolTip = 'Define purchase line discounts with vendors. For example, you may get for a line discount if you buy items from a vendor in large quantities.';
            }
        }
        addfirst(Category_Category4)
        {
            actionref("Purch. PricesESK_Promoted"; "Purch. PricesESK")
            {

            }
            actionref("P&urch. Line DiscountsESK_Promoted"; "P&urch. Line DiscountsESK")
            {

            }
        }
    }
}