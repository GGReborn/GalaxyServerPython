package com.goodgamestudios.galaxy.controller.commandVO.constructionlist
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SShowUnitConstructionListVO extends BasicCommandVO
   {
      
      public function C2SShowUnitConstructionListVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SHOW_UNIT_CONSTRUCTION_LIST;
      }
   }
}

