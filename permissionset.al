permissionset 90010 "Eskape Price Calc"
{
    Access = Internal;
    Assignable = true;
    Caption = 'All permissions', Locked = true;

    Permissions =
         codeunit "CopyFromToPriceListLine ESK" = X,
         codeunit "Events Mgt." = X,
         codeunit "Price Calculation V15 ESK" = X,
         codeunit "Purch. Price Calc. Mgt. ESK" = X,
         codeunit "Sales Price Calc. Mgt. ESK" = X,
         page "Get Purchase Line Disc. ESK" = X,
         page "Get Purchase Price ESK" = X,
         page "Get Sales Line Disc. ESK" = X,
         page "Get Sales Price ESK" = X,
         page "Purchase Line Discounts ESK" = X,
         page "Purchase Prices ESK" = X,
         page "Sales Line Discounts ESK" = X,
         page "Sales Prices ESK" = X,
         table "Purchase Line Discount ESK" = X,
         table "Purchase Price ESK" = X,
         table "Sales Line Discount ESK" = X,
         table "Sales Price ESK" = X,
         tabledata "Purchase Line Discount ESK" = RIMD,
         tabledata "Purchase Price ESK" = RIMD,
         tabledata "Sales Line Discount ESK" = RIMD,
         tabledata "Sales Price ESK" = RIMD;
}