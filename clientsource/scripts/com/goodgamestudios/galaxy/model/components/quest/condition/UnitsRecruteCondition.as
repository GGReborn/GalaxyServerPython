package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   
   public class UnitsRecruteCondition extends AbstractCondition
   {
      
      public var unitBaseId:Number;
      
      public var requiredTechLevel:int;
      
      public function UnitsRecruteCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         if(this.unitBaseId)
         {
            return [this.unitBaseId + Constants_XML_Ids.UNIT_NAME];
         }
         return [];
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams(this.getConditionTextParams());
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_IncreaseUnits;
      }
      
      override public function getImpossibleToSatisfyTextId() : String
      {
         return Constants_XML_Ids.TERMS_REQUIRED_STAGE_TECH_LOCKED + GalaxyToolTipManager.ID_PARAM_SEPERATOR + this.requiredTechLevel;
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
                  this.requiredTechLevel = GalaxyModel.researchData.getRequiredTechLevelToUnlock(Constants_Basic.UNIT_CATEGORY_UNIT,this.unitBaseId);
            }
         }
      }
      
      override protected function checkAndSetPossibility() : void
      {
         isPossibleToSatisfy = GalaxyModel.stationData.techLevel >= this.requiredTechLevel;
      }
   }
}

