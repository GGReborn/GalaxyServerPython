package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class AlliDonateCondition extends AbstractCondition
   {
      
      private var resourceType:String;
      
      public function AlliDonateCondition()
      {
         super();
      }
      
      override public function getImpossibleToSatisfyTextId() : String
      {
         return Constants_XML_Ids.TERMS_REQUIRED_ALLIANCE_LOCKED;
      }
      
      override public function getConditionTextID() : String
      {
         return createTextIDbyParams([this.resourceType]);
      }
      
      override protected function checkAndSetPossibility() : void
      {
         isPossibleToSatisfy = GalaxyModel.ownAllianceData.playerIsAllied;
      }
      
      override public function getConditionTextParams() : Array
      {
         var _loc1_:String = getResourceTextID(this.resourceType);
         return [_loc1_];
      }
      
      override public function get symbol() : Class
      {
         return Info_QuestCondition_DonateResources;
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
                  this.resourceType = _loc3_[1];
            }
         }
      }
   }
}

