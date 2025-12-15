package com.goodgamestudios.galaxy.controller.serverCommands.userdata
{
   import com.adobe.serialization.json.JSON;
   import com.goodgamestudios.basic.model.BasicModel;
   import com.goodgamestudios.basic.view.BasicLayoutManager;
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.shared.ErrorCodes;
   import com.goodgamestudios.galaxy.controller.commandVO.outerspace.C2SJoinStationVO;
   import com.goodgamestudios.galaxy.controller.serverCommands.GalaxyCommand;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import flash.events.Event;
   
   public class GBDCommand extends GalaxyCommand
   {
      
      public function GBDCommand()
      {
         super();
      }
      
      override protected function get cmdId() : String
      {
         return Constants_SFCommands.S2C_GET_BASIC_DATA;
      }
      
      override public function executeCommand(param1:int, param2:Array) : Boolean
      {
         var _loc3_:Object = null;
         switch(param1)
         {
            case ErrorCodes.ALL_OK:
               _loc3_ = com.adobe.serialization.json.JSON.decode(param2.shift());
               GalaxyModel.userData.parse_GPI(_loc3_.gpi);
               GalaxyModel.userData.parse_GCU(_loc3_.gcu);
               GalaxyModel.userData.parse_GXP(_loc3_.gxp);
               GalaxyModel.userData.parse_GSL(_loc3_.gsl);
               if(BasicModel.basicLoaderData.assetLoader.isFinished)
               {
                  this.setSocialData();
                  layoutManager.state = BasicLayoutManager.STATE_LOAD_ITEMS;
               }
               else
               {
                  BasicModel.basicLoaderData.assetLoader.addEventListener(Event.COMPLETE,this.onCompleteLoadAssets);
               }
               this.requestStationData();
               break;
            default:
               showErrorDialog(param1,param2);
         }
         return false;
      }
      
      private function requestStationData() : void
      {
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SJoinStationVO());
      }
      
      protected function onCompleteLoadAssets(param1:Event) : void
      {
         BasicModel.basicLoaderData.assetLoader.removeEventListener(Event.COMPLETE,this.onCompleteLoadAssets);
         this.setSocialData();
      }
      
      private function setSocialData() : void
      {
         GalaxyModel.socialData.setSocialData(GalaxyModel.userData.playerID,GalaxyModel.userData.userName);
      }
   }
}

