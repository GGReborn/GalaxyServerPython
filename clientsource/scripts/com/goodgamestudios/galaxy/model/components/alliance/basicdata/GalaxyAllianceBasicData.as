package com.goodgamestudios.galaxy.model.components.alliance.basicdata
{
   import com.goodgamestudios.galaxy.constants.Constants_Alliance;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceDiplomacyVO;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyBasicData;
   import com.goodgamestudios.galaxy.model.components.honor.MedalCountVO;
   
   public class GalaxyAllianceBasicData extends GalaxyBasicData
   {
      
      protected var _allianceId:int = Constants_Alliance.NOT_IN_ALLIANCE;
      
      protected var _allianceName:String;
      
      protected var _allianceDescription:String;
      
      protected var _allianceRank:int;
      
      protected var _isAcceptingRequests:Boolean;
      
      protected var _medalCountVO:MedalCountVO;
      
      protected var _currentHonor:Number;
      
      protected var _diplomacies:Vector.<AllianceDiplomacyVO>;
      
      protected var _faction:int;
      
      protected var _alliancePower:int;
      
      public function GalaxyAllianceBasicData()
      {
         super();
      }
      
      public function get allianceRank() : int
      {
         return this._allianceRank;
      }
      
      public function get faction() : int
      {
         return this._faction;
      }
      
      public function get diplomacies() : Vector.<AllianceDiplomacyVO>
      {
         return this._diplomacies;
      }
      
      public function get allianceDescription() : String
      {
         return this._allianceDescription;
      }
      
      public function get allianceName() : String
      {
         return this._allianceName;
      }
      
      public function get allianceId() : int
      {
         return this._allianceId;
      }
      
      public function get isAcceptingRequests() : Boolean
      {
         return this._isAcceptingRequests;
      }
      
      public function get medalCountVO() : MedalCountVO
      {
         return this._medalCountVO;
      }
      
      public function get currentHonor() : Number
      {
         return this._currentHonor;
      }
      
      public function get alliancePower() : int
      {
         return this._alliancePower;
      }
      
      protected function parseMedalCount(param1:Array) : void
      {
         this._medalCountVO = new MedalCountVO();
         if(param1 != null)
         {
            this.medalCountVO.goldCount = param1[0];
            this.medalCountVO.silverCount = param1[1];
            this.medalCountVO.bronzeCount = param1[2];
         }
      }
      
      override public function destroy() : void
      {
         this._allianceId = Constants_Alliance.NOT_IN_ALLIANCE;
         this._allianceName = null;
         this._allianceDescription = null;
         this._diplomacies = null;
         this._faction = 0;
         super.destroy();
      }
   }
}

