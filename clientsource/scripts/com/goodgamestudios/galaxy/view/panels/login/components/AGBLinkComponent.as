package com.goodgamestudios.galaxy.view.panels.login.components
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.constants.CommonGameStates;
   import com.goodgamestudios.basic.controller.BasicController;
   import com.goodgamestudios.commanding.CommandController;
   import com.goodgamestudios.textfield.textfield.IBasicGGSTextField;
   import flash.display.MovieClip;
   
   public class AGBLinkComponent extends LinkComponent
   {
      
      public function AGBLinkComponent(param1:MovieClip)
      {
         super(param1,"generic_register_agb_info_1",EnvGlobalsHandler.globals.urlAGB);
      }
      
      override protected function onClick(param1:IBasicGGSTextField, param2:String) : void
      {
         super.onClick(param1,param2);
         CommandController.instance.executeCommand(BasicController.COMMAND_USERTUNNEL_STATE,CommonGameStates.VIEW_AGB);
      }
   }
}

