page 50134 "Ecom Dashboard Part"
{
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = Administration;
    //SourceTable = TableName;
    Caption = '📊 E-Commerce Dashboard';

    layout
    {
        area(Content)
        {
            group(Overview)
            {
                field(TotalOrders; TotalOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Total Orders';
                }
                field(TotalSales; TotalSales)
                {
                    ApplicationArea = All;
                    Caption = 'Total Sales';
                }
                field(PendingOrders; PendingOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Pending Orders';
                }
                field(CompletedOrders; CompletedOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Completed Orders';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        TotalOrders: Integer;
        TotalSales: Decimal;
        PendingOrders: Integer;
        CompletedOrders: Integer;

    trigger OnOpenPage()
    var
        EcomOrder: Record "Ecom Order";
    begin
        TotalOrders := 0;
        TotalSales := 0;
        PendingOrders := 0;
        CompletedOrders := 0;

        TotalOrders := EcomOrder.Count;
        if EcomOrder.FindSet() then
            repeat
                TotalSales += EcomOrder.TotalAmount;

                if EcomOrder.Status = EcomOrder.Status::Pending then
                    PendingOrders += 1
                else if EcomOrder.Status = EcomOrder.Status::Completed then
                    CompletedOrders += 1;
            until EcomOrder.Next() = 0;
    end;
}