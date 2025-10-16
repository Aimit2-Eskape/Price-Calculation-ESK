pageextension 90018 "Item Disc. Groups ESK" extends "Item Disc. Groups"//513
{
    actions
    {
        modify("Sales &Line Discounts")
        {
            Visible = false;
        }
        addafter("Sales &Line Discounts")
        {
            action("Sales Line Discounts ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Line Discounts';
                Image = SalesLineDisc;
                ToolTip = 'View the sales line discounts that are available. These discount agreements can be for individual customers, for a group of customers, for all customers or for a campaign.';

                trigger OnAction()
                var
                    SalesLineDiscount: Record "Sales Line Discount ESK";
                begin
                    SalesLineDiscount.SetCurrentKey(Type, Code);
                    SalesLineDiscount.SetRange(Type, SalesLineDiscount.Type::"Item Disc. Group");
                    SalesLineDiscount.SetRange(Code, Rec.Code);
                    Page.Run(Page::"Sales Line Discounts ESK", SalesLineDiscount);
                end;
            }
        }
        modify("Sales &Line Discounts_Promoted")
        {
            Visible = false;
        }
        addafter("Sales &Line Discounts_Promoted")
        {
            actionref(LineDiscountsESKPromoted; "Sales Line Discounts ESK") { }
        }
    }
}