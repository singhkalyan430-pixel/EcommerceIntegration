page 50131 "Ecom Setup Page"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Ecom Setup";

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field("Shopify URL"; Rec."Shopify URL")
                {

                }
                field("API Token"; Rec."API Token")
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