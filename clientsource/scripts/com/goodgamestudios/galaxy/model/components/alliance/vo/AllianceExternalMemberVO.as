package com.goodgamestudios.galaxy.model.components.alliance.vo
{
   public class AllianceExternalMemberVO
   {
      
      public var name:String;
      
      public var memberId:int;
      
      public var position:int;
      
      public var xp:int;
      
      public var baseX:int;
      
      public var baseY:int;
      
      public var playerRank:int;
      
      private var _level:int;
      
      public var currentHonor:Number;
      
      public function AllianceExternalMemberVO()
      {
         super();
      }
      
      public function set level(param1:int) : void
      {
         this._level = param1;
      }
      
      public function get level() : int
      {
         return this._level;
      }
   }
}

