package com.goodgamestudios.galaxy.controller.clientCommands.inits
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.controller.clientCommands.BasicInitServerListCommand;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.model.proxy.InstanceVOProxy;
   import com.goodgamestudios.basic.model.vo.InstanceVO;
   
   public class GalaxyInitServerListCommand extends BasicInitServerListCommand
   {
      
      public function GalaxyInitServerListCommand()
      {
         super();
      }
      
      override protected function initAdditionalServer() : void
      {
         var _loc1_:InstanceVOProxy = null;
         if(EnvGlobalsHandler.globals.isTest || EnvGlobalsHandler.globals.isLocal || EnvGlobalsHandler.globals.isDevTest || env.urlVariables.forceToShowTestServers)
         {
            _loc1_ = BasicModel.instanceProxy;
            _loc1_.addInstance(this.createInstanceVO("10.16.0.16",443,"GalaxyEx",false,250,"QA-Galaxy"));
            _loc1_.addInstance(this.createInstanceVO("10.0.9.24",443,"GalaxyEx",false,-5,"Timo"));
            _loc1_.addInstance(this.createInstanceVO("10.0.9.29",443,"GalaxyEx",false,-3,"Erik"));
            _loc1_.addInstance(this.createInstanceVO("10.0.9.14",443,"GalaxyEx",false,-2,"Marvin"));
            _loc1_.addInstance(this.createInstanceVO("localhost",443,"GalaxyEx",false,-4,"localhost"));
            _loc1_.addInstance(this.createInstanceVO("10.16.0.20",443,"GalaxyEx",false,-6,"DevTest"));
            _loc1_.addInstance(this.createInstanceVO("localhost",443,"GalaxyEx",false,-7,"Marvin_Zone1"));
            _loc1_.addInstance(this.createInstanceVO("localhost",443,"GalaxyEx2",false,-8,"Marvin_Zone2"));
         }
      }
      
      private function createInstanceVO(param1:String, param2:int, param3:String, param4:Boolean, param5:int, param6:String) : InstanceVO
      {
         var _loc7_:InstanceVO = null;
         _loc7_ = new InstanceVO();
         _loc7_.ip = param1;
         _loc7_.port = param2;
         _loc7_.zone = param3;
         _loc7_.maintenance = param4;
         _loc7_.instanceId = param5;
         _loc7_.serverName = param6;
         _loc7_.isTestServer = true;
         return _loc7_;
      }
   }
}

