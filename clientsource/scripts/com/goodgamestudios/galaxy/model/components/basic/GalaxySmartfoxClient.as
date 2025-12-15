package com.goodgamestudios.galaxy.model.components.basic
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.model.components.BasicSmartfoxClient;
   import com.goodgamestudios.signal.NoneValueSignal;
   
   public class GalaxySmartfoxClient extends BasicSmartfoxClient
   {
      
      public var onConnectionSignal:NoneValueSignal = new NoneValueSignal();
      
      public var onNoConnectionSignal:NoneValueSignal = new NoneValueSignal();
      
      public function GalaxySmartfoxClient()
      {
         super();
      }
      
      override protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

