page 50132 "Ecom Order"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Ecom Order";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(OrderID; Rec."OrderID")
                {

                }
                field(CustomerName; Rec."CustomerName")
                {

                }
                field(TotalAmount; Rec."TotalAmount")
                {

                }
                field(Status; Rec."Status")
                {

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
        myInt: Integer;
}