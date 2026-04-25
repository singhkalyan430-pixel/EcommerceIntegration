page 50135 "Ecom Sales Chart"
{
    PageType = CardPart;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            usercontrol(SalesChart; "Microsoft.Dynamics.Nav.Client.BusinessChart")
            {
                ApplicationArea = All;

                trigger AddInReady()
                begin
                    LoadChart();
                end;
            }
        }
    }

    var
        ChartBuf: Record "Business Chart Buffer";

    procedure LoadChart()
    begin
        // 🔥 Reset properly
        ChartBuf.Reset();
        ChartBuf.DeleteAll();
        ChartBuf.Initialize();

        // 🔥 Measure define
        //ChartBuf.AddMeasure('Sales', 1, ChartBuf."Data Type"::Decimal, ChartBuf."Chart Type"::Column);



        ChartBuf.AddColumn('Jan');
        ChartBuf.AddColumn('Feb');
        ChartBuf.AddColumn('Mar');

        // 🔥 Values
        ChartBuf.SetValue('Sales', 1, 10000);
        ChartBuf.SetValue('Sales', 2, 20000);
        ChartBuf.SetValue('Sales', 3, 15000);

        // 🔥 IMPORTANT
        //ChartBuf.LoadChart(CurrPage.SalesChart);
    end;
}