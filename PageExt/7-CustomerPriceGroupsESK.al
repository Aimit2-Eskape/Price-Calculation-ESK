pageextension 90016 "Customer Price Groups ESK" extends "Customer Price Groups"//7
{
    actions
    {
        modify(SalesPrices)
        {
            Visible = false;
        }
        addafter(SalesPrices)
        {
            action(PricesESK)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Prices';
                Image = SalesPrices;
                ToolTip = 'Define how to set up sales price agreements. These sales prices can be for individual customers, for a group of customers, for all customers, or for a campaign.';

                trigger OnAction()
                var
                    SalesPrice: Record "Sales Price ESK";
                begin
                    SalesPrice.SetCurrentKey("Sales Type", "Sales Code");
                    SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::"Customer Price Group");
                    SalesPrice.SetRange("Sales Code", Rec.Code);
                    Page.Run(Page::"Sales Prices ESK", SalesPrice);
                end;
            }
        }
        modify(SalesPrices_Promoted)
        {
            Visible = false;
        }
        addafter(PriceLists_Promoted)
        {
            actionref(PricesESK_Promoted; PricesESK) { }
        }
    }
}