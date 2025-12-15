package com.goodgamestudios.galaxy.controller.commandVO.account
{
   import com.goodgamestudios.basic.controller.commands.BasicCommandVO;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.utils.TimezoneUtil;
   
   public class C2SRegisterWithNameVO extends BasicCommandVO
   {
      
      public var NAME:String;
      
      public var MAIL:String;
      
      public var PW:String;
      
      public var REF:String;
      
      public var LANG:String;
      
      public var DID:int;
      
      public var CONM:Number;
      
      public var RTM:Number;
      
      public var AID:String;
      
      public var campaignVars:String;
      
      public var campainPId:Number;
      
      public var campainCr:Number;
      
      public var campainLP:Number;
      
      public var adID:int;
      
      public var timeZone:int;
      
      public function C2SRegisterWithNameVO(param1:String, param2:String, param3:String, param4:String, param5:String, param6:int, param7:Number, param8:Number, param9:String, param10:String, param11:String, param12:String, param13:String, param14:String)
      {
         super();
         this.NAME = param1;
         this.MAIL = param2;
         this.PW = param3;
         this.REF = param4;
         this.LANG = param5;
         this.DID = param6;
         this.CONM = param7;
         this.RTM = param8;
         this.AID = param9;
         this.campaignVars = param10;
         this.campainPId = Number(param14);
         this.campainCr = Number(param13);
         this.campainLP = Number(param12);
         this.adID = parseInt(param11);
         this.timeZone = TimezoneUtil.getUTCTimezoneWithDST();
      }
      
      override public function getCmdId() : String
      {
         return Constants_SFCommands.C2S_REGISTER;
      }
   }
}

