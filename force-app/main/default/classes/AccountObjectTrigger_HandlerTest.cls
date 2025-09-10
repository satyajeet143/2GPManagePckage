@isTest
public class AccountObjectTrigger_HandlerTest {
    
    @testSetup
    static void setupData() {
        // Create base Accounts for testing
        Account acc1 = new Account(Name = 'Test Account 1', Phone = '1111111111');
        Account acc2 = new Account(Name = 'Test Account 2', Phone = '2222222222');
        insert new List<Account>{acc1, acc2};
        
        // Related contact for acc1
        Contact con1 = new Contact(
            LastName = 'TestContact1',
            Phone = '1111111111',
            AccountId = acc1.Id
        );
        insert con1;
    }
    
    @isTest
    static void testUpdateContactField() {
        // Fetch account and update phone
        Account acc = [SELECT Id, Phone FROM Account WHERE Name = 'Test Account 1' LIMIT 1];
        acc.Phone = '9999999999';
        
        Test.startTest();
        update acc;
        Test.stopTest();
        
        // Assert contact phone updated
        Contact con = [SELECT Phone FROM Contact WHERE AccountId = :acc.Id LIMIT 1];
        System.assertEquals('9999999999', con.Phone, 'Contact phone should match updated Account phone');
    }
    
    @isTest
    static void testPreventDuplicate() {
        Account accDup = new Account(Name = 'Test Account 1', Phone = '3333333333');
        
        Test.startTest();
        Database.SaveResult sr = Database.insert(accDup, false);
        Test.stopTest();
        
        // Assert duplicate prevented
        System.assertEquals(false, sr.isSuccess(), 'Duplicate account should fail');
        System.assert(sr.getErrors()[0].getMessage().contains('Account already exits'),
                      'Error message should indicate duplicate');
    }
    
    @isTest
    static void testCreateRelatedContact() {
        
    }
}