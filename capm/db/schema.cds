namespace capm.db;
using { cuid ,managed } from '@sap/cds/common';

type Name : String(50);
type gender  : String enum{
    Male = 'M';
    Female = 'F';
    others = 'O';
};
entity employee : cuid ,managed {
    key ID : Integer;
    firstName: Name;
    lastName: Name;
    gender: gender;
    department : String(30);
    JoiningDate: Date;
}
entity address :  {
    key id : Integer;
    addressline1 : String(100);
    
}



