pageextension 90010 "Item List ESK" extends "Item List"//31
{
    actions
    {
        modify(Prices_Prices)
        {
            visible = false;
        }
        modify(Prices_LineDiscounts)
        {
            visible = false;
        }
        modify(PricesDiscountsOverview)
        {
            visible = false;
        }
        modify("Sales Price Worksheet")
        {
            visible = false;
        }
        modify("Set Special Prices")
        {
            visible = false;
        }
        modify("Set Special Discounts")
        {
            visible = false;
        }
        modify(PurchPricesDiscountsOverview)
        {
            visible = false;
        }
        addafter(Prices_Prices)
        {
            group(PricesandDiscountsESK)
            {
                action(Prices_PricesESK)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Prices';
                    Image = Price;
                    Scope = Repeater;
                    Visible = not ExtendedPriceEnabled;
                    ToolTip = 'Set up sales prices for the selected item. An item price is automatically used on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    trigger OnAction()
                    begin
                        ShowPricesESK();
                    end;
                }
                action(Prices_LineDiscountsESK)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Discounts';
                    Image = LineDiscount;
                    Scope = Repeater;
                    Visible = not ExtendedPriceEnabled;
                    ToolTip = 'Set up sales discounts for the selected item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    trigger OnAction()
                    begin
                        ShowLineDiscountsESK();
                    end;
                }
            }
        }
        addafter("Set Special Prices")
        {
            action("Set Special Prices ESK")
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
            action("Set Special Discounts ESK")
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
        modify(Prices_Prices_Promoted)
        {
            visible = false;
        }
        modify(Prices_LineDiscounts_Promoted)
        {
            visible = false;
        }
        modify(PricesDiscountsOverview_Promoted)
        {
            visible = false;
        }
        modify("Sales Price Worksheet_Promoted")
        {
            visible = false;
        }
        modify("Set Special Prices_Promoted")
        {
            visible = false;
        }
        modify("Set Special Discounts_Promoted")
        {
            visible = false;
        }
        modify(PurchPricesDiscountsOverview_Promoted)
        {
            visible = false;
        }
        addafter(Prices_Prices_Promoted)
        {
            actionref(Prices_PricesESK_Promoted; Prices_PricesESK) { }
            actionref(Prices_LineDiscountsESK_Promoted; Prices_LineDiscountsESK) { }
            actionref("Set Special Prices ESK_Promoted"; "Set Special Prices ESK") { }
            actionref("Set Special Discounts ESK_Promoted"; "Set Special Discounts ESK") { }
        }
    }
    local procedure ShowLineDiscountsESK()
    var
        SalesLineDiscount: Record "Sales Line Discount ESK";
    begin
        SalesLineDiscount.SetCurrentKey(Type, Code);
        SalesLineDiscount.SetRange(Type, SalesLineDiscount.Type::Item);
        SalesLineDiscount.SetRange(Code, Rec."No.");
        Page.Run(Page::"Sales Line Discounts ESK", SalesLineDiscount);
    end;

    local procedure ShowPricesESK()
    var
        SalesPrice: Record "Sales Price ESK";
    begin
        SalesPrice.SetCurrentKey("Item No.");
        SalesPrice.SetRange("Item No.", Rec."No.");
        Page.Run(Page::"Sales Prices ESK", SalesPrice);
    end;
}
