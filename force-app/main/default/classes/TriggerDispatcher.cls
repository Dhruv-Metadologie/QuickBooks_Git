public class TriggerDispatcher {
    public static void Run(TriggerHandler handler, System.TriggerOperation triggerEvent) {
        if(handler.IsDisabled())
        return;

        Switch on triggerEvent{

            when BEFORE_INSERT{
                handler.BeforeInsert(Trigger.new);
            } when BEFORE_UPDATE{
                handler.BeforeUpdate(Trigger.newMap, Trigger.oldMap);
            } when BEFORE_DELETE{
                handler.BeforeDelete(Trigger.oldMap);
            } when AFTER_INSERT{
                handler.AfterInsert(Trigger.newMap);
            } when AFTER_UPDATE{
                handler.AfterUpdate(Trigger.newMap, Trigger.oldMap);
            } when AFTER_DELETE{
                handler.AfterDelete(Trigger.oldMap);
            } when AFTER_UNDELETE{
                handler.AfterUndelete(Trigger.newMap);
            }
        }
    }
}
