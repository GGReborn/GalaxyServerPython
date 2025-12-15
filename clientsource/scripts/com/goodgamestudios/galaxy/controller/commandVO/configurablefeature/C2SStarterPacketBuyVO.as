package com.goodgamestudios.galaxy.controller.commandVO.configurablefeature
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SStarterPacketBuyVO extends BasicCommandVO
   {
      
      public function C2SStarterPacketBuyVO()
      {
         super();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_STARTERPACKET_BUY;
      }
   }
}

