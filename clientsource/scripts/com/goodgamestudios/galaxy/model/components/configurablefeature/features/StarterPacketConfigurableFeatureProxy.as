package com.goodgamestudios.galaxy.model.components.configurablefeature.features
{
   import com.goodgamestudios.galaxy.constants.Constants_SFCommands;
   import com.goodgamestudios.galaxy.constants.Constants_Time;
   import com.goodgamestudios.galaxy.controller.serverCommands.configurablefeature.STBCommand;
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.components.configurablefeature.components.AConfigurableFeatureProxy;
   import com.goodgamestudios.galaxy.model.components.configurablefeature.components.IConfigurableFeature;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.dialogs.starterpacket.GalaxyStarterPacketDialog;
   import com.goodgamestudios.galaxy.view.panels.starterpacket.GalaxyStarterPacketPanel;
   import com.goodgamestudios.galaxy.view.panels.starterpacket.GalaxyStarterPacketProperties;
   import com.goodgamestudios.signal.StringSignal;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import flash.utils.getTimer;
   
   public class StarterPacketConfigurableFeatureProxy extends AConfigurableFeatureProxy implements IConfigurableFeature
   {
      
      public var timerChangedSignal:StringSignal = new StringSignal();
      
      public function StarterPacketConfigurableFeatureProxy()
      {
         super();
         vo = new StarterPacketConfigurableFeatureVO();
      }
      
      override public function parseStartupData(param1:Object) : void
      {
         super.parseStartupData(param1);
         layoutManager.uiComponentCreator.addElement(GalaxyStarterPacketPanel.NAME,GalaxyStarterPacketPanel,StarterPackagePanel);
         layoutManager.uiComponentCreator.addElement(GalaxyStarterPacketDialog.NAME,GalaxyStarterPacketDialog,StarterPacketDialog);
         addServerCommands(Constants_SFCommands.S2C_STARTERPACKET_BUY,STBCommand);
      }
      
      public function parseShowData(param1:Object) : void
      {
         var _loc2_:Object = param1.P;
         this.starterPackageVO.packetCost = _loc2_.PC;
         this.starterPackageVO.restDurationInSeconds = _loc2_.RD * Constants_Time.SEC2MILLISEC + getTimer();
         this.parseReward(_loc2_.R);
         layoutManager.showPanel(GalaxyStarterPacketPanel.NAME,new GalaxyStarterPacketProperties(this));
      }
      
      private function parseReward(param1:Array) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:RewardVO = null;
         this.starterPackageVO.rewards = new Vector.<RewardVO>();
         for each(_loc2_ in param1)
         {
            _loc3_ = int(_loc2_.RA);
            _loc4_ = _loc2_.RT;
            _loc5_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(_loc4_,_loc3_);
            this.starterPackageVO.rewards.push(_loc5_);
         }
      }
      
      public function update(param1:Number) : void
      {
         this.timerChangedSignal.signal(this.remainingDurationTimeString);
      }
      
      public function destroy() : void
      {
         this.timerChangedSignal.removeAll();
      }
      
      public function hide() : void
      {
         layoutManager.hidePanel(GalaxyStarterPacketPanel.NAME);
         layoutManager.hideDialog(GalaxyStarterPacketDialog);
      }
      
      public function get remainingDurationInSeconds() : Number
      {
         return (this.starterPackageVO.restDurationInSeconds - getTimer()) * Constants_Time.MILLISEC2SEC;
      }
      
      public function get remainingDurationTimeString() : String
      {
         return TimeStringHelper.getShortTimeString(this.remainingDurationInSeconds * Constants_Time.SEC2MILLISEC,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT);
      }
      
      public function get starterPackageVO() : StarterPacketConfigurableFeatureVO
      {
         return vo as StarterPacketConfigurableFeatureVO;
      }
   }
}

