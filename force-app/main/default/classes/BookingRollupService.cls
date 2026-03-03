public with sharing class BookingRollupService {

    public static void refreshManualReviewFlag(
        List<BookingItem__c> newList,
        Map<Id, BookingItem__c> oldMap,
        Boolean isDelete
    ) {
        Set<Id> bookingIds = new Set<Id>();

        if (isDelete) {
            if (oldMap != null) {
                for (BookingItem__c it : oldMap.values()) {
                    if (it.Booking__c != null) bookingIds.add(it.Booking__c);
                }
            }
        } else {
            if (newList != null) {
                for (BookingItem__c it : newList) {
                    if (it.Booking__c != null) bookingIds.add(it.Booking__c);
                }
            }
            if (oldMap != null && newList != null) {
                for (BookingItem__c it : newList) {
                    BookingItem__c oldIt = oldMap.get(it.Id);
                    if (oldIt != null && oldIt.Booking__c != null && oldIt.Booking__c != it.Booking__c) {
                        bookingIds.add(oldIt.Booking__c);
                    }
                }
            }
        }

        if (bookingIds.isEmpty()) return;
        Map<Id, Decimal> totalsByBooking = new Map<Id, Decimal>();
        for (AggregateResult ar : [
            SELECT Booking__c bookingId, SUM(LineTotal__c) total
            FROM BookingItem__c
            WHERE Booking__c IN :bookingIds
            GROUP BY Booking__c
        ]) {
            totalsByBooking.put(
                (Id) ar.get('bookingId'),
                (Decimal) ar.get('total')
            );
        }

        List<Booking__c> parents = [
            SELECT Id, Requires_Manual_Review__c
            FROM Booking__c
            WHERE Id IN :bookingIds
        ];

        List<Booking__c> toUpdate = new List<Booking__c>();
        for (Booking__c b : parents) {
            Decimal total = totalsByBooking.containsKey(b.Id) ? totalsByBooking.get(b.Id) : 0;
            Boolean needs = total > 10000;

            if (b.Requires_Manual_Review__c != needs) {
                b.Requires_Manual_Review__c = needs;
                toUpdate.add(b);
            }
        }

        if (!toUpdate.isEmpty()) update toUpdate;
    }
}