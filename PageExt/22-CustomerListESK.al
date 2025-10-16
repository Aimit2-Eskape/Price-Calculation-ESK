pageextension 90011 "Customer List ESK" extends "Customer List"//22
{
    actions
    {
        modify(PricesandDiscounts)
        {
            visible = false;
        }
        addafter(PricesandDiscounts)
        {
            group(PricesandDiscountsESK)
            {
                action(Prices_PricesESK)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Prices';
                    Image = Price;
                    Scope = Repeater;
                    ToolTip = 'View or set up different prices for items that you sell to the selected customer. An item price is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';

                    trigger OnAction()
                    begin
                        ShowPricesESK();
                    end;
                }
                action(Prices_LineDiscountsESK)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Line Discounts';
                    Image = LineDiscount;
                    Scope = Repeater;
                    ToolTip = 'View or set up different discounts for items that you sell to the customer. An item discount is automatically granted on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                    trigger OnAction()
                    begin
                        ShowLineDiscountsESK();
                    end;
                }
            }
        }

        modify(Prices_Prices_Promoted)
        {
            Visible = false;
        }
        modify(Prices_LineDiscounts_Promoted)
        {
            Visible = false;
        }
        modify(PriceLists_Promoted)
        {
            Visible = false;
        }
        modify(PriceLines_Promoted)
        {
            Visible = false;
        }
        modify(DiscountLines_Promoted)
        {
            Visible = false;
        }


        addafter(DiscountLines_Promoted)
        {
            actionref(PriceLinesESK_Promoted; Prices_PricesESK) { }
            actionref(LineDiscountsESK_Promoted; Prices_LineDiscountsESK) { }
        }
    }
    local procedure ShowLineDiscountsESK()
    var
        SalesLineDiscount: Record "Sales Line Discount ESK";
    begin
        SalesLineDiscount.SetCurrentKey("Sales Type", "Sales Code");
        SalesLineDiscount.SetRange("Sales Type", SalesLineDiscount."Sales Type"::Customer);
        SalesLineDiscount.SetRange("Sales Code", Rec."No.");
        Page.Run(Page::"Sales Line Discounts ESK", SalesLineDiscount);
    end;


    local procedure ShowPricesESK()
    var
        SalesPrice: Record "Sales Price ESK";
    begin
        SalesPrice.SetCurrentKey("Sales Type", "Sales Code");
        SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::Customer);
        SalesPrice.SetRange("Sales Code", Rec."No.");
        Page.Run(Page::"Sales Prices ESK", SalesPrice);
    end;
}
