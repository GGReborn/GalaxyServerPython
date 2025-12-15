package com.goodgamestudios.galaxy.view.dialogs.worldobject.layers
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.constants.shared.SharedBalancing;
   import com.goodgamestudios.galaxy.controller.commandVO.ammo.C2SAmmoAutoReloadVO;
   import com.goodgamestudios.galaxy.controller.commandVO.ammo.C2SAmmoSelectVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyScrollItem;
   import com.goodgamestudios.galaxy.model.components.ammo.GalaxyAmmoListItemVO;
   import com.goodgamestudios.galaxy.view.components.GalaxyWorldObjectInfoComponent;
   import com.goodgamestudios.galaxy.view.components.wovalue.GalaxyWOValueAmmoComponent;
   import com.goodgamestudios.galaxy.view.dialogs.ammo.GalaxyAmmoBuyDialog;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.view.worldobjectproperty.GalaxyWorldObjectViewProperties;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.AmmoComponent;
   import com.goodgamestudios.galaxy.world.vo.component.AmountComponent;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.SpecialAbilityComponent;
   import com.goodgamestudios.textfield.textfield.vo.LocalizationVO;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class GalaxyAmmoScrollItem extends GalaxyScrollItem
   {
      
      private var woValueComponent:GalaxyWOValueAmmoComponent;
      
      private var infoComponent:GalaxyWorldObjectInfoComponent;
      
      public function GalaxyAmmoScrollItem(param1:MovieClip)
      {
         super(param1);
         this.woValueComponent = new GalaxyWOValueAmmoComponent(this.item.valueComponent);
         this.infoComponent = new GalaxyWorldObjectInfoComponent(this.item);
         this.infoComponent.scaleWidth = 120;
         this.infoComponent.scaleHeight = 222;
         this.item.item_enough_ammo.mouseChildren = false;
         this.item.item_enough_ammo.toolTipText = Constants_XML_Ids.TERMS_TT_AMMO_SHOTS;
         this.item.item_not_enough_ammo.toolTipText = Constants_XML_Ids.TERMS_TT_AMMO_SHOTS;
         this.item.item_not_enough_ammo.mouseChildren = false;
         this.item.btn_buy_ammo.toolTipText = Constants_XML_Ids.TERMS_TT_AMMO_BUY;
         this.item.item_automatic_reload.toolTipText = Constants_XML_Ids.TERMS_TT_AUTORELOAD;
      }
      
      override public function show() : void
      {
         super.show();
         this.infoComponent.show();
      }
      
      override public function hide() : void
      {
         this.woValueComponent.hide();
         this.infoComponent.hide();
         super.hide();
      }
      
      override protected function customFillItem() : void
      {
         super.customFillItem();
         var _loc1_:GalaxyWorldObjectVO = this.ammoListItemVO.ammoVO;
         var _loc2_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         textfieldManager.registerTextField(this.item.txt_title,new LocalizationVO(_loc2_.baseID + Constants_XML_Ids.AMMO_NAME));
         this.infoComponent.setInfoText(_loc2_.baseID + Constants_XML_Ids.AMMO_DESCRIPTION);
         var _loc3_:GalaxyWorldObjectVO = GalaxyModel.ammoData.getAmmoByWodID(_loc2_.baseID);
         var _loc4_:AmmoComponent = _loc1_.getComponent(AmmoComponent.TYPE) as AmmoComponent;
         this.setAmount(_loc3_);
         var _loc5_:String = _loc1_.group + _loc1_.name + "_" + _loc4_.assetId;
         WodPicHelper.addWodPicWithClassName(_loc5_,this.item.assetHolder);
         this.woValueComponent.addValues(_loc1_,this.ammoListItemVO.moduleDamageWOValue);
         this.setAutoReload(_loc1_);
         var _loc6_:Boolean = this.checkSelection(_loc2_,this.ammoListItemVO.objectVO.objectID);
         this.setArmedSelection(_loc6_);
         this.woValueComponent.show();
      }
      
      private function checkSelection(param1:BaseDefinitionComponent, param2:int) : Boolean
      {
         var _loc3_:int = param1.baseID;
         return GalaxyModel.ammoData.getSelectedAmmoBaseId(param2) == _loc3_;
      }
      
      override protected function onMouseClick(param1:MouseEvent) : void
      {
         super.onMouseClick(param1);
         if(param1.target is BasicButton && (param1.target as BasicButton).enabled == false)
         {
            return;
         }
         switch(param1.target)
         {
            case this.item.hit_arm:
               this.onClickArm();
               break;
            case this.item.btn_buy_ammo:
               this.onClickBuyAmmo();
               break;
            case this.item.item_automatic_reload.btn_automatic_check:
               this.onClickAutoReload();
         }
      }
      
      private function onClickAutoReload() : void
      {
         var _loc1_:GalaxyWorldObjectVO = this.ammoListItemVO.ammoVO;
         var _loc2_:BaseDefinitionComponent = _loc1_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc3_:AmmoComponent = _loc1_.getComponent(AmmoComponent.TYPE) as AmmoComponent;
         var _loc4_:Object = new Object();
         _loc4_.BID = _loc2_.baseID;
         _loc4_.R = !_loc3_.isAutoReloading;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAmmoAutoReloadVO(_loc4_));
      }
      
      private function onClickBuyAmmo() : void
      {
         var _loc1_:AmmoComponent = this.ammoListItemVO.ammoVO.getComponent(AmmoComponent.TYPE) as AmmoComponent;
         var _loc2_:GalaxyWorldObjectVO = GalaxyModel.ammoData.getAmmoPackageByWodID(_loc1_.packageID);
         layoutManager.showDialog(GalaxyAmmoBuyDialog.NAME,new GalaxyWorldObjectViewProperties(_loc2_));
      }
      
      private function onClickArm() : void
      {
         var _loc1_:int = this.ammoListItemVO.objectVO.objectID;
         var _loc2_:GalaxyWorldObjectVO = this.ammoListItemVO.ammoVO;
         var _loc3_:BaseDefinitionComponent = _loc2_.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc4_:int = _loc3_.baseID;
         var _loc5_:Object = new Object();
         _loc5_.BID = _loc4_;
         _loc5_.OID = _loc1_;
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SAmmoSelectVO(_loc5_));
      }
      
      private function setArmedSelection(param1:Boolean) : void
      {
         if(param1)
         {
            this.item.btn_arm.gotoAndStop(2);
            this.item.hit_arm.toolTipText = Constants_XML_Ids.TERMS_TT_AMMO_EQUIPPED;
         }
         else
         {
            this.item.btn_arm.gotoAndStop(1);
            this.item.hit_arm.toolTipText = Constants_XML_Ids.TERMS_TT_AMMO_UNEQUIPPED;
         }
      }
      
      private function setAmount(param1:GalaxyWorldObjectVO) : void
      {
         var _loc2_:AmountComponent = param1.getComponent(AmountComponent.TYPE) as AmountComponent;
         var _loc3_:int = _loc2_ ? _loc2_.amount : 0;
         if(SharedBalancing.AMMUNITION_RELOAD_THRESHOLD > _loc3_)
         {
            this.item.item_not_enough_ammo.visible = true;
            this.item.item_enough_ammo.visible = false;
            textfieldManager.registerTextField(this.item.item_not_enough_ammo.txt_value,new TextVO(_loc3_.toString()));
         }
         else
         {
            this.item.item_not_enough_ammo.visible = false;
            this.item.item_enough_ammo.visible = true;
            textfieldManager.registerTextField(this.item.item_enough_ammo.txt_value,new TextVO(_loc2_.amount.toString()));
         }
      }
      
      private function setAutoReload(param1:GalaxyWorldObjectVO) : void
      {
         var _loc4_:SpecialAbilityComponent = null;
         var _loc6_:GalaxyWorldObjectVO = null;
         var _loc2_:AmmoComponent = param1.getComponent(AmmoComponent.TYPE) as AmmoComponent;
         var _loc3_:Vector.<GalaxyWorldObjectVO> = GalaxyModel.moduleData.getBoughtModulesForAObject(this.ammoListItemVO.objectVO);
         var _loc5_:Boolean = false;
         for each(_loc6_ in _loc3_)
         {
            _loc4_ = _loc6_.getComponent(SpecialAbilityComponent.TYPE) as SpecialAbilityComponent;
            if((Boolean(_loc4_)) && _loc4_.ability == SpecialAbilityComponent.ABILITY_AUTORELOAD)
            {
               _loc5_ = true;
            }
         }
         if(_loc2_.isAutoReloadAble || !_loc5_)
         {
            this.item.item_automatic_reload.visible = false;
         }
         else
         {
            this.item.item_automatic_reload.visible = true;
            if(_loc2_.isAutoReloading)
            {
               this.item.item_automatic_reload.btn_automatic_check.gotoAndStop(2);
            }
            else
            {
               this.item.item_automatic_reload.btn_automatic_check.gotoAndStop(1);
            }
         }
      }
      
      private function get ammoListItemVO() : GalaxyAmmoListItemVO
      {
         return scrollItemVO as GalaxyAmmoListItemVO;
      }
      
      private function get item() : AmmoShopItem
      {
         return disp as AmmoShopItem;
      }
   }
}

