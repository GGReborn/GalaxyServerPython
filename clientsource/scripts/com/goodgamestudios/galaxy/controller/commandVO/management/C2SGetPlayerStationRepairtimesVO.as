package com.goodgamestudios.galaxy.controller.commandVO.management
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGetPlayerStationRepairtimesVO extends BasicCommandVO
   {
      
      public function C2SGetPlayerStationRepairtimesVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GET_PLAYER_STATION_REPAIRTIMES;
      }
   }
}

