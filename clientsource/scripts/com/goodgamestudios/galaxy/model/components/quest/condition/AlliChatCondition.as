package com.goodgamestudios.galaxy.model.components.quest.condition
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   
   public class AlliChatCondition extends AbstractCondition
   {
      
      public function AlliChatCondition()
      {
         super();
      }
      
      override public function parseCondition(param1:Array) : void
      {
         super.parseCondition(param1);
      }
      
      override public function getImpossibleToSatisfyTextId() : String
      {
         return Constants_XML_Ids.TERMS_REQUIRED_ALLIANCE_LOCKED;
      }
      
      override protected function checkAndSetPossibility() : void
      {
         isPossibleToSatisfy = GalaxyModel.ownAllianceData.playerIsAllied;
      }
   }
}

