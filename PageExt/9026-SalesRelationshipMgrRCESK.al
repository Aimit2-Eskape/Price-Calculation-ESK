pageextension 90023 "Sales & Relationship Mgr. RC" extends "Sales & Relationship Mgr. RC"//9026
{

    actions
    {
        //<<Ticket#4395
        modify("Sales &Prices")
        {
            Visible = false;
        }
        modify("Sales Line &Discounts")
        {
            Visible = false;
        }
        addfirst("Sales Prices")
        {
            action("Sales Prices ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Prices';
                Image = SalesPrices;
                RunObject = Page "Sales Prices ESK";
                ToolTip = 'Define how to set up sales price agreements. These sales prices can be for individual customers, for a group of customers, for all customers, or for a campaign.';
            }
            action("Sales Line Discounts ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales Line &Discounts';
                Image = SalesLineDisc;
                RunObject = Page "Sales Line Discounts ESK";
                ToolTip = 'View or edit sales line discounts that you grant when certain conditions are met, such as customer, quantity, or ending date. The discount agreements can be for individual customers, for a group of customers, for all customers or for a campaign.';
            }
        }
        //>>Ticket#4395
    }


}