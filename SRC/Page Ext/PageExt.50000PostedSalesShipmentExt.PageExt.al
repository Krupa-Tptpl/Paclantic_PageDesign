pageextension 50000 PostedSalesShipment_Ext extends "Posted Sales Shipment"
{
    actions
    {
        moveafter("&Print"; "Shipping Delivery Note")
        moveafter("&Print"; "&Navigate")
        // moveafter("Shipping Packing List"; MergePDFAPI)
        // moveafter(MergePDFAPI; SendAttachmentOnMail)
        moveafter("Shipping Packing List"; Label)
    }
}
