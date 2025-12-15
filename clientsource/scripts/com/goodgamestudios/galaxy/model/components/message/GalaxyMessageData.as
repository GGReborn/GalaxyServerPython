package com.goodgamestudios.galaxy.model.components.message
{
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.IngameMessageLocation;
   import com.goodgamestudios.galaxy.constants.shared.IngameMessageType;
   import com.goodgamestudios.galaxy.controller.commandVO.messages.C2SDeleteMessageVO;
   import com.goodgamestudios.galaxy.controller.commandVO.messages.C2SShowMessagesVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.signal.IntSignal;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.geom.Point;
   
   public class GalaxyMessageData
   {
      
      private var _messageList:Vector.<MessageVO>;
      
      private var _ignoredPLayerList:Vector.<IgnoredVO>;
      
      private var _notifications:int = 0;
      
      public var messageListChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var txtMessageReceivedSignal:IntSignal = new IntSignal();
      
      public var ignoredListChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var messageSentSignal:NoneValueSignal = new NoneValueSignal();
      
      public var newMessageNotificationSignal:NoneValueSignal = new NoneValueSignal();
      
      public var numOfUnreadMessagesChangedSignal:NoneValueSignal = new NoneValueSignal();
      
      public var deleteMessageSignal:IntSignal = new IntSignal();
      
      public function GalaxyMessageData()
      {
         super();
      }
      
      public function parseSNE(param1:Object) : void
      {
         var _loc3_:MessageVO = null;
         var _loc6_:Object = null;
         if(!param1)
         {
            return;
         }
         this._messageList = new Vector.<MessageVO>();
         var _loc2_:Array = param1.MSG;
         var _loc4_:Date = new Date();
         var _loc5_:Number = Math.round(_loc4_.getTime() / 1000);
         for each(_loc6_ in _loc2_)
         {
            _loc3_ = this.createVoByMsgtype(_loc6_);
            _loc3_.fromPlayerId = _loc6_.FPID;
            _loc3_.fromPlayerName = _loc6_.FN;
            _loc3_.toPlayerName = _loc6_.TPN;
            _loc3_.toPlayerId = _loc6_.TPID;
            _loc3_.msgId = _loc6_.MID;
            _loc3_.msgType = _loc6_.MT;
            _loc3_.msgLocation = _loc6_.ML;
            _loc3_.read = _loc6_.R;
            _loc3_.secondSinceSend = _loc6_.SSS;
            _loc3_.sendTime = TimeStringHelper.getDateToString((_loc5_ - _loc3_.secondSinceSend) * Constants_Time.SEC2MILLISEC,TimeStringHelper.DATE_TIMEOCLOCK_FORMAT_ADVANCED,GalaxyModel.languageData.getTextById);
            _loc3_.sendDate = TimeStringHelper.getDateToString((_loc5_ - _loc3_.secondSinceSend) * Constants_Time.SEC2MILLISEC,TimeStringHelper.DATE_DAY_FORMAT,GalaxyModel.languageData.getTextById);
            this.messageList.push(_loc3_);
         }
         this._messageList.sort(this.sortOnDate);
         this._notifications = 0;
         this.messageListChangedSignal.signal();
      }
      
      private function sortOnDate(param1:MessageVO, param2:MessageVO) : Number
      {
         if(param1.secondSinceSend > param2.secondSinceSend)
         {
            return 1;
         }
         if(param1.secondSinceSend < param2.secondSinceSend)
         {
            return -1;
         }
         return 0;
      }
      
      public function parseRMS(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:String = param1.MTXT;
         var _loc3_:int = int(param1.MID);
         var _loc4_:MessageVO = this.getMessageVObyId(_loc3_);
         _loc4_.msgText = _loc2_;
         this.txtMessageReceivedSignal.signal(_loc4_.msgId);
         _loc4_.read = true;
         this.numOfUnreadMessagesChangedSignal.signal();
      }
      
      public function parseDMS(param1:Object) : void
      {
         var _loc2_:int = int(param1.MID);
         if(this.deleteMessage(_loc2_))
         {
            this.deleteMessageSignal.signal(_loc2_);
            this._messageList.sort(this.sortOnDate);
            this.messageListChangedSignal.signal();
         }
      }
      
      public function parseRAMS(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:int = parseInt(param1.MID);
         var _loc3_:AllianceSpecialMessageVO = this.getMessageVObyId(_loc2_) as AllianceSpecialMessageVO;
         _loc3_.allianceDescription = param1.AD;
         _loc3_.allianceID = param1.AID;
         _loc3_.allianceName = param1.AN;
         _loc3_.leaderName = param1.LN;
         _loc3_.memberCount = param1.MC;
         _loc3_.allianceRank = param1.AR;
         _loc3_.msgText = param1.MTXT;
         _loc3_.fromAllianceMemberName = param1.FPN;
         _loc3_.fromAllianceMemberXP = param1.FPXP;
         _loc3_.fromAllianceMemberRank = param1.FPR;
         _loc3_.fromAllianceMemberSector = new Point(param1.FPSX,param1.FPSY);
         this.txtMessageReceivedSignal.signal(_loc3_.msgId);
         _loc3_.read = true;
         this._messageList.sort(this.sortOnDate);
         this.numOfUnreadMessagesChangedSignal.signal();
      }
      
      public function parseRRMS(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:int = parseInt(param1.MID);
         var _loc3_:ResourceSpecialMessageVO = this.getMessageVObyId(_loc2_) as ResourceSpecialMessageVO;
         _loc3_.receivedEnergy = param1.E;
         _loc3_.receivedSilicon = param1.S;
         _loc3_.receivedTitan = param1.T;
         _loc3_.receiverBase = param1.TB;
         _loc3_.senderBase = param1.FB;
         this.txtMessageReceivedSignal.signal(_loc3_.msgId);
         _loc3_.read = true;
         this._messageList.sort(this.sortOnDate);
         this.numOfUnreadMessagesChangedSignal.signal();
      }
      
      public function parseILI(param1:Object) : void
      {
         var _loc3_:IgnoredVO = null;
         var _loc4_:Object = null;
         if(!param1)
         {
            return;
         }
         this._ignoredPLayerList = new Vector.<IgnoredVO>();
         var _loc2_:Array = param1.IPS;
         for each(_loc4_ in _loc2_)
         {
            _loc3_ = new IgnoredVO();
            _loc3_.playerId = _loc4_.PID;
            _loc3_.playerName = _loc4_.PN;
            this._ignoredPLayerList.push(_loc3_);
         }
         this.ignoredListChangedSignal.signal();
      }
      
      public function parseNMN() : void
      {
         ++this._notifications;
         this.newMessageNotificationSignal.signal();
      }
      
      public function getNumOfUnreadMessages() : int
      {
         var _loc2_:MessageVO = null;
         var _loc1_:int = 0;
         for each(_loc2_ in this.messageList)
         {
            if(_loc2_.msgLocation != IngameMessageLocation.OUTBOX && !_loc2_.read)
            {
               _loc1_++;
            }
         }
         _loc1_ += this.notifications;
         if(_loc1_ >= 100)
         {
            return 99;
         }
         return _loc1_;
      }
      
      public function getInboxList() : Vector.<MessageVO>
      {
         var _loc2_:MessageVO = null;
         var _loc1_:Vector.<MessageVO> = new Vector.<MessageVO>();
         for each(_loc2_ in this.messageList)
         {
            if(_loc2_.msgLocation == IngameMessageLocation.INBOX)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
      
      public function getInboxListByMsgType(param1:int) : Vector.<MessageVO>
      {
         var _loc3_:MessageVO = null;
         var _loc2_:Vector.<MessageVO> = new Vector.<MessageVO>();
         for each(_loc3_ in this.messageList)
         {
            if(_loc3_.msgLocation == IngameMessageLocation.INBOX && _loc3_.msgType == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function getMessageVObyId(param1:int) : MessageVO
      {
         var _loc2_:MessageVO = null;
         for each(_loc2_ in this.messageList)
         {
            if(_loc2_.msgId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function hasMsgText(param1:int) : Boolean
      {
         var _loc2_:MessageVO = null;
         for each(_loc2_ in this.messageList)
         {
            if(_loc2_.msgId == param1 && Boolean(_loc2_.msgText))
            {
               return true;
            }
         }
         return false;
      }
      
      private function deleteMessage(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:MessageVO = null;
         while(_loc2_ < this.messageList.length)
         {
            _loc3_ = this.messageList[_loc2_];
            if(_loc3_.msgId == param1)
            {
               this.messageList.splice(_loc2_,1);
               this._messageList.sort(this.sortOnDate);
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      public function requestDeleting(param1:int) : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SDeleteMessageVO({"MID":param1}));
      }
      
      public function getInboxListByLocationType(param1:int) : Vector.<MessageVO>
      {
         var _loc3_:MessageVO = null;
         var _loc2_:Vector.<MessageVO> = new Vector.<MessageVO>();
         for each(_loc3_ in this.messageList)
         {
            if(_loc3_.msgLocation == param1)
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function isPlayerIgnored(param1:int) : Boolean
      {
         var _loc2_:IgnoredVO = null;
         for each(_loc2_ in this.ignoredPLayerList)
         {
            if(_loc2_.playerId == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get ignoredPLayerList() : Vector.<IgnoredVO>
      {
         return this._ignoredPLayerList;
      }
      
      public function requestMessageList() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SShowMessagesVO());
      }
      
      public function get messageList() : Vector.<MessageVO>
      {
         if(!this._messageList)
         {
            this.requestMessageList();
         }
         return this._messageList;
      }
      
      public function get notifications() : int
      {
         return this._notifications;
      }
      
      private function createVoByMsgtype(param1:Object) : MessageVO
      {
         var _loc2_:MessageVO = null;
         switch(param1.MT)
         {
            case IngameMessageType.ALLIANCEINVITEMESSAGE:
               _loc2_ = new AllianceSpecialMessageVO();
               _loc2_.msgSubject = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_INVITATION;
               break;
            case IngameMessageType.ALLIANCEMEMBERKICKEDMESSAGE:
               _loc2_ = new AllianceSpecialMessageVO();
               _loc2_.msgSubject = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_DISMISSAL;
               break;
            case IngameMessageType.ALLIANCEMEMBERSHIPREQUEST:
               _loc2_ = new AllianceSpecialMessageVO();
               _loc2_.msgSubject = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_REQUEST;
               break;
            case IngameMessageType.ALLIANCEMEMBERSHIPREQUESTACCEPTED:
               _loc2_ = new AllianceSpecialMessageVO();
               _loc2_.msgSubject = Constants_XML_Ids.MAILMENU_COPY_SUBJECT_ALLIANCE_INVITATION_CONFIRM;
               break;
            case IngameMessageType.RESOURCESENDMESSAGE:
               _loc2_ = new ResourceSpecialMessageVO();
               _loc2_.msgSubject = Constants_XML_Ids.MAILMENU_TITLE_TRANSPORT_RESOURCE;
               break;
            case IngameMessageType.TEXTIDMESSAGE:
               _loc2_ = new MessageVO();
               _loc2_.msgSubject = Constants_XML_Ids.MAILMENU_TITLE_TEXTIDMESSAGE + param1.MS;
               break;
            default:
               _loc2_ = new MessageVO();
               _loc2_.msgSubject = param1.MS;
         }
         return _loc2_;
      }
      
      public function destroy() : void
      {
         this._messageList = new Vector.<MessageVO>();
         this._ignoredPLayerList = new Vector.<IgnoredVO>();
      }
   }
}

