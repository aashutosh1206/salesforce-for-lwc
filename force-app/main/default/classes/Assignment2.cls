public class Assignment2 {
    public static void method1(List<Account> accRec){
        // Q :When an Account is deleted, all related Contacts should also be deleted
        //1. Collect all Account Ids that are being deleted
        //2. Query related Contacts
        //3. Delete related Contacts if any exist
        Set<Id> accIds = new Set<Id>();
        for(Account acc : accRec) {
            accIds.add(acc.Id);
        }
        List<Contact> relatedContacts = [SELECT Id FROM Contact WHERE AccountId IN :accIds];
        if(!relatedContacts.isEmpty()) {
            delete relatedContacts;
        }
    }
    
    public static void method2(List<Account> accRec){
        // Q :When an Account's Email or Phone is updated, 
        // the Email and Phone fields of all related Contacts should also be updated.
        Map<Id,String> addEmail = new Map<Id, string>();
        Map<Id,String> addPhone = new Map<Id, String>();
        for(Account acc : accRec){
            addEmail.put(acc.id,acc.Email__c);
            addPhone.put(acc.id,acc.Phone);
        }
        List<Contact> conlist = [Select id , Lastname , Accountid , Email From Contact where Accountid in :addEmail.keySet()];
        List<Contact> conlist1 = [Select id , Lastname , Accountid , Email From Contact where Accountid in :addPhone.keySet()];
        
        List<contact> Newconlist = new List<Contact>();
        for(Contact con :conlist){
            con.Account_Relaed_Email__c = addEmail.get(con.AccountId);
            Newconlist.add(con);
        }
        update Newconlist;
        
        List<contact> NewconlistPhone = new List<Contact>();
        for(Contact con :conlist1){
            con.Phone = addPhone.get(con.AccountId);
            NewconlistPhone.add(con);
        }
        update NewconlistPhone;
        
     	
    }
	
}