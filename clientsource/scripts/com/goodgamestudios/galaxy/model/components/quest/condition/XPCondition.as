package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class XPCondition extends AbstractCondition
   {
      
      private var xpType:String;
      
      public function XPCondition()
      {
         super();
      }
      
      override public function getConditionTextID() : String
      {
         var _loc1_:String = createTextIDbyParams([this.xpType]);
         var _loc2_:String = this.xpType ? "_" + this.xpType.toLowerCase() : "";
         return _loc1_ + _loc2_;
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
                  this.xpType = _loc2_[1];
            }
         }
      }
      
      override public function get symbol() : Class
      {
         return IconXPMilitary;
      }
   }
}

