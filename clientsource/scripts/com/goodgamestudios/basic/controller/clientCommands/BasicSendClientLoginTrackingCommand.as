package com.goodgamestudios.basic.controller.clientCommands
{
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.controller.externalInterface.ExternalInterfaceController;
   import com.goodgamestudios.basic.controller.externalInterface.vo.JavascriptCallOnLoginCompleteFactory;
   import com.goodgamestudios.commanding.SimpleCommand;
   
   public final class BasicSendClientLoginTrackingCommand extends SimpleCommand
   {
      
      public function BasicSendClientLoginTrackingCommand()
      {
         super(true);
      }
      
      override public function execute(param1:Object = null) : void
      {
         var _loc2_:IEnvironmentGlobals = param1 as IEnvironmentGlobals;
         if(!_loc2_.isLocal)
         {
            ExternalInterfaceController.instance.executeJavaScriptFunction(new JavascriptCallOnLoginCompleteFactory());
         }
      }
   }
}

