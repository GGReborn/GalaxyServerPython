package com.goodgamestudios.galaxy.controller.commandVO.spaceport
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGetStationsForPlayerVO extends BasicCommandVO
   {
      
      public var PN:String;
      
      public function C2SGetStationsForPlayerVO(param1:Object)
      {
         super();
         this.PN = param1.PN;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GET_STATIONS_FOR_PLAYER;
      }
   }
}

