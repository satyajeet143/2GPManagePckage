trigger AccountObjectTrigger on Account (after update,before insert,after insert) {
    
    if(Trigger.isAfter && Trigger.isUpdate){
        AccountObjectTrigger_Handler.updateContactField(Trigger.new, Trigger.oldMap);
    }
    if(Trigger.isBefore && Trigger.isInsert){
        AccountObjectTrigger_Handler.preventDuplicate(Trigger.new);
    }
    if(Trigger.isAfter && Trigger.isInsert){
        AccountObjectTrigger_Handler.createRelatedContact(Trigger.new);
    }
}