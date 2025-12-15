package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class SpyCondition extends AbstractCondition
   {
      
      private var spyTarget:String;
      
      private var baseType:String;
      
      public function SpyCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         return null;
      }
      
      override public function getConditionTextID() : String
      {
         var _loc1_:String = createTextIDbyParams([this.spyTarget,this.baseType]);
         var _loc2_:String = this.spyTarget ? "_" + this.spyTarget.toLocaleLowerCase() : "";
         _loc2_ = this.baseType ? "_" + this.baseType.toLocaleLowerCase() : "";
         return _loc1_ + _loc2_;
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_Spy;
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
                  this.spyTarget = _loc2_[1];
                  break;
               case TARGET_B:
                  this.baseType = _loc2_[1];
            }
         }
      }
   }
}

