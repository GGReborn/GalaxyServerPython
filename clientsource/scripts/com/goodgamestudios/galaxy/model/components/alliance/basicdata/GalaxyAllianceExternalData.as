package com.goodgamestudios.galaxy.model.components.alliance.basicdata
{
   import com.goodgamestudios.galaxy.constants.shared.AlliancePosition;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceExternalMemberVO;
   import com.goodgamestudios.signal.NoneValueSignal;
   import com.goodgamestudios.stringhelper.TextValide;
   
   public class GalaxyAllianceExternalData extends GalaxyAllianceBasicData
   {
      
      public var externalInfoLoadedSignal:NoneValueSignal = new NoneValueSignal();
      
      protected var _memberList:Vector.<AllianceExternalMemberVO>;
      
      public function GalaxyAllianceExternalData()
      {
         super();
      }
      
      public function get memberList() : Vector.<AllianceExternalMemberVO>
      {
         return this._memberList;
      }
      
      public function parseAEI(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:AllianceExternalMemberVO = null;
         _alliancePower = param1.P;
         _allianceDescription = TextValide.parseChatJSONMessage(param1.D);
         _allianceId = param1.AID;
         _allianceName = param1.N;
         _faction = param1.F;
         _allianceRank = param1.AR ? int(param1.AR) : 0;
         _isAcceptingRequests = param1.AMR;
         parseMedalCount(param1.MC);
         _currentHonor = param1.CH;
         this._memberList = new Vector.<AllianceExternalMemberVO>();
         for each(_loc2_ in param1.AM)
         {
            _loc3_ = new AllianceExternalMemberVO();
            _loc3_.memberId = _loc2_.MID;
            _loc3_.currentHonor = _loc2_.CH;
            _loc3_.name = _loc2_.N;
            _loc3_.xp = _loc2_.XP;
            _loc3_.position = _loc2_.AP;
            _loc3_.level = SharedBalancing.calcLevelFromXP(_loc3_.xp);
            _loc3_.baseX = _loc2_.BLX;
            _loc3_.baseY = _loc2_.BLY;
            _loc3_.playerRank = _loc2_.R;
            this._memberList.push(_loc3_);
         }
         this._memberList.sort(this.sortMemberList);
         this.externalInfoLoadedSignal.signal();
      }
      
      public function get leaderName() : String
      {
         var _loc1_:AllianceExternalMemberVO = null;
         for each(_loc1_ in this._memberList)
         {
            if(_loc1_.position == AlliancePosition.LEADER)
            {
               return _loc1_.name;
            }
         }
         return "";
      }
      
      private function sortMemberList(param1:AllianceExternalMemberVO, param2:AllianceExternalMemberVO) : Number
      {
         if(param1.position < param2.position)
         {
            return -1;
         }
         if(param1.position > param2.position)
         {
            return 1;
         }
         if(param1.position == param2.position)
         {
            if(param1.level > param2.level)
            {
               return -1;
            }
            if(param1.level < param2.level)
            {
               return 1;
            }
         }
         return 0;
      }
      
      public function get memberCount() : int
      {
         return this._memberList.length;
      }
   }
}

