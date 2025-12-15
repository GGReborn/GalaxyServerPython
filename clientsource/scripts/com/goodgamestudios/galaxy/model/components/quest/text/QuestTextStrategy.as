package com.goodgamestudios.galaxy.model.components.quest.text
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   
   public class QuestTextStrategy implements IQuestTextStrategy
   {
      
      private var textID:String;
      
      public function QuestTextStrategy(param1:String)
      {
         super();
         this.textID = param1;
      }
      
      public function get finishText() : String
      {
         return this.textID + Constants_XML_Ids.QUEST_FINISHER;
      }
      
      public function get infoText() : String
      {
         return this.textID + Constants_XML_Ids.QUEST_INFO;
      }
      
      public function get tipText() : String
      {
         return this.textID + Constants_XML_Ids.QUEST_TIP;
      }
      
      public function get titleText() : String
      {
         return this.textID + Constants_XML_Ids.QUEST_TITLE;
      }
   }
}

