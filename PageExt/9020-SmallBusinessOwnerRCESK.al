pageextension 90022 "Small Business Owner RC" extends "Small Business Owner RC"//9020
{
    actions
    {
        //<<Ticket#4395
        modify("Sales P&rices")
        {
            Visible = false;
        }
        modify("Sales &Line Discounts")
        {
            Visible = false;
        }
        addafter("Sales Price &Worksheet")
        {
            action("Prices ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales P&rices';
                Image = SalesPrices;
                RunObject = Page "Sales Prices ESK";
                ToolTip = 'View or edit special sales prices that you grant when certain conditions are met, such as customer, quantity, or ending date. The price agreements can be for individual customers, for a group of customers, for all customers or for a campaign.';
            }
            action("Sales Line Discounts ESK")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sales &Line Discounts';
                Image = SalesLineDisc;
                RunObject = Page "Sales Line Discounts ESK";
                ToolTip = 'View the sales line discounts that are available. These discount agreements can be for individual customers, for a group of customers, for all customers or for a campaign.';
            }
        }
        //>>Ticket#4395
    }
}