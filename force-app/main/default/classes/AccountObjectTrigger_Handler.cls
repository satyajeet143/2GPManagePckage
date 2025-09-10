public class AccountObjectTrigger_Handler {
    
    // Whenever Account's phone filed is updated then all related contact's phone filed should also get updated with Parent Account's Phone.
    // 
    public static void updateContactField(List<Account> accLis,  map<Id,Account> oldMap){
        
        List<Contact> updatedContact = new List<Contact>();
        Map<Id,Account> accountMap = new Map<Id,Account>();
        Set<Id> accountId = new Set<Id>();
        for(Account ac:accLis){
            if(ac.Phone != oldMap.get(ac.Id).Phone){
                accountMap.put(ac.Id,ac);
            }
        }
        
        List<Contact> contList = [SELECT Id,Name,AccountId,Phone from Contact Where AccountId in:accountMap.keySet()];
        if(!contList.isEmpty()){
            for(Contact c:contList){
                c.Phone = accountMap.get(c.AccountId).Phone;
                updatedContact.add(c);
            }
        }
        update updatedContact;
        System.debug('updatedContact>>>> '+updatedContact);
    } 
    public static void preventDuplicate(List<Account> accList){
        
        Set<String> accNames = new Set<String>();
        for(Account ac:accList){
            accNames.add(ac.Name);
        }
        List<Account> accLists = [SELECT Id,Name from Account Where Name in :accNames];
        
        Map<String,Account> accMap = new Map<String,Account>();
        for(Account a:accLists){
            accMap.put(a.Name,a);
        }
        for(Account act:accList){
            if(accMap.containsKey(act.Name)){
                act.addError('Account already exits'); 
            }
        }
    }
    
    // Trigger to create a related contact of Account with same phone as Account's phone if Custom checkbox filed on Account is checked.
    public static void createRelatedContact(List<Account> accList){
      /*  List<Contact> contList = new List<Contact>();
        for(Account ac:accList){
            if(ac.Custom_CheckBox__c == true){
                Contact c=new Contact();
                c.LastName = 'Test Contact Checkbox';
                c.Phone = ac.Phone;
                c.AccountId = ac.Id;
                contList.add(c);
            }
        }
        
        insert contList;
        System.debug('contList >>>> '+contList);*/
    }
}