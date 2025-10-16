pageextension 90020 "Campaign List" extends "Campaign List"//5087
{

    actions
    {
        modify("Sales &Prices")
        {
            Visible = false;
        }
        addafter("Sales &Prices")
        {
            action("Sales &Prices ESK")
            {
                ApplicationArea = RelationshipMgmt;
                Caption = 'Sales &Prices';
                ToolTip = 'Définir comment établir des accords de prix de vente. Ces prix de vente peuvent être pour des clients , pour un groupe de clients, pour tous les clients ou pour une campagne.';
                Image = SalesPrices;

                trigger OnAction()
                var
                    SalesPrice: Record "Sales Price ESK";
                begin
                    SalesPrice.SetCurrentKey("Sales Type", "Sales Code");
                    SalesPrice.SetRange("Sales Type", SalesPrice."Sales Type"::Campaign);
                    SalesPrice.SetRange("Sales Code", Rec."No.");
                    Page.Run(Page::"Sales Prices ESK", SalesPrice);
                end;
            }
        }
        modify("Sales &Prices_Promoted")
        {
            Visible = false;
        }
        addafter("Sales &Prices_Promoted")
        {
            actionref(Sales_Prices_ESK_Promoted; "Sales &Prices ESK")
            {
            }
        }
        modify("Sales &Line Discounts")
        {
            Visible = false;
        }
        addafter("Sales &Line Discounts")
        {
            action("Sales &Line Discounts ESK")
            {
                ApplicationArea = RelationshipMgmt;
                Caption = 'Sales &Line Discounts';
                Image = SalesLineDisc;

                trigger OnAction()
                var
                    SalesLineDiscount: Record "Sales Line Discount ESK";
                begin
                    SalesLineDiscount.SetCurrentKey("Sales Type", "Sales Code");
                    SalesLineDiscount.SetRange("Sales Type", SalesLineDiscount."Sales Type"::Campaign);
                    SalesLineDiscount.SetRange("Sales Code", Rec."No.");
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
            actionref(Sales_Line_Discounts_ESK_Promoted; "Sales &Line Discounts ESK") { }
        }
    }
}

