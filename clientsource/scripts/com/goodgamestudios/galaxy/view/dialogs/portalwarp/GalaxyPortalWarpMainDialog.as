package com.goodgamestudios.galaxy.view.dialogs.portalwarp
{
   import com.adobe.utils.DictionaryUtil;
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
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyPortalWarpMainDialog extends GalaxyDialog
   {
      
      public static const NAME:String = "GalaxyPortalWarpDialog";
      
      private var portalWarpComponent:GalaxyPortalLoaderComponent;
      
      private var portalStatsComponent:GalaxyPortalWarpStatusItemComponent;
      
      private var btnDict:Dictionary;
      
      private var premiumButton1:PremiumButtonModel;
      
      private var premiumButton2:PremiumButtonModel;
      
      private var premiumButton3:PremiumButtonModel;
      
      public function GalaxyPortalWarpMainDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.portalWarpComponent = new GalaxyPortalLoaderComponent(this.portalWarpDialog);
         this.portalWarpComponent.radiusSize = GalaxyPortalLoaderComponent.BIG_RADIUS_STYLE;
         this.portalStatsComponent = new GalaxyPortalWarpStatusItemComponent(this.portalWarpDialog);
         textFieldManager.saveAndSetText(this.portalWarpDialog.txt_title,Constants_XML_Ids.PORTALWARPS_TITLE_PORTALWARP);
         textFieldManager.saveAndSetText(this.portalWarpDialog.txt_copy,Constants_XML_Ids.PORTALWARPS_COPY_DESCRIPTION);
         this.portalWarpDialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.portalWarpDialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.addPortalPic();
         super.init();
      }
      
      override public function show() : void
      {
         this.premiumButton1 = new PremiumButtonModel(this.portalWarpDialog.btn_premium_1);
         this.premiumButton2 = new PremiumButtonModel(this.portalWarpDialog.btn_premium_2);
         this.premiumButton3 = new PremiumButtonModel(this.portalWarpDialog.btn_premium_3);
         this.setBtns();
         this.portalWarpComponent.show();
         this.portalStatsComponent.show();
         super.show();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.portalWarpData.warpStatusChangedSignal.add(this.onWarpUpdated);
         GalaxyModel.portalWarpData.warpsProgressedSignal.add(this.onWarpProgressed);
      }
      
      override public function hide() : void
      {
         this.portalWarpComponent.hide();
         super.hide();
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.portalWarpData.warpStatusChangedSignal.remove(this.onWarpUpdated);
         GalaxyModel.portalWarpData.warpsProgressedSignal.remove(this.onWarpProgressed);
         super.removeEventsOnHide();
      }
      
      private function addPortalPic() : void
      {
         var _loc1_:int = GalaxyModel.stationData.portalWodId;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.worldObjectData.createVObyWodIdAndNode(GalaxyWodData.WODS,_loc1_) as GalaxyWorldObjectVO;
         GalaxyWorldObjectVOSweeper.getInstance().addObject(_loc2_);
         var _loc3_:StringComponent = _loc2_.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc3_.getPreviewClipClassName,this.portalWarpDialog.assetHolder,0,0,0.5);
         this.portalWarpDialog.assetHolder.mouseEnabled = this.portalWarpDialog.assetHolder.mouseChildren = false;
      }
      
      private function onWarpProgressed() : void
      {
         this.portalStatsComponent.updateProgress();
         this.setBtns();
      }
      
      private function onWarpUpdated() : void
      {
         this.setBtns();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:PortalWarpVO = null;
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.portalWarpDialog.btn_premium_1:
            case this.portalWarpDialog.btn_premium_2:
            case this.portalWarpDialog.btn_premium_3:
               _loc2_ = this.btnDict[param1.target];
               this.sendRequest(_loc2_);
               break;
            case this.portalWarpDialog.btn_close:
               this.hide();
               break;
            case this.portalWarpDialog.btn_help:
               showSimpleHelpDialog(NAME);
         }
      }
      
      private function sendRequest(param1:PortalWarpVO) : void
      {
         var _loc2_:Number = GalaxyModel.userData.stationList.lastViewedOwnStationId;
         var _loc3_:int = param1.id;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SPortalWarpLoadingVO(_loc2_,_loc3_));
      }
      
      private function setBtns() : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:PortalWarpVO = null;
         var _loc4_:Number = NaN;
         this.btnDict = new Dictionary();
         this.btnDict[this.portalWarpDialog.btn_premium_1] = GalaxyModel.portalWarpData.warpList[0];
         this.btnDict[this.portalWarpDialog.btn_premium_2] = GalaxyModel.portalWarpData.warpList[1];
         this.btnDict[this.portalWarpDialog.btn_premium_3] = GalaxyModel.portalWarpData.warpList[2];
         var _loc1_:Array = DictionaryUtil.getKeys(this.btnDict);
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = this.btnDict[_loc2_];
            if(_loc3_.isLoaded)
            {
               _loc2_.enableButton = false;
               _loc2_.txt_cost.text = "-";
               _loc2_.toolTipText = Constants_XML_Ids.PORTALWARPS_TT_PREMIUM_CHARGED;
            }
            else
            {
               _loc4_ = SharedBalancing.calcPremiumForTimeInSeconds(_loc3_.restInSeconds,GalaxyModel.userData.userXP);
               _loc2_.enableButton = true;
               _loc2_.txt_cost.text = GalaxyModel.costsData.getFinalCostsPremium(_loc4_);
               _loc2_.toolTipText = Constants_XML_Ids.PORTALWARPS_TT_PREMIUM_CHARGE;
            }
         }
      }
      
      public function get portalWarpDialog() : PortalwarpMainDialog
      {
         return disp as PortalwarpMainDialog;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.premiumButton1.destroy();
         this.premiumButton2.destroy();
         this.premiumButton3.destroy();
      }
   }
}

