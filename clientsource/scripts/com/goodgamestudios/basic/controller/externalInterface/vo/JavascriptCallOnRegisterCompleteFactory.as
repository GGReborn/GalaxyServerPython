package com.goodgamestudios.basic.controller.externalInterface.vo
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.model.BasicModel;
   
   public class JavascriptCallOnRegisterCompleteFactory extends AbstractJavascriptFunctionCallFactory
   {
      
      public function JavascriptCallOnRegisterCompleteFactory()
      {
         super();
      }
      
      override public function createVO() : AbstractJavascriptFunctionCallVO
      {
         return new JavascriptCallOnRegisterCompleteVO(EnvGlobalsHandler.globals.accountId,BasicModel.userData.playerID,BasicModel.instanceProxy.selectedInstanceVO.instanceId,EnvGlobalsHandler.globals.networkId,EnvGlobalsHandler.globals.gameId);
      }
   }
}

