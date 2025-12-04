using {capm.db as db } from '../db/schema';
service empservice {
    entity employee as projection on db.employee;
    entity addr as projection on db.addr;
        
    
}