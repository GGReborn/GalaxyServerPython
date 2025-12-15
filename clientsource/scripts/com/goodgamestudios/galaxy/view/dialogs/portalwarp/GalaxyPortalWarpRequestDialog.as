package com.goodgamestudios.galaxy.view.dialogs.portalwarp
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.GalaxyWorldObjectVOSweeper;
   import com.goodgamestudios.galaxy.controller.commandVO.portalwarp.C2SPortalWarpLoadingVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.PremiumButtonModel;
   import com.goodgamestudios.galaxy.model.components.basic.GalaxyWodData;
   import com.goodgamestudios.galaxy.model.components.portalwarp.PortalWarpVO;
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   
   public class GalaxyPortalWarpRequestDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyPortalRequestDialog";
      
      private var portalWarpComponent:GalaxyPortalLoaderComponent;
      
      private var portalStatsComponent:GalaxyPortalWarpStatusItemComponent;
      
      private var premiumButton:PremiumButtonModel;
      
      public function GalaxyPortalWarpRequestDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.portalWarpComponent = new GalaxyPortalLoaderComponent(this.dialog);
         this.portalWarpComponent.radiusSize = GalaxyPortalLoaderComponent.BIG_RADIUS_STYLE;
         this.portalStatsComponent = new GalaxyPortalWarpStatusItemComponent(this.dialog);
         this.premiumButton = new PremiumButtonModel(this.dialog.btn_premium);
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.PORTALWARPS_TITLE_PORTALWARP);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.PORTALWARPS_COPY_DESCRIPTION);
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.addPortalPic();
         textFieldManager.saveAndSetText(this.dialog.txt_title,Constants_XML_Ids.REQUEST_TITLE_PORTALWARP_CHARGE);
         textFieldManager.saveAndSetText(this.dialog.txt_copy,Constants_XML_Ids.REQUEST_COPY_PORTALWARP_CHARGE);
         this.dialog.btn_premium.toolTipText = Constants_XML_Ids.REQUEST_TT_PORTALWARP_PREMIUM_CHARGE;
         super.init();
      }
      
      override public function show() : void
      {
         textFieldManager.saveAndSetText(this.dialog.btn_premium.textField,Constants_XML_Ids.REQUEST_BTN_PORTALWARP_PREMIUM_CHARGE);
         this.portalWarpComponent.show();
         this.portalStatsComponent.show();
         this.checkBattleState();
         this.setPremiumBtn();
         super.show();
      }
      
      private function setPremiumBtn() : void
      {
         var _loc1_:PortalWarpVO = GalaxyModel.portalWarpData.warpList[0];
         var _loc2_:Number = _loc1_.restInSeconds;
         this.premiumButton.premiumCosts = SharedBalancing.calcPremiumForTimeInSeconds(_loc2_,GalaxyModel.userData.userXP);
      }
      
      private function checkBattleState() : void
      {
         if(GalaxyModel.battleData.inBattle)
         {
            this.dialog.txt_rest_time.visible = true;
            GalaxyModel.battleData.battleRefightTimeSignal.add(this.onChangeBattleRefightTime);
            GalaxyModel.battleData.battleEndSignal.add(this.onBattleEnd);
         }
         else
         {
            this.dialog.txt_rest_time.visible = false;
         }
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.portalWarpData.warpStatusChangedSignal.add(this.onWarpUpdated);
         GalaxyModel.portalWarpData.warpsProgressedSignal.add(this.onWarpProgressed);
      }
      
      private function onWarpProgressed() : void
      {
         this.portalStatsComponent.updateProgress();
         this.setPremiumBtn();
      }
      
      private function onConfirm() : void
      {
         var _loc1_:PortalWarpVO = GalaxyModel.portalWarpData.warpList[0];
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SPortalWarpLoadingVO(GalaxyModel.userData.stationList.lastViewedOwnStationId,_loc1_.id));
      }
      
      private function onWarpUpdated() : void
      {
         GalaxyModel.portalWarpData.warpStatusChangedSignal.remove(this.onWarpUpdated);
         GalaxyModel.battleData.attackEnemy();
         this.hide();
      }
      
      private function onChangeBattleRefightTime(param1:String) : void
      {
         textFieldManager.saveAndSetText(this.dialog.txt_rest_time,Constants_XML_Ids.COMBATLOG_BTN_ATTACK_RESUME,[param1]);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton.destroy();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dialog.btn_premium:
               this.onConfirm();
               break;
            case this.dialog.btn_close:
               this.hide();
         }
      }
      
      override public function hide() : void
      {
         this.portalWarpComponent.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.battleData.battleRefightTimeSignal.remove(this.onChangeBattleRefightTime);
         GalaxyModel.portalWarpData.warpStatusChangedSignal.remove(this.onWarpUpdated);
         GalaxyModel.portalWarpData.warpsProgressedSignal.remove(this.onWarpProgressed);
         GalaxyModel.battleData.battleEndSignal.remove(this.onBattleEnd);
         super.removeEventsOnHide();
      }
      
      private function onBattleEnd() : void
      {
         this.hide();
      }
      
      private function addPortalPic() : void
      {
         var _loc1_:int = GalaxyModel.stationData.portalWodId;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc1_) as GalaxyWorldObjectVO;
         GalaxyWorldObjectVOSweeper.getInstance().addObject(_loc2_);
         var _loc3_:StringComponent = _loc2_.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,this.dialog.assetHolder,0,0,0.5);
      }
      
      public function get dialog() : PortalWarpRequestdialog
      {
         return disp as PortalWarpRequestdialog;
      }
   }
}

