pageextension 90012 "Item Card ESK" extends "Item Card"//30
{
    actions
    {

        modify("Set Special Prices")
        {
            visible = false;
        }
        modify("Set Special Discounts")
        {
            visible = false;
        }
        modify(PricesDiscountsOverview)
        {
            visible = false;
        }
        modify(Action86)
        {
            visible = false;
        }
        modify(Action85)
        {
            visible = false;
        }
        modify(PurchPricesDiscountsOverview)
        {
            visible = false;
        }
        addafter("Set Special Prices")
        {
            action("Set Special Prices ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Prices ESK';
                Image = Price;
                Visible = not ExtendedPriceEnabled;
                ToolTip = 'Set up sales prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                trigger OnAction()
                var
                    SalesPrice: Record "Sales Price ESK";
                begin
                    SalesPrice.SetRange("Item No.", Rec."No.");
                    Page.Run(Page::"Sales Prices ESK", SalesPrice);
                end;
            }
            action("Set Special Discounts ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Discounts ESK';
                Image = LineDiscount;
                Visible = not ExtendedPriceEnabled;
                ToolTip = 'Set up sales discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                trigger OnAction()
                var
                    SalesLineDiscount: Record "Sales Line Discount ESK";
                begin
                    SalesLineDiscount.SetCurrentKey(Type, Code);
                    SalesLineDiscount.SetRange(Type, SalesLineDiscount.Type::Item);
                    SalesLineDiscount.SetRange(Code, Rec."No.");
                    Page.Run(Page::"Sales Line Discounts ESK", SalesLineDiscount);
                end;
            }
        }

        addafter(Action86)
        {
            action(Action86ESK)
            {
                ApplicationArea = Suite;
                Caption = 'Purchase Prices';
                Image = Price;
                Visible = not ExtendedPriceEnabled;
                RunObject = Page "Purchase Prices ESK";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
                ToolTip = 'Set up purchase prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
            }
            action(Action85ESK)
            {
                ApplicationArea = Suite;
                Caption = 'Purchase Discounts';
                Image = LineDiscount;
                Visible = not ExtendedPriceEnabled;
                RunObject = Page "Purchase Line Discounts ESK";
                RunPageLink = "Item No." = field("No.");
                ToolTip = 'Set up purchase discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
            }
        }
        modify("Set Special Prices_Promoted")
        {
            Visible = false;
        }
        modify("Set Special Discounts_Promoted")
        {
            Visible = false;
        }
        modify(PricesDiscountsOverview_Promoted)
        {
            Visible = false;
        }
        modify(Action86_Promoted)
        {
            Visible = false;
        }
        modify(Action85_Promoted)
        {
            Visible = false;
        }
        modify(PurchPricesDiscountsOverview_Promoted)
        {
            Visible = false;
        }
        addafter("Set Special Prices_Promoted")
        {
            actionref(SetSpecialPricesESK_Promoted; "Set Special Prices ESK") { }
            actionref(SetSpecialDiscountsESK_Promoted; "Set Special Discounts ESK") { }
            actionref(Action86ESK_Promoted; Action86ESK) { }
            actionref(Action85ESK_Promoted; Action85ESK) { }
        }
    }
}