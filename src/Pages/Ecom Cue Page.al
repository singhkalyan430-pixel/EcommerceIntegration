page 50133 "Ecom Cue Page"
{
    PageType = CardPart;
    SourceTable = "Ecom Cue";


    layout
    {
        area(Content)
        {
            cuegroup("E-Commerce")
            {
                field("Total Orders"; Rec."Total Orders")
                {
                    ApplicationArea = All;
                    DrillDown = true;


                    trigger OnDrillDown()
                    var
                        EcomOrder: Record "Ecom Order";
                    begin
                        Page.Run(Page::"Ecom Order", EcomOrder);
                    end;
                }
                field("Total Sales"; Rec."Total Sales")
                {

                }
            }
        }
    }
    trigger OnOpenPage()
    var
        EcomOrder: Record "Ecom Order";
        TotalSalesLocal: Decimal;
    begin
        // Get or create record
        if not Rec.Get(1) then begin
            Rec.Init();
            Rec."Primary Key" := 1;
            Rec.Insert();
        end;

        // 🔥 ALWAYS USE LOCAL VARIABLE (BEST PRACTICE)
        TotalSalesLocal := 0;

        Rec."Total Orders" := EcomOrder.Count;

        if EcomOrder.FindSet() then
            repeat
                TotalSalesLocal += EcomOrder.TotalAmount;
            until EcomOrder.Next() = 0;

        // assign AFTER calculation
        Rec."Total Sales" := TotalSalesLocal;

        Rec.Modify(true);
    end;
}