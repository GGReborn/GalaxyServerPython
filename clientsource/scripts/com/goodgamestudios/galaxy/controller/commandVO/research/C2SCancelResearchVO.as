package com.goodgamestudios.galaxy.controller.commandVO.research
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SCancelResearchVO extends BasicCommandVO
   {
      
      public function C2SCancelResearchVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CANCEL_RESEARCH;
      }
   }
}

