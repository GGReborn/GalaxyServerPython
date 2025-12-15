package com.goodgamestudios.galaxy.controller.commandVO.module
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBuyModuleVO extends BasicCommandVO
   {
      
      public var WID:int;
      
      public var UAP:Boolean;
      
      public function C2SBuyModuleVO(param1:Object)
      {
         super();
         this.WID = param1.WID;
         this.UAP = param1.UAP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BUY_MODULE;
      }
   }
}

