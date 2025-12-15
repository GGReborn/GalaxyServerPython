package com.goodgamestudios.galaxy.view.panels.login
{
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.basic.event.LanguageDataEvent;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.GalaxyGameStates;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import flash.display.DisplayObject;
   
   public class GalaxyLoginPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyLoginPanel";
      
      private var loginComponent:GalaxyLoginComponent;
      
      private var registrationComponent:GalaxyRegistrationComponent;
      
      private const LOGIN_COMPONENT_OFFSET:int = 45;
      
      public function GalaxyLoginPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_LOGIN;
         this.loginComponent = new GalaxyLoginComponent(this.loginPanel.login);
         this.registrationComponent = new GalaxyRegistrationComponent(this.loginPanel.register);
      }
      
      override public function show() : void
      {
         super.show();
         this.loginComponent.show();
         this.registrationComponent.show();
         layoutManager.backgroundComponent.showVersion();
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,GalaxyGameStates.JOINED_STARTSCREEN);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.loginComponent.fadeSignal.add(this.onFadeLogin);
         BasicModel.languageData.addEventListener(LanguageDataEvent.XML_LOAD_COMPLETE,this.onLanguageXMLComplete);
      }
      
      override public function removeEventsOnHide() : void
      {
         this.loginComponent.fadeSignal.remove(this.onFadeLogin);
         BasicModel.languageData.removeEventListener(LanguageDataEvent.XML_LOAD_COMPLETE,this.onLanguageXMLComplete);
         super.removeEventsOnHide();
      }
      
      private function onFadeLogin() : void
      {
         this.updatePosition();
      }
      
      private function onLanguageXMLComplete(param1:LanguageDataEvent) : void
      {
         this.loginComponent.show();
         this.registrationComponent.show();
      }
      
      override public function hide() : void
      {
         this.loginComponent.hide();
         this.registrationComponent.hide();
         super.hide();
      }
      
      override public function checkWaitingAnimState(param1:String) : void
      {
         if(param1 == Constants_SFCommands.S2C_REGISTER)
         {
            this.registrationComponent.unlocked();
         }
         if(param1 == Constants_SFCommands.S2C_LOGIN)
         {
            this.loginComponent.unlocked();
         }
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            super.updatePosition();
            disp.y = disp.stage.stageHeight;
            disp.x = disp.stage.stageWidth * 0.5;
            this.registrationComponent.disp.y = -disp.stage.stageHeight / 2 + this.LOGIN_COMPONENT_OFFSET;
            this.loginComponent.disp.y = 0 + this.loginComponent.fadePosition;
         }
      }
      
      private function get loginPanel() : GalaxyLogin
      {
         return disp as GalaxyLogin;
      }
   }
}

