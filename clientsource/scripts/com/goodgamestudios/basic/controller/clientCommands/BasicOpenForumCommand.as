package com.goodgamestudios.basic.controller.clientCommands
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.SimpleCommand;
   import com.goodgamestudios.utils.ForumUtils;
   
   public class BasicOpenForumCommand extends SimpleCommand
   {
      
      public function BasicOpenForumCommand()
      {
         super();
      }
      
      override public function execute(param1:Object = null) : void
      {
         ForumUtils.navigateToForum(BasicController.getInstance().cryptedForumHash + (Boolean(EnvGlobalsHandler.globals.isTest) || Boolean(EnvGlobalsHandler.globals.isLocal) ? "/1" : ""),EnvGlobalsHandler.globals.urlVariables.websiteId,EnvGlobalsHandler.globals.referrer);
      }
   }
}

