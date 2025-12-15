package com.goodgamestudios.galaxy.view.dialogs.worldobject
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Ammo;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.layers.GalaxyWorldObjectAmmoLayer;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.layers.GalaxyWorldObjectOverviewLayer;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class GalaxyWorldObjectInfoDialog extends GalaxyWorldObjectDialog
   {
      
      private const INFO_LAYER:String = "info_layer";
      
      private const AMMO_LAYER:String = "ammo_layer";
      
      private var currentLayer:String;
      
      private var layerMap:Dictionary;
      
      protected var overviewLayer:GalaxyWorldObjectOverviewLayer;
      
      protected var ammoLayer:GalaxyWorldObjectAmmoLayer;
      
      private var buttonList:Dictionary;
      
      public function GalaxyWorldObjectInfoDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.dialog.btn_close.toolTipText = GenericTextIds.BUTTON_CLOSE;
         this.dialog.btn_help.toolTipText = GenericTextIds.COMMON_HELP;
         this.createOverviewLayer();
         this.ammoLayer = new GalaxyWorldObjectAmmoLayer(this.dialog.ammolayer);
         this.layerMap = new Dictionary();
         this.layerMap[this.INFO_LAYER] = this.overviewLayer;
         this.layerMap[this.AMMO_LAYER] = this.ammoLayer;
         this.buttonList = new Dictionary();
         this.buttonList[this.INFO_LAYER] = this.dialog.btn_info;
         this.buttonList[this.AMMO_LAYER] = this.dialog.btn_ammo;
      }
      
      protected function createOverviewLayer() : void
      {
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         this.setupDialog();
      }
      
      override public function show() : void
      {
         super.show();
         textFieldManager.registerTextField(this.dialog.btn_ammo.txt_label,new LocalizationVO(Constants_XML_Ids.BUILDING_TAB_AMMO));
         textFieldManager.registerTextField(this.dialog.btn_info.txt_label,new LocalizationVO(Constants_XML_Ids.BUILDING_TAB_OVERVIEW));
         this.overviewLayer.setContent(dialogProperties.vo);
         this.checkForAmmo();
         textFieldManager.setText(this.dialog.overview.infolayer.txt_copy2,"");
         this.currentLayer = "";
         this.switchLayer(this.INFO_LAYER);
         this.setButtonAsSelected(this.dialog.btn_info);
      }
      
      override public function hide() : void
      {
         super.hide();
         this.ammoLayer.hide();
         this.overviewLayer.hide();
      }
      
      override public function destroy() : void
      {
         this.ammoLayer.destroy();
         this.overviewLayer.destroy();
         super.destroy();
      }
      
      private function checkForAmmo() : void
      {
         var _loc5_:int = 0;
         var _loc6_:AmmoComponent = null;
         var _loc1_:Boolean = false;
         this.dialog.btn_ammo.visible = false;
         var _loc2_:WeaponComponent = dialogProperties.vo.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         var _loc3_:* = dialogProperties.vo.objectID > 0;
         if(!_loc2_ || !_loc3_)
         {
            return;
         }
         var _loc4_:Array = _loc2_.ammos;
         for each(_loc5_ in _loc4_)
         {
            _loc6_ = GalaxyModel.ammoData.getAmmoComponentbyWodId(_loc5_);
            if(_loc6_.ammoType != Constants_Ammo.BASIC_AMMO)
            {
               _loc1_ = true;
            }
         }
         if(_loc1_)
         {
            this.dialog.btn_ammo.visible = true;
            this.ammoLayer.setContent(dialogProperties.vo);
         }
      }
      
      protected function setupDialog() : void
      {
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.dialog.btn_close:
            case this.dialog.btn_ok:
               this.hide();
               break;
            case this.dialog.btn_info:
               this.switchLayer(this.INFO_LAYER);
               this.setButtonAsSelected(this.dialog.btn_info);
               break;
            case this.dialog.btn_ammo:
               this.switchLayer(this.AMMO_LAYER);
               this.setButtonAsSelected(this.dialog.btn_ammo);
         }
      }
      
      private function switchLayer(param1:String) : void
      {
         var _loc2_:GalaxyFlashUIComponent = null;
         if(param1 == this.currentLayer)
         {
            return;
         }
         for each(_loc2_ in this.layerMap)
         {
            _loc2_.hide();
         }
         _loc2_ = this.layerMap[param1];
         _loc2_.show();
         this.currentLayer = param1;
      }
      
      private function setButtonAsSelected(param1:BasicButton) : void
      {
         var _loc2_:BasicButton = null;
         for each(_loc2_ in this.buttonList)
         {
            _loc2_.isSelected = false;
         }
         param1.isSelected = true;
         this.dialog.setChildIndex(param1,this.dialog.numChildren - 1);
      }
      
      override public function updatePosition() : void
      {
         super.updatePosition();
         if(!this.dialog.overview.moduleList.visible)
         {
            disp.y += this.dialog.overview.moduleList.height / 3;
            bg.y -= this.dialog.overview.moduleList.height / 3;
         }
      }
      
      protected function get dialog() : GalaxyWorldObjectInfo
      {
         return disp as GalaxyWorldObjectInfo;
      }
   }
}

