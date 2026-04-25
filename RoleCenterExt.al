pageextension 50134 "Ecom Role Center Ext" extends "Business Manager Role Center"
{
    layout
    {
        addfirst(RoleCenter)
        {

            part(EcomDashboardPart; "Ecom Dashboard Part")
            {
                ApplicationArea = All;
            }
            //KPI Tiles
            part(EcomCue; "Ecom Cue Page")
            {
                ApplicationArea = All;
            }
            //Chart
            part(SalesChart; "Ecom Sales Chart")
            {
                ApplicationArea = All;
            }
            //Recent Orders
            part(RecentOrders; "Ecom Recent Orders")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast(Sections)
        {
            group("E-Commerce")
            {
                action(EcomDashboard)
                {
                    ApplicationArea = All;
                    Caption = 'Dashboard';
                    RunObject = page "Ecom Dashboard";
                }

                action(EcomOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Orders';
                    RunObject = page "Ecom Order";
                }
            }
        }
    }
}