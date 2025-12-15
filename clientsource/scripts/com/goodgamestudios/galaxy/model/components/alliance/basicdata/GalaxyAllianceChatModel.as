package com.goodgamestudios.galaxy.model.components.alliance.basicdata
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceChatMessageVO;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class GalaxyAllianceChatModel extends GalaxyBasicData
   {
      
      public var allianceChatUpdateSignal:NoneValueSignal = new NoneValueSignal();
      
      public var allianceChatSendMessageSuccessSignal:NoneValueSignal = new NoneValueSignal();
      
      private var _chatMessages:Vector.<AllianceChatMessageVO>;
      
      public function GalaxyAllianceChatModel()
      {
         super();
      }
      
      public function get chatMessages() : Vector.<AllianceChatMessageVO>
      {
         if(!this._chatMessages)
         {
            this._chatMessages = new Vector.<AllianceChatMessageVO>();
         }
         return this._chatMessages;
      }
      
      public function parseAGC(param1:Object) : void
      {
         var _loc2_:String = param1.N;
         var _loc3_:String = param1.MSG;
         var _loc4_:int = int(param1.SSS);
         this.addChatMsg(_loc2_,_loc3_,_loc4_);
         this.allianceChatUpdateSignal.signal();
      }
      
      public function parseAllianceChatMessages(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         if(this._chatMessages)
         {
            _loc2_ = int(this._chatMessages.length);
         }
         this.disposeMessages();
         for each(_loc3_ in param1)
         {
            this.chatMessages.push(this.createChatVO(_loc3_.N,_loc3_.MSG,_loc3_.SSS));
         }
         if(param1.length > _loc2_)
         {
            this.allianceChatUpdateSignal.signal();
         }
      }
      
      private function createChatVO(param1:String, param2:String, param3:int) : AllianceChatMessageVO
      {
         var _loc4_:AllianceChatMessageVO = new AllianceChatMessageVO();
         _loc4_.sender = param1;
         _loc4_.msgText = param2;
         _loc4_.secondsSinceSent = param3;
         var _loc5_:Date = new Date();
         var _loc6_:String = TimeStringHelper.getDateToString(_loc5_.time - param3 * Constants_Time.SEC2MILLISEC,TimeStringHelper.DATE_TIMEOCLOCK_FORMAT_ADVANCED,GalaxyModel.languageData.getTextById);
         var _loc7_:String = TimeStringHelper.getDateToString(_loc5_.time - param3 * Constants_Time.SEC2MILLISEC,TimeStringHelper.DATE_DAY_FORMAT_WITHOUT_YEAR,GalaxyModel.languageData.getTextById);
         _loc4_.dateString = _loc7_ + ". / " + _loc6_;
         return _loc4_;
      }
      
      public function addFakeChatMsg(param1:String) : void
      {
         this._chatMessages.push(this.createChatVO(GalaxyModel.userData.userName,param1,getTimer()));
         this.checkMaxMessageCount();
      }
      
      private function checkMaxMessageCount() : void
      {
         var _loc1_:AllianceChatMessageVO = null;
         if(this._chatMessages.length > Constants_Alliance.MAX_CHATMESSAGE_HISTORY_LENGTH)
         {
            _loc1_ = this._chatMessages.shift();
            _loc1_ = null;
         }
      }
      
      override public function destroy() : void
      {
         this._chatMessages = null;
         super.destroy();
      }
      
      public function addChatMsg(param1:String, param2:String, param3:int) : void
      {
         this.chatMessages.push(this.createChatVO(param1,param2,param3));
         this.checkMaxMessageCount();
      }
      
      public function disposeMessages() : void
      {
         var _loc1_:AllianceChatMessageVO = null;
         if(!this._chatMessages)
         {
            return;
         }
         for each(_loc1_ in this._chatMessages)
         {
            _loc1_ = null;
         }
         this._chatMessages = new Vector.<AllianceChatMessageVO>();
      }
   }
}

