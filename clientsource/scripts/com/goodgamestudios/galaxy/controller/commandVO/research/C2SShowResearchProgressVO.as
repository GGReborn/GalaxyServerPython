package com.goodgamestudios.galaxy.controller.commandVO.research
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SShowResearchProgressVO extends BasicCommandVO
   {
      
      public function C2SShowResearchProgressVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SHOW_RESEARCH_PROGRESS;
      }
   }
}

