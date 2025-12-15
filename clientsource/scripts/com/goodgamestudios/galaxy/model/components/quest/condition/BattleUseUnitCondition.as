package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class BattleUseUnitCondition extends AbstractCondition
   {
      
      private var baseID:String;
      
      public function BattleUseUnitCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:String = getItemNamebyBaseID(parseInt(this.baseID));
         return [_loc1_];
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this.baseID]);
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_IncreaseUnits;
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
                  this.baseID = _loc2_[1];
            }
         }
      }
   }
}

