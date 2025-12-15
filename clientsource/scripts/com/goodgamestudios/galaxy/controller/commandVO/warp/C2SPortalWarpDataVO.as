package com.goodgamestudios.galaxy.controller.commandVO.warp
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SPortalWarpDataVO extends BasicCommandVO
   {
      
      public var SID:int;
      
      public function C2SPortalWarpDataVO(param1:int)
      {
         super();
         this.SID = param1;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_PORTAL_WARP_DATA;
      }
   }
}

