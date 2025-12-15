package com.goodgamestudios.galaxy.view.dialogs.worldobject.layers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Ammo;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.ammo.C2SAmmoSelectVO;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.WeaponModuleDamageComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueAmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyWorldObjectAmmoInfoComponent extends GalaxyFlashUIComponent
   {
      
      private var ammoWOValueComponent:GalaxyWOValueAmmoComponent;
      
      private var ammoVos:Vector.<GalaxyWorldObjectVO>;
      
      private var currentIndex:int;
      
      private var vo:GalaxyWorldObjectVO;
      
      private var objectID:int;
      
      public function GalaxyWorldObjectAmmoInfoComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.ammoWOValueComponent = new GalaxyWOValueAmmoComponent(this.component);
         this.component.btn_right.toolTipText = GenericTextIds.BUTTON_CONTINUE;
         this.component.btn_left.toolTipText = GenericTextIds.BUTTON_GOBACK;
      }
      
      override public function show() : void
      {
         super.show();
         this.ammoWOValueComponent.show();
      }
      
      override public function hide() : void
      {
         this.ammoWOValueComponent.hide();
         super.hide();
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.ammoData.ammoSelectedChanged.add(this.onAmmoSelectedChanged);
      }
      
      private function onAmmoSelectedChanged(param1:int) : void
      {
         this.setCheckBox();
      }
      
      override public function removeEventsOnHide() : void
      {
         super.removeEventsOnHide();
         GalaxyModel.ammoData.ammoSelectedChanged.remove(this.onAmmoSelectedChanged);
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         var _loc2_:int = this.currentIndex;
         switch(param1.target)
         {
            case this.component.btn_right:
               _loc2_++;
               break;
            case this.component.btn_left:
               _loc2_--;
               break;
            case this.component.btn_check:
               this.onBtnCheck();
         }
         if(_loc2_ < 0 || _loc2_ >= this.ammoVos.length)
         {
            return;
         }
         this.currentIndex = _loc2_;
         this.setBtns();
         this.setValues();
         this.setCheckBox();
      }
      
      private function onBtnCheck() : void
      {
         var _loc1_:GalaxyWorldObjectVO = null;
         var _loc2_:BaseDefinitionComponent = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         if(!this.component.btn_check.isSelected)
         {
            _loc1_ = this.ammoVos[this.currentIndex];
            _loc2_ = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            _loc3_ = _loc2_.baseID;
            _loc4_ = new Object();
            _loc4_.BID = _loc3_;
            _loc4_.OID = this.objectID;
            GalaxyModel.smartfoxClient.sendCommandVO(new C2SAmmoSelectVO(_loc4_));
         }
      }
      
      public function setContent(param1:GalaxyWorldObjectVO, param2:int) : void
      {
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:BaseDefinitionComponent = null;
         var _loc10_:int = 0;
         this.vo = param1;
         this.objectID = param2;
         if(!this.hasAmmo(param1))
         {
            this.hide();
            return;
         }
         this.show();
         var _loc3_:* = param1.objectID > 0;
         this.ammoVos = new Vector.<GalaxyWorldObjectVO>(0);
         var _loc4_:WeaponComponent = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         var _loc5_:Array = _loc4_.ammos;
         this.currentIndex = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc8_ = int(_loc5_[_loc7_]);
            _loc6_ = GalaxyModel.ammoData.getAmmoByWodID(_loc8_);
            _loc9_ = _loc6_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
            _loc10_ = _loc9_.baseID;
            if(_loc10_ == GalaxyModel.ammoData.getSelectedAmmoBaseId(param2))
            {
               this.currentIndex = _loc7_;
            }
            this.ammoVos.push(_loc6_);
            _loc7_++;
         }
         if(this.ammoVos.length > 1)
         {
            this.component.btn_check.visible = true;
            this.component.btn_check.enableButton = _loc3_;
            this.component.txt_title.visible = true;
            this.component.btn_left.visible = true;
            this.component.btn_right.visible = true;
            this.setBtns();
            this.setCheckBox();
         }
         else
         {
            this.component.btn_check.visible = false;
            this.component.btn_check.enableButton = true;
            this.component.txt_title.visible = false;
            this.component.btn_left.visible = false;
            this.component.btn_right.visible = false;
         }
         this.setValues();
      }
      
      private function setCheckBox() : void
      {
         var _loc1_:GalaxyWorldObjectVO = this.ammoVos[this.currentIndex];
         var _loc2_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc3_:int = _loc2_.baseID;
         if(_loc3_ == GalaxyModel.ammoData.getSelectedAmmoBaseId(this.objectID))
         {
            this.component.btn_check.selected();
            this.component.btn_check.toolTipText = Constants_XML_Ids.TERMS_TT_AMMO_EQUIPPED;
         }
         else
         {
            this.component.btn_check.deselected();
            this.component.btn_check.toolTipText = Constants_XML_Ids.TERMS_TT_AMMO_UNEQUIPPED;
         }
      }
      
      private function setBtns() : void
      {
         if(this.currentIndex - 1 < 0)
         {
            this.component.btn_left.enableButton = false;
         }
         else
         {
            this.component.btn_left.enableButton = true;
         }
         if(this.currentIndex + 1 >= this.ammoVos.length)
         {
            this.component.btn_right.enableButton = false;
         }
         else
         {
            this.component.btn_right.enableButton = true;
         }
      }
      
      private function setValues() : void
      {
         var _loc5_:String = null;
         var _loc1_:GalaxyWorldObjectVO = this.ammoVos[this.currentIndex];
         var _loc2_:WeaponModuleDamageComponent = new WeaponModuleDamageComponent();
         var _loc3_:GalaxyWOValueVO = _loc2_.createWOValueVO(this.vo);
         this.ammoWOValueComponent.addValues(_loc1_,_loc3_);
         var _loc4_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         if(_loc1_.type != Constants_Ammo.BASIC_AMMO)
         {
            _loc5_ = _loc4_.baseID + Constants_XML_Ids.AMMO_NAME;
            textfieldManager.registerTextField(this.component.txt_title,new LocalizationVO(_loc5_));
         }
      }
      
      private function get component() : AmmoInfo
      {
         return disp as AmmoInfo;
      }
      
      public function hasAmmo(param1:GalaxyWorldObjectVO) : Boolean
      {
         var _loc2_:WeaponComponent = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         if(!_loc2_)
         {
            return false;
         }
         return true;
      }
   }
}

