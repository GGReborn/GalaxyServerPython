package com.goodgamestudios.galaxy.controller.commandVO.outerspace
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SLeaveStationVO extends BasicCommandVO
   {
      
      public function C2SLeaveStationVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_LEAVE_STATION;
      }
   }
}

