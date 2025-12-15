package com.goodgamestudios.galaxy.view.panels.premiumshop.preview
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.shop.C2SBuyInventoryItemVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ResourceGainComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.ResourcePackageStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import com.gskinner.motion.GTween;
   import flash.display.DisplayObject;
   
   public class GalaxyPremiumShopPanelResourceItemPreview extends AGalaxyPremiumShopPanelItemPreview implements IGalaxyPremiumShopPanelItemPreview
   {
      
      public function GalaxyPremiumShopPanelResourceItemPreview(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function fillPreview(param1:GalaxyWorldObjectVO, param2:ShopComponent) : void
      {
         saveItemWodIdAnSavePreviewScaleY(param1.wodId);
         clear();
         var _loc3_:ResourceGainComponent = param1.getComponent(ResourceGainComponent.TYPE) as ResourceGainComponent;
         GoodgameMovieClip(preview.mc_itemPreview).clear();
         var _loc4_:ResourcePackageStringComponent = param1.getComponent(StringComponent.TYPE) as ResourcePackageStringComponent;
         WodPicHelper.addWodPicWithClassName(_loc4_.className,preview.mc_itemPreview,0,0,1,true);
         textfieldManager.saveAndSetText(preview.txt_title_itemHeadline,_loc4_.nameText);
         textfieldManager.saveAndSetText(preview.txt_copy_itemProperty,_loc4_.infoText);
         preview.txt_copy_amount_owned.visible = true;
         var _loc5_:Array = [];
         if(_loc3_.gainTitan > 0)
         {
            _loc5_.push(_loc3_.gainTitan);
         }
         if(_loc3_.gainSilicon > 0)
         {
            _loc5_.push(_loc3_.gainSilicon);
         }
         if(_loc3_.gainEnergy > 0)
         {
            _loc5_.push(_loc3_.gainEnergy);
         }
         textfieldManager.saveAndSetText(preview.txt_copy_itemDesciption,_loc4_.descriptionText,_loc5_);
         textfieldManager.saveAndSetText(preview.txt_copy_premium,String(Math.ceil(param2.modifiedCostPremium)));
         textfieldManager.saveAndSetText(preview.btn_buy.textField,Constants_XML_Ids.PREMIUMSHOP_BUY);
         preview.btn_buy.toolTipText = Constants_XML_Ids.PREMIUMSHOP_BUY;
         var _loc6_:int = GalaxyModel.globalInventory.getInventoryAmountByWodId(param1.wodId);
         textfieldManager.saveAndSetText(preview.txt_copy_amount_owned,Constants_XML_Ids.UNITMENU_COPY_UNIT_PROPERTY,[String(_loc6_)]);
         preview.btn_buy.visible = true;
         preview.btn_buy.enableButton = true;
      }
      
      override protected function removeFilters(param1:GTween) : void
      {
         super.removeFilters(param1);
         preview.mc_itemPreview.filters = [itemGlow];
      }
      
      override public function onBuyItem() : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            preview.btn_buy.enableButton = false;
         }
         var _loc1_:Object = {"WID":selectedWodId};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyInventoryItemVO(_loc1_));
      }
   }
}

