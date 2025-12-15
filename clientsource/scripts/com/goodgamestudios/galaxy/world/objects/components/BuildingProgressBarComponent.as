package com.goodgamestudios.galaxy.world.objects.components
{
   import com.goodgamestudios.galaxy.constants.Constants_Tutorial;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.station.C2SFastCompleteObjectVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.view.GalaxyLayoutManager;
   import com.goodgamestudios.galaxy.view.GalaxyToolTipManager;
   import com.goodgamestudios.galaxy.world.objects.building.basic.BasicBuilding;
   import com.goodgamestudios.stringhelper.TimeStringHelper;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.getTimer;
   
   public class BuildingProgressBarComponent implements IProgressBarComponent
   {
      
      private var staticIconLayer:Sprite;
      
      private var parentBuilding:BasicBuilding;
      
      public var progressInfo:Ringmenu_Building_ProgressInfo_Component;
      
      private var premiumButton:PremiumButtonModel;
      
      public function BuildingProgressBarComponent(param1:BasicBuilding, param2:Sprite)
      {
         super();
         this.parentBuilding = param1;
         this.staticIconLayer = param2;
      }
      
      public function init() : void
      {
         if(this.parentBuilding.hasRingMenu)
         {
            this.remove();
            return;
         }
         this.progressInfo = new Ringmenu_Building_ProgressInfo_Component();
         this.progressInfo.status.gotoAndStop(1);
         this.parentBuilding.bounds = this.parentBuilding.uiBounds;
         this.staticIconLayer.addChild(this.progressInfo);
         this.parentBuilding.executeUpdate(getTimer());
         this.premiumButton = new PremiumButtonModel(this.progressInfo.btn_instant);
         this.premiumButton.setCostToButton();
         this.progressInfo.btn_instant.addEventListener(MouseEvent.CLICK,this.onClickInstant);
         this.progressInfo.btn_instant.addEventListener(MouseEvent.MOUSE_OVER,this.onOverInstant);
         this.progressInfo.btn_instant.addEventListener(MouseEvent.MOUSE_OUT,this.onOutInstant);
         this.validateInstantButton();
         GalaxyModel.userData.premiumChangeSignal.add(this.validateInstantButton);
         this.show();
         this.updatePosition();
      }
      
      private function onClickInstant(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         if((param1.target as BasicButton).enabled)
         {
            this.progressInfo.btn_instant.enableButton = false;
            _loc2_ = {"OID":this.parentBuilding.objectID};
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SFastCompleteObjectVO(_loc2_));
         }
      }
      
      private function onOutInstant(param1:MouseEvent) : void
      {
         GalaxyLayoutManager.getInstance().tooltipManager.hide();
      }
      
      private function onOverInstant(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Number = NaN;
         if((param1.target as BasicButton).enabled)
         {
            _loc3_ = GalaxyModel.costsData.getFinalCostsPremium(SharedBalancing.calcPremiumForTimeInSeconds(this.parentBuilding.build.progressTimeLeftInSeconds,GalaxyModel.userData.userXP));
            _loc2_ = Constants_XML_Ids.TERMS_TT_PREMIUM_COMPLETE_VALUE + GalaxyToolTipManager.ID_PARAM_SEPERATOR + _loc3_;
         }
         else if(GalaxyModel.tutorialData.active)
         {
            _loc2_ = Constants_XML_Ids.TUTORIAL_TT_REQUIRED_PROGRESS_PREMIUM_COMPLETE;
         }
         else
         {
            _loc2_ = Constants_XML_Ids.TERMS_TT_NOT_ENOUGH_SPACE_CASH;
         }
         GalaxyLayoutManager.getInstance().tooltipManager.show(_loc2_,this.progressInfo.btn_instant);
      }
      
      private function validateInstantButton() : void
      {
         this.progressInfo.btn_instant.enableButton = GalaxyModel.userData.userLevel >= Constants_Tutorial.UPGRADEHQ_FROM_LEVEL;
      }
      
      public function update(param1:Number, param2:Number) : void
      {
         if(!this.progressInfo)
         {
            this.init();
         }
         this.textFieldManager.setText(this.progressInfo.txt_time,TimeStringHelper.getShortTimeStringBySeconds(param1,TimeStringHelper.HOURS_MINUTES_SECONDS_FORMAT));
         this.progressInfo.barMask.scaleX = param2;
      }
      
      public function updatePosition() : void
      {
         this.progressInfo.x = 0;
         this.progressInfo.y = 0;
      }
      
      public function remove() : void
      {
         if(this.progressInfo)
         {
            if(this.staticIconLayer.contains(this.progressInfo))
            {
               this.staticIconLayer.removeChild(this.progressInfo);
            }
            this.progressInfo.btn_instant.removeEventListener(MouseEvent.CLICK,this.onClickInstant);
            this.progressInfo.btn_instant.removeEventListener(MouseEvent.MOUSE_OVER,this.onOverInstant);
            this.progressInfo.btn_instant.removeEventListener(MouseEvent.MOUSE_OUT,this.onOutInstant);
            GalaxyModel.userData.premiumChangeSignal.remove(this.validateInstantButton);
            this.progressInfo = null;
         }
         this.premiumButton.destroy();
      }
      
      public function hide() : void
      {
         this.progressInfo.visible = false;
      }
      
      public function show() : void
      {
         if(!this.progressInfo)
         {
            this.init();
         }
         if(this.progressInfo.visible = false)
         {
            this.updatePosition();
         }
         this.progressInfo.visible = true;
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

