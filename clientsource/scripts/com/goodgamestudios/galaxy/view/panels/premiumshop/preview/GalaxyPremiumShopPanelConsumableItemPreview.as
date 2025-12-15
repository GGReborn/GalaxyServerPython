package com.goodgamestudios.galaxy.view.panels.premiumshop.preview
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.shop.C2SBuyInventoryItemVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.gskinner.motion.GTween;
   import flash.display.DisplayObject;
   
   public class GalaxyPremiumShopPanelConsumableItemPreview extends AGalaxyPremiumShopPanelItemPreview implements IGalaxyPremiumShopPanelItemPreview
   {
      
      public function GalaxyPremiumShopPanelConsumableItemPreview(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function fillPreview(param1:GalaxyWorldObjectVO, param2:ShopComponent) : void
      {
         saveItemWodIdAnSavePreviewScaleY(param1.wodId);
         clear();
         var _loc3_:DurationComponent = param1.getComponent(DurationComponent.TYPE) as DurationComponent;
         GoodgameMovieClip(preview.mc_itemPreview).clear();
         WodPicHelper.addWodPicWithClassName(param1.type + "_" + param1.name + "_" + param1.wodId,preview.mc_itemPreview,0,0,5,true);
         textfieldManager.saveAndSetText(preview.txt_copy_itemProperty,Constants_XML_Ids.PREMIUMSHOP_TT_GENERAL_SHIELD_EFFECT);
         preview.txt_copy_itemProperty.appendText(" " + _loc3_.durationString);
         textfieldManager.saveAndSetText(preview.txt_title_itemHeadline,param1.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_NAME);
         textfieldManager.saveAndSetText(preview.txt_copy_itemDesciption,param1.wodId + Constants_XML_Ids.PREMIUMSHOP_GENERAL_DESCRIPTION);
         textfieldManager.saveAndSetText(preview.txt_copy_premium,String(Math.ceil(param2.modifiedCostPremium)));
         textfieldManager.saveAndSetText(preview.btn_buy.textField,Constants_XML_Ids.PREMIUMSHOP_BUY);
         preview.btn_buy.toolTipText = Constants_XML_Ids.PREMIUMSHOP_BUY;
         preview.btn_buy.visible = true;
         preview.txt_copy_amount_owned.visible = true;
         var _loc4_:int = GalaxyModel.globalInventory.getInventoryAmountByWodId(param1.wodId);
         textfieldManager.saveAndSetText(preview.txt_copy_amount_owned,Constants_XML_Ids.UNITMENU_COPY_UNIT_PROPERTY,[String(_loc4_)]);
      }
      
      override protected function removeFilters(param1:GTween) : void
      {
         super.removeFilters(param1);
         preview.mc_itemPreview.filters = [itemGlow];
      }
      
      override public function onBuyItem() : void
      {
         var _loc1_:Object = {"WID":selectedWodId};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyInventoryItemVO(_loc1_));
      }
   }
}

