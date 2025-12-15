package com.goodgamestudios.galaxy.controller.commandVO.quest
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SShowQuestsVO extends BasicCommandVO
   {
      
      public function C2SShowQuestsVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SHOW_QUESTS;
      }
   }
}

