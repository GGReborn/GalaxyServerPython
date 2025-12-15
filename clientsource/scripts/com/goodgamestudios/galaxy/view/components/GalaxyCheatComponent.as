package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.galaxy.constants.Constants_CliendCommands;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.ui.Keyboard;
   
   public class GalaxyCheatComponent extends GalaxyFlashUIComponent
   {
      
      public function GalaxyCheatComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.component.cheatSelection.visible = false;
      }
      
      override public function removeEventsOnDestroy() : void
      {
         super.removeEventsOnDestroy();
      }
      
      override public function show() : void
      {
         super.show();
         this.component.visible = Boolean(EnvGlobalsHandler.globals.isTest) || Boolean(EnvGlobalsHandler.globals.isLocal);
         textfieldManager.setText(this.component.txt_cheat,"");
         this.component.alpha = 0;
         this.component.mouseChildren = false;
      }
      
      override protected function onKeyUp(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == Keyboard.ENTER && param1.target == this.component.txt_cheat)
         {
            this.onSendCheat();
         }
      }
      
      private function onSendCheat() : void
      {
         var _loc1_:String = this.component.txt_cheat.text;
         if(_loc1_.length > 0)
         {
            CommandController.instance.executeCommand(Constants_CliendCommands.COMMAND_EXECUTE_CHEATS,[_loc1_]);
         }
         else
         {
            GTweener.removeTweens(this.component);
            GTweener.to(this.component,0.2,{"alpha":0});
            this.component.mouseChildren = false;
         }
      }
      
      override protected function onMouseOver(param1:MouseEvent) : void
      {
         super.onMouseOver(param1);
         if(param1.target == this.component)
         {
            GTweener.removeTweens(this.component);
            GTweener.to(this.component,0.2,{"alpha":1});
            this.component.mouseChildren = true;
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         switch(param1.target)
         {
            case this.component.btn_cheat:
               this.onSendCheat();
         }
      }
      
      private function get component() : CheatComponent
      {
         return disp as CheatComponent;
      }
   }
}

