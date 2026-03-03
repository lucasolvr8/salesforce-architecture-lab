@IsTest
private class BookingRollupServiceTest {

    @IsTest
    static void testManualReviewFlagWhenTotalExceedsThreshold() {
        Account a = new Account(Name='A', IsActive__c=true);
        insert a;

        Booking__c b = new Booking__c(Account__c=a.Id, Status__c='Draft');
        insert b;

        // 2 itens somando > 10k
        List<BookingItem__c> items = new List<BookingItem__c>{
            new BookingItem__c(Booking__c=b.Id, Quantity__c=1, UnitPrice__c=6000),
            new BookingItem__c(Booking__c=b.Id, Quantity__c=1, UnitPrice__c=6000)
        };

        Test.startTest();
        insert items;
        Test.stopTest();

        b = [SELECT Total__c, Requires_Manual_Review__c FROM Booking__c WHERE Id = :b.Id];
        System.assert(b.Total__c > 10000, 'Total deveria ser > 10k via roll-up');
        System.assertEquals(true, b.Requires_Manual_Review__c, 'Flag deveria estar ligada');
    }
}