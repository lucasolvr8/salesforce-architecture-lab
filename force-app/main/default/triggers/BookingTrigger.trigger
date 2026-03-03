trigger BookingTrigger on Booking__c (before insert, before update) {
    BookingService.beforeSave(Trigger.new, Trigger.oldMap);
}



