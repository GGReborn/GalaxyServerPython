package com.goodgamestudios.galaxy.view.dialogs.worldobject.layers
{
   import com.goodgamestudios.basic.constants.GenericTextIds;
   import com.goodgamestudios.galaxy.constants.Constants_Ammo;
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.factories.wovaluevocreator.WeaponModuleDamageComponent;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyFlashUIComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueAmmoCompareComponent;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.WeaponComponent;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   
   public class GalaxyWorldObjectAmmoInfoCompareComponent extends GalaxyFlashUIComponent
   {
      
      private var ammoWOValueCompareComponent:GalaxyWOValueAmmoCompareComponent;
      
      private var ammoVos:Vector.<GalaxyWorldObjectVO>;
      
      private var ammoCompareVos:Vector.<GalaxyWorldObjectVO>;
      
      private var currentIndex:int;
      
      private var vo:GalaxyWorldObjectVO;
      
      private var upgradeVO:GalaxyWorldObjectVO;
      
      private var defaultYPos:Number;
      
      private const ONLY_BASEIC_AMMO_OFFSET:Number = 30;
      
      public function GalaxyWorldObjectAmmoInfoCompareComponent(param1:DisplayObject)
      {
         super(param1);
         this.ammoWOValueCompareComponent = new GalaxyWOValueAmmoCompareComponent(this.component);
         this.defaultYPos = param1.y;
      }
      
      override protected function init() : void
      {
         super.init();
         this.component.btn_left.toolTipText = GenericTextIds.BUTTON_GOBACK;
         this.component.btn_right.toolTipText = GenericTextIds.BUTTON_CONTINUE;
      }
      
      override public function show() : void
      {
         super.show();
         this.ammoWOValueCompareComponent.show();
      }
      
      override public function hide() : void
      {
         this.ammoWOValueCompareComponent.hide();
         super.hide();
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         var _loc2_:int = this.currentIndex;
         switch(param1.target)
         {
            case this.component.btn_right:
               _loc2_++;
               break;
            case this.component.btn_left:
               _loc2_--;
         }
         if(_loc2_ < 0 || _loc2_ >= this.ammoVos.length)
         {
            return;
         }
         this.currentIndex = _loc2_;
         this.setBtns();
         this.setValues();
      }
      
      public function setContent(param1:GalaxyWorldObjectVO, param2:GalaxyWorldObjectVO) : void
      {
         var _loc3_:WeaponComponent = null;
         var _loc4_:GalaxyWorldObjectVO = null;
         var _loc5_:int = 0;
         this.vo = param1;
         this.upgradeVO = param2;
         if(!this.hasAmmo(param1))
         {
            this.hide();
            return;
         }
         this.show();
         this.ammoVos = new Vector.<GalaxyWorldObjectVO>(0);
         _loc3_ = param1.getComponent(WeaponComponent.TYPE) as WeaponComponent;
         for each(_loc5_ in _loc3_.ammos)
         {
            _loc4_ = GalaxyModel.ammoData.getAmmoByWodID(_loc5_);
            this.ammoVos.push(_loc4_);
         }
         this.ammoCompareVos = new Vector.<GalaxyWorldObjectVO>(0);
         if(param2)
         {
            _loc3_ = param2.getComponent(WeaponComponent.TYPE) as WeaponComponent;
            for each(_loc5_ in _loc3_.ammos)
            {
               _loc4_ = GalaxyModel.ammoData.getAmmoByWodID(_loc5_);
               this.ammoCompareVos.push(_loc4_);
            }
         }
         this.currentIndex = 0;
         if(this.ammoVos.length > 1)
         {
            this.component.txt_title.visible = true;
            this.component.btn_left.visible = true;
            this.component.btn_right.visible = true;
            this.setBtns();
         }
         else
         {
            this.component.txt_title.visible = false;
            this.component.btn_left.visible = false;
            this.component.btn_right.visible = false;
         }
         this.setValues();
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
         var _loc3_:GalaxyWorldObjectVO = null;
         var _loc4_:GalaxyWOValueVO = null;
         var _loc7_:String = null;
         var _loc1_:WeaponModuleDamageComponent = new WeaponModuleDamageComponent();
         var _loc2_:GalaxyWorldObjectVO = this.ammoVos[this.currentIndex];
         if(this.upgradeVO)
         {
            _loc3_ = this.ammoCompareVos[this.currentIndex];
            _loc4_ = _loc1_.createWOValueVO(this.upgradeVO);
         }
         var _loc5_:GalaxyWOValueVO = _loc1_.createWOValueVO(this.vo);
         this.ammoWOValueCompareComponent.addCompareValues(_loc2_,_loc5_,_loc3_,_loc4_);
         var _loc6_:BaseDefinitionComponent = _loc2_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         if(_loc2_.type == Constants_Ammo.BASIC_AMMO)
         {
            this.component.txt_title.visible = false;
            this.component.y = this.defaultYPos + this.ONLY_BASEIC_AMMO_OFFSET;
            this.component.bg.gotoAndStop(2);
         }
         else
         {
            _loc7_ = _loc6_.baseID + Constants_XML_Ids.AMMO_NAME;
            this.component.txt_title.visible = true;
            textfieldManager.registerTextField(this.component.txt_title,new LocalizationVO(_loc7_));
            this.component.y = this.defaultYPos;
            this.component.bg.gotoAndStop(1);
         }
      }
      
      private function get component() : AmmoCompareInfo
      {
         return disp as AmmoCompareInfo;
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

