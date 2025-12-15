package com.goodgamestudios.galaxy.controller.commandVO.quest
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SQuestRewardConfirmedVO extends BasicCommandVO
   {
      
      public var QID:int;
      
      public function C2SQuestRewardConfirmedVO(param1:Object)
      {
         super();
         this.QID = param1.QID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_QUEST_REWARD_CONFIRMED;
      }
   }
}

