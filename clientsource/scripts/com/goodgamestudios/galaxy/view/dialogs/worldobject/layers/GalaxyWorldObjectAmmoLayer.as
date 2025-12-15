package com.goodgamestudios.galaxy.view.dialogs.worldobject.layers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.WeaponModuleDamageComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.ammo.GalaxyAmmoListItemVO;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyWorldObjectAmmoLayer extends GalaxyFlashUIComponent
   {
      
      private var moduleDamageWOValue:GalaxyWOValueVO;
      
      private var ammoItemList:AmmoItemList;
      
      private var vo:GalaxyWorldObjectVO;
      
      public function GalaxyWorldObjectAmmoLayer(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         this.ammoItemList = new AmmoItemList(this.ammoLayer.ammolist);
         this.ammoItemList.scrollItemClass = GalaxyAmmoScrollItem;
         this.ammoLayer.ammolist.btn_down.toolTipText = GenericTextIds.BUTTON_GOBACK;
         this.ammoLayer.ammolist.btn_up.toolTipText = GenericTextIds.BUTTON_CONTINUE;
         super.init();
      }
      
      override public function show() : void
      {
         super.show();
         this.setContent(this.vo);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.ammoData.ammoAmountDataChanged.add(this.onAmmoAmountChanged);
         GalaxyModel.ammoData.ammoAutoReloadChanged.add(this.onAmmoAutoReload);
         GalaxyModel.ammoData.ammoSelectedChanged.add(this.onAmmoSelectionChanged);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.ammoData.ammoAmountDataChanged.remove(this.onAmmoAmountChanged);
         GalaxyModel.ammoData.ammoAutoReloadChanged.remove(this.onAmmoAutoReload);
         GalaxyModel.ammoData.ammoSelectedChanged.remove(this.onAmmoSelectionChanged);
         super.removeEventsOnHide();
      }
      
      override public function destroy() : void
      {
         this.ammoItemList.remove();
         super.destroy();
      }
      
      private function onAmmoAmountChanged(param1:int) : void
      {
         this.setContent(this.vo);
      }
      
      private function onAmmoAutoReload(param1:int) : void
      {
         this.setContent(this.vo);
      }
      
      private function onAmmoSelectionChanged(param1:int) : void
      {
         this.setContent(this.vo);
      }
      
      public function setContent(param1:GalaxyWorldObjectVO) : void
      {
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc7_:int = 0;
         this.vo = param1;
         var _loc2_:WeaponModuleDamageComponent = new WeaponModuleDamageComponent();
         this.moduleDamageWOValue = _loc2_.createWOValueVO(param1);
         var _loc3_:Vector.<GalaxyWorldObjectVO> = new Vector.<GalaxyWorldObjectVO>();
         var _loc5_:WeaponComponent = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         var _loc6_:Array = _loc5_.ammos;
         for each(_loc7_ in _loc6_)
         {
            _loc4_ = GalaxyModel.ammoData.getAmmoByWodID(_loc7_);
            _loc3_.push(_loc4_);
         }
         this.createAmmoList(_loc3_,param1);
      }
      
      private function createAmmoList(param1:Vector.<GalaxyWorldObjectVO>, param2:GalaxyWorldObjectVO) : void
      {
         var _loc3_:GalaxyAmmoListItemVO = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         this.ammoItemList.clear();
         for each(_loc4_ in param1)
         {
            _loc3_ = new GalaxyAmmoListItemVO();
            _loc3_.ammoVO = _loc4_;
            _loc3_.moduleDamageWOValue = this.moduleDamageWOValue;
            this.ammoItemList.pushContent(_loc3_);
            _loc3_.objectVO = param2;
         }
         this.ammoItemList.initList(0);
      }
      
      private function get ammoLayer() : AmmoManageLayer
      {
         return disp as AmmoManageLayer;
      }
   }
}

