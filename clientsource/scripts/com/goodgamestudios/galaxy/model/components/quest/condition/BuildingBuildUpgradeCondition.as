package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   
   public class BuildingBuildUpgradeCondition extends AbstractCondition
   {
      
      private var baseID:int;
      
      private var level:int;
      
      public function BuildingBuildUpgradeCondition()
      {
         super();
      }
      
      override public function getConditionTextID() : String
      {
         var _loc1_:String = createTextIDbyParams([this.baseID,this.level]);
         if(this.level == 1)
         {
            return _loc1_ + "_" + Constants_XML_Ids.BUILDING_BUILD;
         }
         return _loc1_ + "_" + Constants_XML_Ids.BUILDING_UPGRADE;
      }
      
      override public function get symbol() : Class
      {
         if(this.level == 1)
         {
            return Info_QuestCondition_BuildBuilding;
         }
         return Info_QuestCondition_UpgradeBuilding;
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:String = this.baseID + Constants_XML_Ids.BUILDING_NAME;
         if(this.level == 1)
         {
            return [_loc1_];
         }
         return [this.level,_loc1_];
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
                  this.baseID = parseInt(_loc2_[1]);
                  break;
               case TARGET_B:
                  this.level = parseInt(_loc2_[1]);
            }
         }
      }
   }
}

