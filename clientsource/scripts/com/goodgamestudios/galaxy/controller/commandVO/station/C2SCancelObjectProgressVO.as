package com.goodgamestudios.galaxy.controller.commandVO.station
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SCancelObjectProgressVO extends BasicCommandVO
   {
      
      public var OID:int;
      
      public function C2SCancelObjectProgressVO(param1:Object)
      {
         super();
         this.OID = param1.OID;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_CANCEL_OBJECT_PROGRESS;
      }
   }
}

