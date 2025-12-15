package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class BattleObtainResourceOnceCondition extends AbstractCondition
   {
      
      private var ressourceValue:String;
      
      private var ressourceType:String;
      
      public function BattleObtainResourceOnceCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:String = getResourceTextID(this.ressourceType);
         return [parseInt(this.ressourceValue),_loc1_];
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this.ressourceValue,this.ressourceType]);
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
                  this.ressourceValue = _loc2_[1];
                  break;
               case TARGET_B:
                  this.ressourceType = _loc2_[1];
            }
         }
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_CaptureResources;
      }
   }
}

