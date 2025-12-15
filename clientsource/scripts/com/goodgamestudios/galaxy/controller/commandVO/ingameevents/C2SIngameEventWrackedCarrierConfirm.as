package com.goodgamestudios.galaxy.controller.commandVO.ingameevents
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SIngameEventWrackedCarrierConfirm extends BasicCommandVO
   {
      
      public var C:int;
      
      public function C2SIngameEventWrackedCarrierConfirm(param1:Object)
      {
         super();
         this.C = param1.C;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_INGAMEEVENT_WRACKEDCARRIER_CONFIRM;
      }
   }
}

