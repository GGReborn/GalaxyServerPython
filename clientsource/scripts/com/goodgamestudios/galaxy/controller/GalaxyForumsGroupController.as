package com.goodgamestudios.galaxy.controller
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.utils.ForumUtils;
   import flash.external.ExternalInterface;
   
   public class GalaxyForumsGroupController
   {
      
      protected static var forumGroupController:GalaxyForumsGroupController;
      
      public function GalaxyForumsGroupController()
      {
         super();
         if(forumGroupController)
         {
            throw new Error("Calling constructor not allowed! Use getInstance instead.");
         }
      }
      
      public static function getInstance() : GalaxyForumsGroupController
      {
         if(!forumGroupController)
         {
            forumGroupController = new GalaxyForumsGroupController();
         }
         return forumGroupController as GalaxyForumsGroupController;
      }
      
      public function goNews() : void
      {
         if(this.env.networkNewsByJS)
         {
            this.goGroup();
         }
         else if(this.env.useexternallinks)
         {
            this.goForum();
         }
      }
      
      private function goForum() : void
      {
         ForumUtils.navigateToForum(BasicController.getInstance().cryptedForumHash + (Boolean(this.env.isTest) || Boolean(this.env.isLocal) || Boolean(this.env.isDevTest) ? "/1" : "/0"),EnvGlobalsHandler.globals.urlVariables.websiteId,EnvGlobalsHandler.globals.urlVariables.websiteId);
      }
      
      private function goGroup() : void
      {
         if(!ExternalInterface.available)
         {
            return;
         }
         try
         {
            ExternalInterface.call("requestGroup");
         }
         catch(error:SecurityError)
         {
         }
      }
      
      private function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

