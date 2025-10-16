table 90013 "Purchase Line Discount ESK"
{
    Caption = 'Purchase Line Discount';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            NotBlank = true;
            TableRelation = Item;

            trigger OnValidate()
            begin
                if "Item No." <> xRec."Item No." then begin
                    "Unit of Measure Code" := '';
                    "Variant Code" := '';
                end;
            end;
        }
        field(2; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            NotBlank = true;
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                if Vend.Get("Vendor No.") then
                    "Currency Code" := Vend."Currency Code";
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
            end;
        }
        field(5; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;
        }
        field(11; "Minimum Quantity"; Decimal)
        {
            Caption = 'Minimum Quantity';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
        }
        field(15; "Ending Date"; Date)
        {
            Caption = 'Ending Date';

            trigger OnValidate()
            begin
                Validate("Starting Date");
            end;
        }
        field(5400; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
        }
        field(5700; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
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
        key(KeyFK1; "Item No.", "Vendor No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
        {
        }
        key(Key2; "Vendor No.", "Item No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        CheckPurchlineDiscountOldKey();
        TestField("Vendor No.");
        TestField("Item No.");
    end;

    trigger OnRename()
    begin
        TestField("Vendor No.");
        TestField("Item No.");
    end;

    trigger OnModify()
    begin
        CheckPurchlineDiscountOldKey();
    end;

    procedure CheckPurchlineDiscountOldKey()
    var
        PurchasePriceESK: Record "Purchase Line Discount ESK";
    begin
        PurchasePriceESK.SetCurrentKey("Item No.", "Vendor No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity");
        PurchasePriceESK.SetRange("Item No.", "Item No.");
        PurchasePriceESK.SetRange("Vendor No.", "Vendor No.");
        PurchasePriceESK.SetRange("Starting Date", "Starting Date");
        PurchasePriceESK.SetRange("Currency Code", "Currency Code");
        PurchasePriceESK.SetRange("Variant Code", "Variant Code");
        PurchasePriceESK.SetRange("Unit of Measure Code", "Unit of Measure Code");
        PurchasePriceESK.SetRange("Minimum Quantity", "Minimum Quantity");
        PurchasePriceESK.SetFilter("Entry No.", '<>%1', Rec."Entry No.");
        OnBeforeCheckPurchaseLineDiscount(Rec, PurchasePriceESK);
        if not PurchasePriceESK.IsEmpty() then
            Error(Text001Lbl, "Item No.", "Vendor No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPurchaseLineDiscount(Rec: Record "Purchase Line Discount ESK"; var PurchaseLineDiscountESK: Record "Purchase Line Discount ESK")
    begin
    end;

    var
        Vend: Record Vendor;
        Text000Lbl: Label '%1 cannot be after %2', Comment = '%1 and %2';
        Text001Lbl: Label 'The combination of Item No %1, Vendor No. %2,Starting Date %3,Currrency %4,Variant %5,Unit of measure %6,Minimum Quantity %7, already exists.', Comment = '%1, %2, %3, %4, %5, %6, %7';
}