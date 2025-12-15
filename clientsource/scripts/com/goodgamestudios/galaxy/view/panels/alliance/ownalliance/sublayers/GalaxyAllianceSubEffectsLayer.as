package com.goodgamestudios.galaxy.view.panels.alliance.ownalliance.sublayers
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectScrollItemVO;
   import com.goodgamestudios.galaxy.model.components.alliance.vo.AllianceEffectVO;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.GalaxyAllianceIncreaseEffectDialog;
   import com.goodgamestudios.galaxy.view.dialogs.alliance.properties.GalaxyAllianceIncreaseEffectDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.SliderHelper;
   import com.goodgamestudios.galaxy.view.panels.GalaxyCategorySubLayer;
   import com.goodgamestudios.ui.scrolllist.ItemList;
   import com.goodgamestudios.ui.scrolllist.ScrollItemEvent;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyAllianceSubEffectsLayer extends GalaxyCategorySubLayer
   {
      
      private var effectListComponent:ItemList;
      
      private var sliderHelper:SliderHelper;
      
      public function GalaxyAllianceSubEffectsLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.effectListComponent = new ItemList(this.layer.mc_itemContainer);
         this.effectListComponent.scrollItemClass = GalaxyAllianceEffectListItem;
         this.sliderHelper = new SliderHelper(this.layer.sliderBar);
         this.sliderHelper.stepSize = 20;
         this.parseAllianceEffects();
         super.init();
      }
      
      override public function addEventsOnInit() : void
      {
         super.addEventsOnInit();
         GalaxyModel.ownAllianceData.allianceEffectChanged.add(this.onAllianceEffectChange);
         this.sliderHelper.sliderArrowDownSignal.add(this.onSliding);
         this.sliderHelper.sliderArrowUpSignal.add(this.onSliding);
         this.sliderHelper.sliderMovingSignal.add(this.onSliding);
         this.sliderHelper.buttonUp.addEventListener(MouseEvent.MOUSE_OVER,this.onScrollBtnOver);
         this.sliderHelper.buttonUp.addEventListener(MouseEvent.MOUSE_OUT,this.onScrollBtnOut);
         this.sliderHelper.buttonDown.addEventListener(MouseEvent.MOUSE_OVER,this.onScrollBtnOver);
         this.sliderHelper.buttonDown.addEventListener(MouseEvent.MOUSE_OUT,this.onScrollBtnOut);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         this.effectListComponent.addEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
      }
      
      override public function removeEventsOnHide() : void
      {
         if(this.effectListComponent)
         {
            this.effectListComponent.removeEventListener(ScrollItemEvent.CLICK,this.onScrollItemClick);
         }
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.effectListComponent.remove();
         super.destroy();
      }
      
      override public function removeEventsOnDestroy() : void
      {
         this.sliderHelper.buttonUp.removeEventListener(MouseEvent.MOUSE_OVER,this.onScrollBtnOver);
         this.sliderHelper.buttonUp.removeEventListener(MouseEvent.MOUSE_OUT,this.onScrollBtnOut);
         this.sliderHelper.buttonDown.removeEventListener(MouseEvent.MOUSE_OVER,this.onScrollBtnOver);
         this.sliderHelper.buttonDown.removeEventListener(MouseEvent.MOUSE_OUT,this.onScrollBtnOut);
         GalaxyModel.ownAllianceData.allianceEffectChanged.remove(this.onAllianceEffectChange);
         this.sliderHelper.sliderArrowDownSignal.remove(this.onSliding);
         this.sliderHelper.sliderArrowUpSignal.remove(this.onSliding);
         this.sliderHelper.sliderMovingSignal.remove(this.onSliding);
         super.removeEventsOnDestroy();
      }
      
      private function onScrollBtnOver(param1:MouseEvent) : void
      {
         var _loc2_:String = "";
         if(param1.target == this.sliderHelper.buttonUp)
         {
            _loc2_ = Constants_XML_Ids.TERMS_TT_SCROLL_UP;
         }
         else
         {
            _loc2_ = Constants_XML_Ids.TERMS_TT_SCROLL_DOWN;
         }
         if(_loc2_)
         {
            layoutManager.tooltipManager.show(_loc2_,param1.target as DisplayObject);
         }
      }
      
      private function onScrollBtnOut(param1:MouseEvent) : void
      {
         layoutManager.tooltipManager.hide();
      }
      
      private function onSliding(param1:int) : void
      {
         var _loc2_:Number = this.layer.mc_itemContainer.height - this.layer.maskComponent.height;
         this.layer.mc_itemContainer.y = -param1 / 100 * _loc2_;
      }
      
      protected function onScrollItemClick(param1:ScrollItemEvent) : void
      {
         if(!param1.target is BasicButton)
         {
            return;
         }
         var _loc2_:AllianceEffectScrollItemVO = param1.scrollItem.scrollItemVO as AllianceEffectScrollItemVO;
         var _loc3_:String = _loc2_.allianceEffectVO.effectType;
         layoutManager.showDialog(GalaxyAllianceIncreaseEffectDialog.NAME,new GalaxyAllianceIncreaseEffectDialogProperties(_loc3_));
      }
      
      private function parseAllianceEffects() : void
      {
         var _loc2_:AllianceEffectVO = null;
         var _loc3_:AllianceEffectScrollItemVO = null;
         this.effectListComponent.clear();
         var _loc1_:Vector.<AllianceEffectVO> = GalaxyModel.ownAllianceData.effectVOs;
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = new AllianceEffectScrollItemVO();
            _loc3_.allianceEffectVO = _loc2_;
            this.effectListComponent.pushContent(_loc3_);
         }
         this.effectListComponent.initList(0);
      }
      
      private function onAllianceEffectChange() : void
      {
         this.parseAllianceEffects();
      }
      
      protected function get layer() : AllianceEffectsLayer
      {
         return disp as AllianceEffectsLayer;
      }
   }
}

