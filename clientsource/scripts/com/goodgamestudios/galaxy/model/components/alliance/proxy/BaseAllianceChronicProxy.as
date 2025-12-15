package com.goodgamestudios.galaxy.model.components.alliance.proxy
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceChronicVO;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   
   public class BaseAllianceChronicProxy
   {
      
      protected var _chronicVO:AllianceChronicVO;
      
      public function BaseAllianceChronicProxy(param1:Object)
      {
         super();
         var _loc2_:Date = new Date();
         var _loc3_:Number = Math.round(_loc2_.getTime() / 1000);
         var _loc4_:Number = Number(param1.SS);
         this._chronicVO = new AllianceChronicVO();
         this._chronicVO.id = parseInt(param1.CTID);
         this._chronicVO.chronicTextID = String(param1.CTID) + Constants_XML_Ids.ALLIANCEMENU_CHRONICLE_EVENT;
         this._chronicVO.chronicTextParams = param1.P as Array;
         this._chronicVO.clockString = TimeStringHelper.getDateToString((_loc3_ - _loc4_) * Constants_Time.SEC2MILLISEC,TimeStringHelper.DATE_TIMEOCLOCK_FORMAT_ADVANCED,GalaxyModel.languageData.getTextById);
         this._chronicVO.dateString = TimeStringHelper.getDateToString((_loc3_ - _loc4_) * Constants_Time.SEC2MILLISEC,TimeStringHelper.DATE_DAY_FORMAT,GalaxyModel.languageData.getTextById);
         this._chronicVO.timeStamp = _loc3_ - _loc4_;
      }
      
      public function get dateString() : String
      {
         return this._chronicVO.dateString;
      }
      
      public function get playerName() : String
      {
         return this._chronicVO.playerName;
      }
      
      public function get chronicTextID() : String
      {
         return this._chronicVO.chronicTextID;
      }
      
      public function get textParams() : Array
      {
         return this._chronicVO.chronicTextParams;
      }
      
      public function get clockString() : String
      {
         return this._chronicVO.clockString;
      }
      
      public function get secondsSinceHappened() : Number
      {
         return this._chronicVO.timeStamp;
      }
   }
}

