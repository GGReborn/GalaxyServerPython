package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   
   public class UnitsRecruteSuddenlyCondition extends AbstractCondition
   {
      
      public var unitBaseId:int;
      
      public function UnitsRecruteSuddenlyCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         return [requiredValue,this.unitBaseId + Constants_XML_Ids.UNIT_NAME];
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this.unitBaseId]);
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
                  this.unitBaseId = parseInt(_loc2_[1]);
            }
         }
      }
   }
}

