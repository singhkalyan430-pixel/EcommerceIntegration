table 50132 "Ecom Order"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; OrderID; Code[50])
        {
            DataClassification = ToBeClassified;

        }
        field(2; CustomerName; Text[100])
        {
            DataClassification = ToBeClassified;

        }
        field(3; TotalAmount; Decimal)
        {
            DataClassification = ToBeClassified;

        }
        field(4; Status; Option)
        {
            OptionMembers = Pending,Completed,Cancelled;

        }

    }

    keys
    {
        key(PK; OrderID)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}