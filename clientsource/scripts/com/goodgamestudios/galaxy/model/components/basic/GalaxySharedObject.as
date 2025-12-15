package com.goodgamestudios.galaxy.model.components.basic
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.model.components.BasicSharedObject;
   
   public class GalaxySharedObject extends BasicSharedObject
   {
      
      private var _userNameForPWChange:String;
      
      private var _userPWForPWChange:String;
      
      public function GalaxySharedObject()
      {
         super();
      }
      
      override protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
      
      public function readQuality() : int
      {
         if(so.data.qualitySetting)
         {
            return so.data.qualitySetting as int;
         }
         return 0;
      }
      
      public function saveQuality(param1:int) : void
      {
         so.data.qualitySetting = param1;
         writeData();
      }
      
      public function readAnimation() : Boolean
      {
         if(so.data.animation)
         {
            return so.data.animation == 1;
         }
         return true;
      }
      
      public function saveAnimation(param1:Boolean) : void
      {
         so.data.animation = param1 ? 1 : 2;
         writeData();
      }
      
      override public function saveInstanceId(param1:int) : void
      {
         so.data.instanceId = param1;
         writeData();
      }
      
      public function saveCredsForChangePW(param1:String, param2:String) : void
      {
         this._userNameForPWChange = param1;
         this._userPWForPWChange = param2;
      }
      
      public function updateChangedCreds() : void
      {
         if(this._userNameForPWChange != "" && this._userPWForPWChange != "")
         {
            saveLoginData(this._userNameForPWChange,this._userPWForPWChange,true);
            this.saveCredsForChangePW("","");
         }
      }
   }
}

