package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   
   public class UnitsRecrutePreferredCondition extends AbstractCondition implements IDynamicCondition
   {
      
      private var dynamicUnitBaseID:int;
      
      public function UnitsRecrutePreferredCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         return [this.dynamicUnitBaseID + Constants_XML_Ids.UNIT_NAME];
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this.dynamicUnitBaseID]);
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_IncreaseUnits;
      }
      
      public function setDynamicParam(param1:Object) : void
      {
         requiredValue = param1.R;
         this.dynamicUnitBaseID = param1.D[0];
      }
   }
}

