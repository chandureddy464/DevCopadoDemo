public class OpportunityHandler {
    
    public static void oppAfterUpdate(Map<id,Opportunity> oppNewMap, Map<id,opportunity> oppOldMap){
        
        set<id> oppIds = oppOldMap.keySet();
        List<opportunity> oppList = oppNewMap.values();
        
        Map<id,Account> AccMap =new Map<id,account>();
List<Account> accountsToUpdate = new List<Account>();

        
        for(opportunity op:oppList){
            
            if(oppOldMap.get(op.id).stagename!=op.stagename && op.StageName=='closed won'){
                
                
                
      List<Account> accList =[select id,Total_Closed_Won_Count__c from account where id in :oppIds];
                
                //now i have accids and Oppid
                
                for(account acc: accList){
                    
              //     accountsToUpdate.add(acc.Total_Closed_Won_Count__c++);
                    
                 //  accountsToUpdate.add(acc.id);
                }
                
                
                
            }
            

        }
        
        
    }

}