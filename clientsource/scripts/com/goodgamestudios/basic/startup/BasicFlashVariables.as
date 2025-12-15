package com.goodgamestudios.basic.startup
{
   import com.goodgamestudios.basic.BasicEnvironmentGlobals;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   
   public class BasicFlashVariables
   {
      
      private var _flashVars:Object;
      
      public function BasicFlashVariables()
      {
         super();
      }
      
      public function readVariables(param1:Object) : void
      {
         this._flashVars = param1;
      }
      
      public function hasParameters() : Boolean
      {
         var _loc1_:String = null;
         var _loc2_:int = 0;
         var _loc3_:* = this._flashVars;
         for(_loc1_ in _loc3_)
         {
            return true;
         }
         return false;
      }
      
      public function traceFlashVars() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this._flashVars)
         {
         }
      }
      
      public function checkMaintenanceMode(param1:Object) : void
      {
         if(param1.ms == "off")
         {
            this.env.maintenanceMode = false;
         }
         if(param1.maintenance == "on")
         {
            this.env.maintenanceMode = true;
         }
      }
      
      protected function get env() : IEnvironmentGlobals
      {
         return BasicEnvironmentGlobals.instance;
      }
   }
}

