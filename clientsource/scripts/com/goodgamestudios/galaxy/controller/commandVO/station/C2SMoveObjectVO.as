package com.goodgamestudios.galaxy.controller.commandVO.station
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SMoveObjectVO extends BasicCommandVO
   {
      
      public var OID:int;
      
      public var X:int;
      
      public var Y:int;
      
      public var R:int;
      
      public function C2SMoveObjectVO(param1:Object)
      {
         super();
         this.OID = param1.OID;
         this.X = param1.X;
         this.Y = param1.Y;
         this.R = param1.R;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_EDITOR_MOVE_OBJECT;
      }
   }
}

