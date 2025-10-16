codeunit 90014 "Events Mgt."
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Price Calculation Mgt.", 'OnGetHandlerOnAfterFindSetup', '', false, false)]
    local procedure OnGetHandlerOnAfterFindSetup(LineWithPrice: Interface "Line With Price"; var PriceCalculation: Interface "Price Calculation"; var Result: Boolean; var PriceCalculationSetup: Record "Price Calculation Setup")
    begin
        if PriceCalculationSetup.Implementation <> PriceCalculationSetup.Implementation::"Price Calculation ESK" then begin
            PriceCalculationSetup.Implementation := PriceCalculationSetup.Implementation::"Price Calculation ESK";
            Result := true;
        end;
    end;
}
