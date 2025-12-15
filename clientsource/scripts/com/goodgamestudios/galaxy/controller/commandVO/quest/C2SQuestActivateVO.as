package com.goodgamestudios.galaxy.controller.commandVO.quest
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SQuestActivateVO extends BasicCommandVO
   {
      
      public var QID:int;
      
      public function C2SQuestActivateVO(param1:Object)
      {
         super();
         this.QID = param1.QID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_QUEST_ACTIVATE;
      }
   }
}

