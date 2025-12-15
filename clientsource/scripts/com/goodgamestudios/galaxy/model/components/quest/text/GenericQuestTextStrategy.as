package com.goodgamestudios.galaxy.model.components.quest.text
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   
   public class GenericQuestTextStrategy implements IQuestTextStrategy
   {
      
      private var textID:int;
      
      private var rubricID:int;
      
      private var titleTextID:int;
      
      private var tipTextID:int;
      
      private var infoTextID:int;
      
      private var finishTextID:int;
      
      public function GenericQuestTextStrategy(param1:String)
      {
         super();
         var _loc2_:String = param1;
         this.rubricID = int(_loc2_.substr(0,1));
         this.titleTextID = int(_loc2_.substr(1,1));
         this.infoTextID = int(_loc2_.substr(2,1));
         this.tipTextID = int(_loc2_.substr(3,1));
         this.finishTextID = int(_loc2_.substr(4,1));
      }
      
      public function get finishText() : String
      {
         return String(this.rubricID) + String(this.finishTextID) + Constants_XML_Ids.QUEST_GENERIC_FINISHER;
      }
      
      public function get infoText() : String
      {
         return String(this.rubricID) + String(this.infoTextID) + Constants_XML_Ids.QUEST_GENERIC_INFO;
      }
      
      public function get tipText() : String
      {
         return String(this.rubricID) + String(this.tipTextID) + Constants_XML_Ids.QUEST_GENERIC_TIP;
      }
      
      public function get titleText() : String
      {
         return String(this.rubricID) + String(this.tipTextID) + Constants_XML_Ids.QUEST_GENERIC_TITLE;
      }
      
      public function get starterText() : String
      {
         return null;
      }
   }
}

