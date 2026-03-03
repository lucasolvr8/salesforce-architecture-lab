public with sharing class BookingService {

    public static void beforeSave(List<Booking__c> newList, Map<Id, Booking__c> oldMap) {
        if (newList == null || newList.isEmpty()) return;

        validateAccountActive(newList);
        preventDoubleConfirm(newList, oldMap);
    }

    private static void validateAccountActive(List<Booking__c> bookings) {
        Set<Id> accIds = new Set<Id>();
        for (Booking__c b : bookings) {
            if (b.Account__c != null) accIds.add(b.Account__c);
        }
        if (accIds.isEmpty()) return;

        Map<Id, Account> accMap = new Map<Id, Account>([
            SELECT Id, IsActive__c
            FROM Account
            WHERE Id IN :accIds
        ]);

        for (Booking__c b : bookings) {
            if (b.Account__c == null) continue;
            Account a = accMap.get(b.Account__c);
            if (a == null || a.IsActive__c == false) {
                b.addError('Conta inativa. Não é permitido criar/atualizar Booking para conta inativa.');
            }
        }
    }

    private static void preventDoubleConfirm(List<Booking__c> bookings, Map<Id, Booking__c> oldMap) {
        if (oldMap == null) return;

        for (Booking__c b : bookings) {
            if (b.Id == null) continue; 
            Booking__c oldB = oldMap.get(b.Id);
            if (oldB == null) continue;

            // Permitir confirmar apenas se o status anterior não era 'Confirmed'
            if (oldB.Status__c == 'Confirmed' && b.Status__c == 'Confirmed') {
                b.addError('Booking já está Confirmado e não pode ser confirmado novamente.');
            }
        }
    }
}