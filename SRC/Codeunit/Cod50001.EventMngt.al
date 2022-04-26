codeunit 50001 EventMngt
{
    [EventSubscriber(ObjectType::table, database::"Combine Rate Information", 'OnInsertSalesLinefromShippingModule', '', false, false)]
    local procedure ValidateBasePrice(SalesLines: Record "Sales Line"; TotalShippingRateForCustomer: Decimal)
    begin
        SalesLines.Validate("Base Price", TotalShippingRateForCustomer);
        SalesLines.Modify()
    end;

    [EventSubscriber(ObjectType::codeunit, Codeunit::BuyShipment, 'OnInsertSalesLinefromShippingModuleBuyShipment', '', false, false)]
    local procedure ValidateBasePriceBuyShipment(ShippingAmount: Decimal; salesline: Record "Sales Line")
    begin
        salesline.Validate("Base Price", ShippingAmount);
        salesline.Modify()
    end;
}


