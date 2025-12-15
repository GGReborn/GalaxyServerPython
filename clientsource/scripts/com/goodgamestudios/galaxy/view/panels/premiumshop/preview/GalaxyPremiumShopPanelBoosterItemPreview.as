package com.goodgamestudios.galaxy.view.panels.premiumshop.preview
{
   import com.goodgamestudios.galaxy.constants.Constants_XML_Ids;
   import com.goodgamestudios.galaxy.controller.commandVO.booster.C2SBuyPlayerBoosterVO;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.BaseDefinitionComponent;
   import com.goodgamestudios.galaxy.world.vo.component.DurationComponent;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.galaxy.world.vo.component.boostcomponent.BoostComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.BoosterStringComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.DisplayObject;
   
   public class GalaxyPremiumShopPanelBoosterItemPreview extends AGalaxyPremiumShopPanelItemPreview implements IGalaxyPremiumShopPanelItemPreview
   {
      
      public function GalaxyPremiumShopPanelBoosterItemPreview(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function fillPreview(param1:GalaxyWorldObjectVO, param2:ShopComponent) : void
      {
         clear();
         saveItemWodIdAnSavePreviewScaleY(param1.wodId);
         var _loc3_:DurationComponent = param1.getComponent(DurationComponent.TYPE) as DurationComponent;
         var _loc4_:BoosterStringComponent = param1.getComponent(StringComponent.TYPE) as BoosterStringComponent;
         var _loc5_:BaseDefinitionComponent = param1.getComponent(BaseDefinitionComponent.TYPE) as BaseDefinitionComponent;
         var _loc6_:BoostComponent = param1.getComponent(BoostComponent.TYPE) as BoostComponent;
         WodPicHelper.addWodPicWithClassName(_loc4_.assetClassName,preview.mc_itemPreview,0,0,1);
         var _loc7_:String = GalaxyModel.languageData.getTextById(_loc5_.baseID + Constants_XML_Ids.PREMIUM_BONUS_SHORT_INFO,[_loc6_.boostValue]);
         textfieldManager.saveAndSetText(preview.txt_title_itemHeadline,_loc5_.baseID + Constants_XML_Ids.PREMIUM_BONUS_NAME);
         textfieldManager.saveAndSetText(preview.txt_copy_itemProperty,Constants_XML_Ids.PREMIUMSHOP_COPY_BONUS,[_loc7_,_loc3_.durationString]);
         textfieldManager.saveAndSetText(preview.txt_copy_itemDesciption,_loc5_.baseID + Constants_XML_Ids.PREMIUMSHOP_BONUS_DESCRIPTION);
         textfieldManager.saveAndSetText(preview.txt_copy_premium,String(Math.ceil(param2.modifiedCostPremium)));
         preview.btn_buy.visible = true;
         preview.btn_buy.toolTipText = Constants_XML_Ids.PREMIUMSHOP_BUY;
         textfieldManager.saveAndSetText(preview.btn_buy.textField,Constants_XML_Ids.PREMIUMSHOP_BUY);
         var _loc8_:int = GalaxyModel.globalInventory.getInventoryAmountByWodId(param1.wodId);
         textfieldManager.saveAndSetText(preview.txt_copy_amount_owned,Constants_XML_Ids.UNITMENU_COPY_UNIT_PROPERTY,[String(_loc8_)]);
      }
      
      override public function removeEventsOnHide() : void
      {
         clear();
         super.removeEventsOnHide();
      }
      
      override public function onBuyItem() : void
      {
         var _loc1_:Object = {"WID":selectedWodId};
         GalaxyModel.smartfoxClient.sendCommandVO(new C2SBuyPlayerBoosterVO(_loc1_));
      }
   }
}

