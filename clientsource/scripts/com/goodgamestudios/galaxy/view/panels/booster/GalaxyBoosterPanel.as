package com.goodgamestudios.galaxy.view.panels.booster
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.helper.ScrollContainer;
   import com.goodgamestudios.galaxy.view.panels.GalaxyPanel;
   import com.goodgamestudios.galaxy.view.panels.booster.activeBoosterListItems.AActiveBoosterListItem;
   import com.goodgamestudios.galaxy.view.panels.booster.list.GalaxyActiveBoosterUIList;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.GalaxyPremiumShopPanel;
   import com.goodgamestudios.galaxy.view.panels.premiumshop.properties.GalaxyPremiumShopPanelProperties;
   import com.gskinner.motion.GTween;
   import com.gskinner.motion.GTweener;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyBoosterPanel extends GalaxyPanel
   {
      
      public static const NAME:String = "GalaxyBoosterPanel";
      
      private static const SMALL_BG_HEIGHT:int = 38;
      
      private static const MAX_BG_HEIGHT:int = 168;
      
      private var galaxyActiveBoosterUIList:GalaxyActiveBoosterUIList;
      
      private var scrollContainer:ScrollContainer;
      
      public function GalaxyBoosterPanel(param1:DisplayObject)
      {
         super(param1);
         index = PANEL_INDEX_BOOSTER;
      }
      
      override protected function init() : void
      {
         super.init();
         this.galaxyActiveBoosterUIList = new GalaxyActiveBoosterUIList(this.panel.activeBoosterHolder);
         this.scrollContainer = new ScrollContainer(AActiveBoosterListItem.MAX_HEIGHT * GalaxyActiveBoosterUIList.DEFAULT_ITEM_COUNT,this.panel.activeBoosterHolder,this.panel.scrollBar);
         this.scrollContainer.setButtonToolTips(Constants_XML_Ids.TERMS_TT_SCROLL_UP,Constants_XML_Ids.TERMS_TT_SCROLL_DOWN);
         this.scrollContainer.updateScrollPositionOnContentChange = false;
      }
      
      override public function show() : void
      {
         super.show();
         this.initBooster();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.playerBooster.changePlayerBoosterSignal.add(this.onChangePlayerBooster);
         this.panel.addEventListener(MouseEvent.ROLL_OVER,this.onOverActiveItems);
         this.panel.addEventListener(MouseEvent.ROLL_OUT,this.onOutActiveItems);
         if(GalaxyModel.tutorialData.active)
         {
            GalaxyModel.tutorialData.tutorialFinishedSignal.addOnce(this.setBoosterPanelButtonsEnable);
         }
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.playerBooster.changePlayerBoosterSignal.remove(this.onChangePlayerBooster);
         GalaxyModel.tutorialData.tutorialFinishedSignal.remove(this.setBoosterPanelButtonsEnable);
         this.panel.removeEventListener(MouseEvent.ROLL_OVER,this.onOverActiveItems);
         this.panel.removeEventListener(MouseEvent.ROLL_OUT,this.onOutActiveItems);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.galaxyActiveBoosterUIList.destroy();
         super.destroy();
      }
      
      private function onChangePlayerBooster() : void
      {
         this.initBooster();
      }
      
      private function initBooster() : void
      {
         this.clearBoosterUILIst();
         if(GalaxyModel.playerBooster.hasBooster)
         {
            this.fillBoosterList();
         }
         else
         {
            this.hideBoosterList();
         }
      }
      
      private function clearBoosterUILIst() : void
      {
         this.galaxyActiveBoosterUIList.destroy();
         this.scrollContainer.hideMask();
      }
      
      private function fillBoosterList() : void
      {
         this.panel.noActiveBooster.visible = false;
         this.galaxyActiveBoosterUIList.destroy();
         this.galaxyActiveBoosterUIList.updateList();
         this.scrollContainer.fixContentHeight = this.galaxyActiveBoosterUIList.contentHeight;
         this.scrollContainer.maskHeight = AActiveBoosterListItem.MAX_HEIGHT * GalaxyActiveBoosterUIList.DEFAULT_ITEM_COUNT;
         this.scrollContainer.setToPosition(0);
         this.onOutActiveItems(null);
      }
      
      private function hideBoosterList() : void
      {
         this.panel.activeBoosterHolder.clear();
         this.panel.scrollBar.visible = false;
         this.panel.noActiveBooster.visible = true;
         this.panel.noActiveBooster.enableButton = !GalaxyModel.tutorialData.active;
         textFieldManager.saveAndSetText(this.panel.noActiveBooster.textField,Constants_XML_Ids.TERMS_TT_BONUS_INACTIVE);
      }
      
      private function setBoosterPanelButtonsEnable() : void
      {
         this.initBooster();
      }
      
      private function onOverActiveItems(param1:MouseEvent) : void
      {
         if(this.galaxyActiveBoosterUIList.countItems <= GalaxyActiveBoosterUIList.DEFAULT_ITEM_COUNT)
         {
            return;
         }
         this.scrollContainer.maskHeight = MAX_BG_HEIGHT - 7;
         this.scrollContainer.update();
         GTweener.removeTweens(this.panel.bg);
         var _loc2_:Number = GalaxyActiveBoosterUIList.SINGLE_ITEM_TWEEN_TIME * Math.min(this.galaxyActiveBoosterUIList.countItems,GalaxyActiveBoosterUIList.MAX_VISIBLE_ITEMS);
         GTweener.to(this.panel.bg,_loc2_,{"height":Math.min(MAX_BG_HEIGHT,this.galaxyActiveBoosterUIList.contentHeight + 6)},{"onComplete":this.onOverActiveItemsComplete});
         this.galaxyActiveBoosterUIList.tweenItemsIn();
      }
      
      private function onOverActiveItemsComplete(param1:GTween) : void
      {
         GTweener.removeTweens(this.panel.scrollBar);
         if(this.galaxyActiveBoosterUIList.countItems > GalaxyActiveBoosterUIList.MAX_VISIBLE_ITEMS)
         {
            this.panel.scrollBar.visible = true;
            this.panel.scrollBar.alpha = 0;
            GTweener.to(this.panel.scrollBar,0.3,{"alpha":1});
         }
      }
      
      private function onOutActiveItems(param1:MouseEvent) : void
      {
         this.hideScrollBar();
         this.scrollContainer.setToPosition(0);
         GTweener.removeTweens(this.panel.bg);
         var _loc2_:Number = GalaxyActiveBoosterUIList.SINGLE_ITEM_TWEEN_TIME * Math.min(this.galaxyActiveBoosterUIList.countItems,GalaxyActiveBoosterUIList.MAX_VISIBLE_ITEMS);
         GTweener.to(this.panel.bg,_loc2_,{"height":SMALL_BG_HEIGHT},{"delay":GalaxyActiveBoosterUIList.SINGLE_ITEM_TWEEN_TIME},{"onComplete":this.onOutActiveItemsComplete});
         this.galaxyActiveBoosterUIList.tweenItemsOut();
      }
      
      private function onOutActiveItemsComplete(param1:GTween) : void
      {
         this.scrollContainer.maskHeight = AActiveBoosterListItem.MAX_HEIGHT * GalaxyActiveBoosterUIList.DEFAULT_ITEM_COUNT;
         this.scrollContainer.update();
      }
      
      private function hideScrollBar() : void
      {
         GTweener.removeTweens(this.panel.scrollBar);
         GTweener.to(this.panel.scrollBar,0.1,{"alpha":0},{"onComplete":this.onHideScrollBarComplete});
      }
      
      private function onHideScrollBarComplete(param1:GTween) : void
      {
         this.panel.scrollBar.visible = false;
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         switch(param1.target)
         {
            case this.panel.noActiveBooster:
               layoutManager.showPanel(GalaxyPremiumShopPanel.NAME,new GalaxyPremiumShopPanelProperties(Constants_Basic.PREMIUM_BOOSTER));
         }
         super.onClick(param1);
      }
      
      override public function updatePosition() : void
      {
         if(Boolean(disp) && Boolean(disp.stage))
         {
            disp.y = 0;
            disp.x = disp.stage.stageWidth / 2;
         }
      }
      
      public function get panel() : BoosterPanel
      {
         return disp as BoosterPanel;
      }
   }
}

