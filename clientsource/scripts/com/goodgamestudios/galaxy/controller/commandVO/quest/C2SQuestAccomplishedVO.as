package com.goodgamestudios.galaxy.controller.commandVO.quest
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SQuestAccomplishedVO extends BasicCommandVO
   {
      
      public var QID:int;
      
      public var CID:int;
      
      public function C2SQuestAccomplishedVO(param1:Object)
      {
         super();
         this.QID = param1.QID;
         this.CID = param1.CID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_QUEST_ACCOMPLISHED;
      }
   }
}

