table 90012 "Purchase Price ESK"
{
    Caption = 'Purchase Price ESK';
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
        field(5; "Direct Unit Cost"; Decimal)
        {
            AutoFormatExpression = Rec."Currency Code";
            AutoFormatType = 2;
            Caption = 'Direct Unit Cost';
            MinValue = 0;
        }
        field(14; "Minimum Quantity"; Decimal)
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
        key(KeyFK2; "Vendor No.", "Item No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Item No.", "Vendor No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity")
        {
        }
    }

    trigger OnInsert()
    begin
        CheckPurchPriceOldKey();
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
        CheckPurchPriceOldKey();
    end;

    procedure CheckPurchPriceOldKey()
    var
        PurchasePriceESK: Record "Purchase Price ESK";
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
        OnBeforeCheckPurchasePrice(Rec, PurchasePriceESK);
        if not PurchasePriceESK.IsEmpty() then
            Error(Text001Lbl, "Item No.", "Vendor No.", "Starting Date", "Currency Code", "Variant Code", "Unit of Measure Code", "Minimum Quantity");
    end;

    var
        Vend: Record Vendor;
        Text000Lbl: Label '%1 cannot be after %2', Comment = '%1 and %2';
        Text001Lbl: Label 'The combination of Item No %1, Vendor No. %2,Starting Date %3,Currrency %4,Variant %5,Unit of measure %6,Minimum Quantity %7, already exists.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8, %9';

    procedure CopyPurchPriceToVendorsPurchPrice(var PurchPrice: Record "Purchase Price ESK"; VendNo: Code[20])
    var
        NewPurchasePrice: Record "Purchase Price ESK";
    begin
        if PurchPrice.FindSet() then
            repeat
                NewPurchasePrice := PurchPrice;
                NewPurchasePrice."Vendor No." := VendNo;
                OnBeforeNewPurchasePriceInsert(NewPurchasePrice, PurchPrice);
                if NewPurchasePrice.Insert() then;
            until PurchPrice.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeNewPurchasePriceInsert(var NewPurchasePrice: Record "Purchase Price ESK"; PurchasePrice: Record "Purchase Price ESK")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPurchasePrice(Rec: Record "Purchase Price ESK"; var SalesPriceESK: Record "Purchase Price ESK")
    begin
    end;
}

