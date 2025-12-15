package com.goodgamestudios.galaxy.model.components.quest.condition
{
   public class BattleDestroyBuildingCondition extends AbstractCondition
   {
      
      private var buildingBaseId:String;
      
      private var buildingType:String;
      
      public function BattleDestroyBuildingCondition()
      {
         super();
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:String = null;
         if(this.buildingBaseId)
         {
            _loc1_ = getItemNamebyBaseID(parseInt(this.buildingBaseId));
            return [_loc1_];
         }
         return super.getConditionTextParams();
      }
      
      override public function getConditionTextID() : String
      {
         var _loc1_:String = this.buildingType ? this.buildingType : "";
         var _loc2_:String = createTextIDbyParams([this.buildingBaseId,this.buildingType]);
         return _loc2_ + _loc1_;
      }
      
      override public function parseCondition(param1:Array) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         super.parseCondition(param1);
         while(param1.length > 0)
         {
            _loc3_ = getNextKeyValuePair(param1);
            _loc2_ = _loc3_[0] as String;
            switch(_loc2_)
            {
               case TARGET_A:
                  this.buildingBaseId = _loc3_[1];
                  break;
               case TARGET_B:
                  this.buildingType = _loc3_[1];
            }
         }
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_Battle;
      }
   }
}

