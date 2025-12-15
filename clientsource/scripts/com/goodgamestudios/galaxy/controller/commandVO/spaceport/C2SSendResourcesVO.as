package com.goodgamestudios.galaxy.controller.commandVO.spaceport
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SSendResourcesVO extends BasicCommandVO
   {
      
      public var SSI:Number;
      
      public var DSI:Number;
      
      public var AT:Number;
      
      public var AS:Number;
      
      public var AE:Number;
      
      public var PIC:Number;
      
      public var PICO:Boolean;
      
      public function C2SSendResourcesVO(param1:Object)
      {
         super();
         this.SSI = param1.SSI;
         this.DSI = param1.DSI;
         this.AT = param1.AT;
         this.AS = param1.AS;
         this.AE = param1.AE;
         this.PIC = param1.PIC;
         this.PICO = param1.PICO;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_SEND_RESOURCES;
      }
   }
}

