public class TestTask {
    @AuraEnabled(cacheable=true)
	public static List<Account> getAccountRecord(){

		List<Account> accList = [SELECT Id,Name from Account WHERE Name like '%New LWC Account2025%' LIMIT 5];

		return accList;
	}

	@AuraEnabled
	 public static void deleteAccount(Id accId){
		System.debug('Id is>>> '+accId);
		delete [SELECT Id From Account Where Id =:accId];
	 }
	@AuraEnabled
	 public static Account createAccount(){
		Account ac = new Account(Name='Test New LWC Account'+System.now());
		insert ac;
		return ac;
	 }
}