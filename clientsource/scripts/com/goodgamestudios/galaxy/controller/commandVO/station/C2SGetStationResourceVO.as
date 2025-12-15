package com.goodgamestudios.galaxy.controller.commandVO.station
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGetStationResourceVO extends BasicCommandVO
   {
      
      public var SID:int;
      
      public function C2SGetStationResourceVO(param1:Object)
      {
         super();
         this.SID = param1.SID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GET_STATION_RESOURCES;
      }
   }
}

