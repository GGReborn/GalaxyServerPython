package com.goodgamestudios.galaxy.model.components.alliance.vo
{
   public class AllianceMemberVO
   {
      
      public var name:String;
      
      public var playerId:int;
      
      public var position:int;
      
      public var isOnline:Boolean;
      
      public var playerRank:int;
      
      public var currentHonor:Number;
      
      public var donatedEnergy:int;
      
      public var donatedSilicon:int;
      
      public var donatedTitan:int;
      
      public var donatedPremium:int;
      
      public var baseX:int;
      
      public var baseY:int;
      
      public var xp:int;
      
      public var lastLogin:int;
      
      public function AllianceMemberVO()
      {
         super();
      }
      
      public function set level(param1:int) : void
      {
         this.xp = param1;
      }
      
      public function get level() : int
      {
         return this.xp;
      }
   }
}

