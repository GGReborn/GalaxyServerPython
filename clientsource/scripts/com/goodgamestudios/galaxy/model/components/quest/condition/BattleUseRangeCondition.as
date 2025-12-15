package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class BattleUseRangeCondition extends AbstractCondition
   {
      
      public function BattleUseRangeCondition()
      {
         super();
      }
      
      override public function parseCondition(param1:Array) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         super.parseCondition(param1);
         while(param1.length > 0)
         {
            _loc2_ = getNextKeyValuePair(param1);
            _loc3_ = _loc2_[0] as String;
            switch(_loc3_)
            {
               case TARGET_A:
                  _loc4_ = parseInt(_loc2_[1]);
                  break;
               case TARGET_B:
                  _loc5_ = _loc2_[1];
            }
         }
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_Battle;
      }
   }
}

