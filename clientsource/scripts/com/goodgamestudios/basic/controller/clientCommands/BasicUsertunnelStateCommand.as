package com.goodgamestudios.basic.controller.clientCommands
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.tracking.FirstInstanceTrackingEvent;
   import com.goodgamestudios.tracking.TrackingCache;
   import flash.utils.getTimer;
   
   public final class BasicUsertunnelStateCommand extends SimpleCommand
   {
      
      public static const INVALID_TRACKING:String = "INVALID_TRACKING";
      
      private var gameState:String;
      
      public function BasicUsertunnelStateCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:String = null;
         var _loc3_:FirstInstanceTrackingEvent = null;
         this.gameState = param1 as String;
         if(!TrackingCache.getInstance().isInitialized)
         {
            return;
         }
         if(this.env.isLocal)
         {
            return;
         }
         if(this.env.doUserTunnelTracking)
         {
            if(this.gameState == INVALID_TRACKING)
            {
               this.env.isFirstVisitOfGGS = false;
            }
            _loc3_ = TrackingCache.getInstance().getEvent(FirstInstanceTrackingEvent.EVENT_ID) as FirstInstanceTrackingEvent;
            _loc3_.gameState = this.gameState;
            _loc3_.registered = int(this.env.isRegistered);
            if(this.gameState == INVALID_TRACKING)
            {
               _loc3_.isFirstInstanceUser = false;
            }
            else
            {
               _loc3_.isFirstInstanceUser = true;
            }
            _loc3_.sessionLength = ((getTimer() - this.env.sessionStartTime) / 1000).toFixed();
            _loc3_.tutorialLength = "0";
            _loc3_.accountID = this.env.accountId;
            _loc3_.sessionId = this.env.sessionId;
            _loc3_.version = parseInt(this.env.buildNumberGame);
            _loc3_.clp = int(this.env.isLandingpageClient);
            _loc3_.cv = this.env.campainVars;
            _loc3_.testID = this.env.accountCookie.testId;
            _loc3_.caseID = this.env.accountCookie.caseId;
            _loc2_ = this.env.urlVariables.websiteId;
            _loc2_ = _loc2_ == "" ? "0" : _loc2_;
            _loc3_.websiteId = _loc2_;
            TrackingCache.getInstance().sendEvent(FirstInstanceTrackingEvent.EVENT_ID);
         }
      }
      
      private function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

