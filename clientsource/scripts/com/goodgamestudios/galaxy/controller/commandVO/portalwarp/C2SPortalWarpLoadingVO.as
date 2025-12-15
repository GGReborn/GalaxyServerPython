package com.goodgamestudios.galaxy.controller.commandVO.portalwarp
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SPortalWarpLoadingVO extends BasicCommandVO
   {
      
      public var BID:Number;
      
      public var WID:int;
      
      public function C2SPortalWarpLoadingVO(param1:Number, param2:int)
      {
         super();
         this.BID = param1;
         this.WID = param2;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_PORTAL_WARP_LOADING;
      }
   }
}

