package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class ResourceProduceCondition extends AbstractCondition
   {
      
      private var resourceType:String;
      
      public function ResourceProduceCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:String = null;
         if(this.resourceType)
         {
            _loc1_ = getResourceTextID(this.resourceType);
            return [_loc1_,requiredValue];
         }
         return [requiredValue];
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this.resourceType]);
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_IncreseResourceProduction;
      }
      
      override public function parseCondition(param1:Array) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         super.parseCondition(param1);
         while(param1.length > 0)
         {
            _loc2_ = getNextKeyValuePair(param1);
            _loc3_ = _loc2_[0] as String;
            switch(_loc3_)
            {
               case TARGET_A:
                  this.resourceType = _loc2_[1];
            }
         }
      }
   }
}

