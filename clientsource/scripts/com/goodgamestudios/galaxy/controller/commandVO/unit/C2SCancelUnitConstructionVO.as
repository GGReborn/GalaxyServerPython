package com.goodgamestudios.galaxy.controller.commandVO.unit
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SCancelUnitConstructionVO extends BasicCommandVO
   {
      
      public function C2SCancelUnitConstructionVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CANCEL_UNIT_CONSTRUCTION;
      }
   }
}

