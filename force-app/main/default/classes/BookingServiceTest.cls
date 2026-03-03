@IsTest
private class BookingServiceTest {

    @IsTest
    static void testAccountInactiveBlocksInsert() {
        Account a = new Account(Name='A', IsActive__c=false);
        insert a;

        Booking__c b = new Booking__c(Account__c=a.Id, Status__c='Draft');
        Test.startTest();
        try {
            insert b;
            System.assert(false, 'Deveria bloquear insert com conta inativa');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('Conta inativa'), 'Mensagem esperada');
        }
        Test.stopTest();
    }

    @IsTest
    static void testPreventDoubleConfirm() {
        Account a = new Account(Name='A', IsActive__c=true);
        insert a;

        Booking__c b = new Booking__c(Account__c=a.Id, Status__c='Confirmed');
        insert b;

        b.Status__c = 'Confirmed';
        Test.startTest();
        try {
            update b;
            System.assert(false, 'Deveria bloquear confirmar novamente');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('já está Confirmado'), 'Mensagem esperada');
        }
        Test.stopTest();
    }

    @IsTest
    static void testBulkInsertDoesNotBreak() {
        Account a = new Account(Name='A', IsActive__c=true);
        insert a;

        List<Booking__c> listB = new List<Booking__c>();
        for (Integer i=0; i<200; i++) {
            listB.add(new Booking__c(Account__c=a.Id, Status__c='Draft'));
        }

        Test.startTest();
        insert listB;
        Test.stopTest();

        System.assertEquals(200, [SELECT COUNT() FROM Booking__c WHERE Account__c = :a.Id]);
    }
}