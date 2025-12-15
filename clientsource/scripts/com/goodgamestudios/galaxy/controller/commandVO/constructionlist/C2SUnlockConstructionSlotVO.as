package com.goodgamestudios.galaxy.controller.commandVO.constructionlist
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SUnlockConstructionSlotVO extends BasicCommandVO
   {
      
      public function C2SUnlockConstructionSlotVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_UNLOCK_CONSTRUCTION_SLOT;
      }
   }
}

