package com.goodgamestudios.galaxy.controller.commandVO.station
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SBuyObjectVO extends BasicCommandVO
   {
      
      public var WID:int;
      
      public var X:int;
      
      public var Y:int;
      
      public var R:int;
      
      public var UAP:Boolean;
      
      public function C2SBuyObjectVO(param1:Object)
      {
         super();
         this.WID = param1.WID;
         this.X = param1.X;
         this.Y = param1.Y;
         this.R = param1.R;
         this.UAP = param1.UAP;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_BUY_OBJECT;
      }
   }
}

