package com.goodgamestudios.galaxy.controller.commandVO.outerspace
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SGetStationsVO extends BasicCommandVO
   {
      
      public var VX1:int;
      
      public var VY1:int;
      
      public var VX2:int;
      
      public var VY2:int;
      
      public function C2SGetStationsVO(param1:int, param2:int, param3:int, param4:int)
      {
         super();
         this.VX1 = param1;
         this.VY1 = param2;
         this.VX2 = param3;
         this.VY2 = param4;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_GET_STATIONS;
      }
   }
}

