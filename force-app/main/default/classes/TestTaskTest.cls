@isTest
public class TestTaskTest {
    
    @testSetup
    static void setupData() {
        // Insert some accounts for testing
        List<Account> accList = new List<Account>();
        for(Integer i = 0; i < 3; i++) {
            accList.add(new Account(Name = 'New LWC Account2025_' + i));
        }
        insert accList;
    }
    
    @isTest
    static void testGetAccountRecord() {
        Test.startTest();
        List<Account> results = TestTask.getAccountRecord();
        Test.stopTest();
        
        System.assertNotEquals(0, results.size(), 'Should return some account records');
        System.assert(results[0].Name.contains('New LWC Account2025'), 
                      'Account name should match the query filter');
    }
    
    @isTest
    static void testCreateAccount() {
        Test.startTest();
        Account newAcc = TestTask.createAccount();
        Test.stopTest();
        
        System.assertNotEquals(null, newAcc.Id, 'New Account should be created and have an Id');
        System.assert(newAcc.Name.startsWith('Test New LWC Account'), 
                      'Created Account name should start with expected prefix');
    }
    
       @isTest
    static void testDeleteAccount() {
        // Create a temp account to delete
        Account tempAcc = new Account(Name = 'Delete Me Account');
        insert tempAcc;
        
        Test.startTest();
        TestTask.deleteAccount(tempAcc.Id);
        Test.stopTest();
        
        // ✅ Fix: query Id + IsDeleted field
        List<Account> deletedAcc = [
            SELECT Id, IsDeleted 
            FROM Account 
            WHERE Id = :tempAcc.Id 
            ALL ROWS
        ];
        
        System.assertEquals(true, deletedAcc[0].IsDeleted, 'Account should be deleted');
    }

}