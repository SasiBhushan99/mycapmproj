using { cuid ,managed } from '@sap/cds/common';
namespace capm.db;
type Name : String(50);
type gender  : String enum{
    Male = 'M';
    Female = 'F';
    others = 'O';
};
type add :String(100);
entity employee : cuid ,managed {
    key ID : Integer;
    firstName: Name;
    lastName: Name;
    gender: gender;
    department : String(30);
    JoiningDate: Date;
    address: Association to  addr;
}
entity addr : managed {
    key id : Integer;
    empid: Association to one employee on empid.address = $self;
    addline1 : add;
    addline2: add;
    pincode: Int16;
}



