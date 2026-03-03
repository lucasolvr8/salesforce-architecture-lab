trigger BookingItemTrigger on BookingItem__c (after insert, after update, after delete, after undelete) {
    BookingRollupService.refreshManualReviewFlag(Trigger.new, Trigger.oldMap, Trigger.isDelete);
}