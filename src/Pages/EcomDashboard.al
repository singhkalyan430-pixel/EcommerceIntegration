page 50120 "Ecom Dashboard"
{
    PageType = CardPart;
    ApplicationArea = All;
    Caption = '📊 E-Commerce Dashboard';
    //SourceTable = "Ecom Cue";

    layout
    {
        area(Content)
        {
            cuegroup("Overview")
            {
                ShowCaption = true;
                field(TotalOrders; TotalOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Total Orders';
                    Style = Favorable;
                    StyleExpr = true;
                    //Image = Cue;

                    trigger OnDrillDown()
                    var
                        EcomOrder: Record "Ecom Order";
                    begin
                        Page.Run(Page::"Ecom Order", EcomOrder);
                    end;
                }

                field(TotalSales; TotalSales)
                {
                    ApplicationArea = All;
                    Caption = 'Total Sales';
                    Style = Strong;
                    StyleExpr = true;
                    //Image = Cue;
                    AutoFormatType = 1;
                }

                field(PendingOrders; PendingOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Pending Orders';
                    Style = Attention;
                    StyleExpr = PendingOrders > 0;
                    //Image = Cue;
                }

                field(CompletedOrders; CompletedOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Completed Orders';
                    Style = Favorable;
                    StyleExpr = CompletedOrders > 0;
                    //Image = Cue;
                }
                field(CancelledOrders; CancelledOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Cancelled Orders';
                    Style = Unfavorable;
                    StyleExpr = CancelledOrders > 0;
                    //Image = Cue;
                }
            }
        }
    }

    var
        TotalOrders: Integer;
        TotalSales: Decimal;
        PendingOrders: Integer;
        CompletedOrders: Integer;
        CancelledOrders: Integer;

    trigger OnOpenPage()
    var
        EcomOrder: Record "Ecom Order";
    begin
        // ✅ RESET CORRECT WAY
        TotalOrders := 0;
        TotalSales := 0;
        PendingOrders := 0;
        CompletedOrders := 0;
        CancelledOrders := 0;
        TotalOrders := EcomOrder.Count;

        if EcomOrder.FindSet() then
            repeat
                TotalSales += EcomOrder.TotalAmount;

                if EcomOrder.Status = EcomOrder.Status::Pending then
                    PendingOrders += 1;

                if EcomOrder.Status = EcomOrder.Status::Completed then
                    CompletedOrders += 1;

                if EcomOrder.Status = EcomOrder.Status::Cancelled then
                    CancelledOrders += 1;

            until EcomOrder.Next() = 0;
    end;
}