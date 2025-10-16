pageextension 90017 "Customer Disc. Groups ESK" extends "Customer Disc. Groups"//512
{
    actions
    {
        modify(SalesLineDiscounts)
        {
            Visible = false;
        }
        addafter(SalesLineDiscounts)
        {
            action(LineDiscountsESK)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Line Discounts';
                Image = SalesLineDisc;
                ToolTip = 'View the sales line discounts that are available. These discount agreements can be for individual customers, for a group of customers, for all customers or for a campaign.';

                trigger OnAction()
                var
                    SalesLineDiscount: Record "Sales Line Discount ESK";
                begin
                    SalesLineDiscount.SetCurrentKey("Sales Type", "Sales Code");
                    SalesLineDiscount.SetRange("Sales Type", SalesLineDiscount."Sales Type"::"Customer Disc. Group");
                    SalesLineDiscount.SetRange("Sales Code", Rec.Code);
                    Page.Run(Page::"Sales Line Discounts ESK", SalesLineDiscount);
                end;
            }
        }
        modify(SalesLineDiscounts_Promoted)
        {
            Visible = false;
        }
        addafter(SalesLineDiscounts_Promoted)
        {
            actionref(LineDiscountsPromoted; LineDiscountsESK) { }
        }
    }
}
