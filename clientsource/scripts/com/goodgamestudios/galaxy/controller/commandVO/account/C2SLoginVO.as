package com.goodgamestudios.galaxy.controller.commandVO.account
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   
   public class C2SLoginVO extends BasicCommandVO
   {
      
      public var NOM:String;
      
      public var PW:String;
      
      public var LANG:String;
      
      public var DID:String;
      
      public var CONM:Number;
      
      public var RTM:Number;
      
      public var AID:String;
      
      public function C2SLoginVO(param1:String, param2:String, param3:String, param4:String, param5:Number, param6:Number, param7:String)
      {
         super();
         this.NOM = param1;
         this.PW = param2;
         this.LANG = param3;
         this.DID = param4;
         this.CONM = param5;
         this.RTM = param6;
         this.AID = param7;
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_LOGIN;
      }
   }
}

