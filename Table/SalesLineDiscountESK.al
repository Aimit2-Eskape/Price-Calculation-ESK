table 90011 "Sales Line Discount ESK"
{
    Caption = 'Sales Line Discount ESK';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            TableRelation = if (Type = const(Item)) Item
            else
            if (Type = const("Item Disc. Group")) "Item Discount Group";

            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if xRec.Code <> Code then begin
                    "Unit of Measure Code" := '';
                    "Variant Code" := '';

                    if Type = Type::Item then
                        if Item.Get(Code) then
                            "Unit of Measure Code" := Item."Sales Unit of Measure"
                end;
            end;
        }
        field(2; "Sales Code"; Code[20])
        {
            Caption = 'Sales Code';
            TableRelation = if ("Sales Type" = const("Customer Disc. Group")) "Customer Discount Group"
            else
            if ("Sales Type" = const(Customer)) Customer
            else
            if ("Sales Type" = const(Campaign)) Campaign;

            trigger OnValidate()
            begin
                if "Sales Code" <> '' then
                    case "Sales Type" of
                        "Sales Type"::"All Customers":
                            Error(Text001Lbl, FieldCaption("Sales Code"));
                        "Sales Type"::Campaign:
                            begin
                                Campaign.Get("Sales Code");
                                "Starting Date" := Campaign."Starting Date";
                                "Ending Date" := Campaign."Ending Date";
                            end;
                    end;
            end;
        }
        field(3; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(4; "Starting Date"; Date)
        {
            Caption = 'Starting Date';

            trigger OnValidate()
            begin
                if ("Starting Date" > "Ending Date") and ("Ending Date" <> 0D) then
                    Error(Text000Lbl, FieldCaption("Starting Date"), FieldCaption("Ending Date"));

                if CurrFieldNo = 0 then
                    exit;
                if "Sales Type" = "Sales Type"::Campaign then
                    Error(Text003Lbl, FieldCaption("Starting Date"), FieldCaption("Ending Date"), FieldCaption("Sales Type"), "Sales Type");
            end;
        }
        field(5; "Line Discount %"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Line Discount %';
            MaxValue = 100;
            MinValue = 0;
        }
        field(13; "Sales Type"; Enum "Sales Discount Type ESK")
        {
            Caption = 'Sales Type';

            trigger OnValidate()
            begin
                if "Sales Type" <> xRec."Sales Type" then
                    Validate("Sales Code", '');
            end;
        }
        field(14; "Minimum Quantity"; Decimal)
        {
            Caption = 'Minimum Quantity';
            MinValue = 0;
        }
        field(15; "Ending Date"; Date)
        {
            Caption = 'Ending Date';

            trigger OnValidate()
            begin
                Validate("Starting Date");

                if CurrFieldNo = 0 then
                    exit;
                if "Sales Type" = "Sales Type"::Campaign then
                    Error(Text003Lbl, FieldCaption("Starting Date"), FieldCaption("Ending Date"), FieldCaption("Sales Type"), "Sales Type");
            end;
        }
        field(21; Type; Enum "Sales Line Discount Type")
        {
            Caption = 'Type';

            trigger OnValidate()
            begin
                if xRec.Type <> Type then
                    Validate(Code, '');
            end;
        }
        field(5400; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = if (Type = const(Item)) "Item Unit of Measure".Code where("Item No." = field(Code));

            trigger OnValidate()
            var
                IsHandled: Boolean;
            begin
                IsHandled := false;
                OnBeforeValidateUnitofMeasureCode(Rec, xRec, IsHandled);
                if IsHandled then
                    exit;

                TestField(Type, Type::Item);
            end;

        }
        field(5700; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = if (Type = const(Item)) "Item Variant".Code where("Item No." = field(Code));

            trigger OnValidate()
            begin
                TestField(Type, Type::Item);
            end;
        }
        field(5701; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(KeyFK1; Type, "Code", "Sales Type", "Sales Code", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
        {
        }
        key(KeyFK2; "Sales Type", "Sales Code", Type, "Code", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; "Sales Type", "Sales Code", "Line Discount %", Type, "Code", "Starting Date", "Ending Date")
        {
        }
    }

    trigger OnInsert()
    var
        IsHandled: Boolean;
    begin
        CheckSalesLineDiscountOldKey();
        if "Sales Type" = "Sales Type"::"All Customers" then
            "Sales Code" := ''
        else
            TestField("Sales Code");
        OnBeforeTestfieldCodeOnInsert(Rec, IsHandled);
        if not IsHandled then
            TestField(Code);

    end;

    trigger OnModify()
    begin
        CheckSalesLineDiscountOldKey();
    end;

    trigger OnRename()
    var
        IsHandled: Boolean;
    begin
        if "Sales Type" <> "Sales Type"::"All Customers" then
            TestField("Sales Code");
        OnBeforeTestfieldCodeOnRename(Rec, IsHandled);
        if not IsHandled then
            TestField(Code);
    end;

    procedure CheckSalesLineDiscountOldKey()
    var
        SalesLineDiscountESK: Record "Sales Line Discount ESK";
    begin
        SalesLineDiscountESK.SetCurrentKey(Type, "Code", "Sales Type", "Sales Code", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity");
        SalesLineDiscountESK.SetRange(Type, Type);
        SalesLineDiscountESK.SetRange("Code", "Code");
        SalesLineDiscountESK.SetRange("Sales Type", "Sales Type");
        SalesLineDiscountESK.SetRange("Sales Code", "Sales Code");
        SalesLineDiscountESK.SetRange("Starting Date", "Starting Date");
        SalesLineDiscountESK.SetRange("Currency Code", "Currency Code");
        SalesLineDiscountESK.SetRange("Variant Code", "Variant Code");
        SalesLineDiscountESK.SetRange("Unit of Measure Code", "Unit of Measure Code");
        SalesLineDiscountESK.SetRange("Minimum Quantity", "Minimum Quantity");
        SalesLineDiscountESK.SetFilter("Entry No.", '<>%1', Rec."Entry No.");
        OnBeforeCheckSalesLineDiscount(Rec, SalesLineDiscountESK);
        if not SalesLineDiscountESK.IsEmpty() then
            Error(Text004Lbl, "Code", "Sales Type", "Sales Code", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity");
    end;

    var
        Campaign: Record Campaign;
        Text000Lbl: Label '%1 cannot be after %2', Comment = '%1 and %2';
        Text001Lbl: Label '%1 must be blank.', Comment = '%1 ';
        Text003Lbl: Label 'You can only change the %1 and %2 from the Campaign Card when %3 = %4.', Comment = '%1 and %2 are Starting Date and Ending Date, %3 is Sales Type and %4 is Campaign';
        Text004Lbl: Label 'The combination of Item No %1, Sales Type %2,Sales code %3,Starting Date %4,Currrency %5,Variant %6,Unit of measure %7,Minimum Quantity %8, already exists.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8, %9';

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestfieldCodeOnInsert(var Rec: Record "Sales Line Discount ESK"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTestfieldCodeOnRename(var Rec: Record "Sales Line Discount ESK"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateUnitofMeasureCode(var SalesLineDiscount: Record "Sales Line Discount ESK"; xSalesLineDiscount: Record "Sales Line Discount ESK"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckSalesLineDiscount(Rec: Record "Sales Line Discount ESK"; var SalesLineDiscountESK: Record "Sales Line Discount ESK")
    begin
    end;
}

