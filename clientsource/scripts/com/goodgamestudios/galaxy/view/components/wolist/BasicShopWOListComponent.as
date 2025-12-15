package com.goodgamestudios.galaxy.view.components.wolist
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.wovalues.GalaxyWOValueVO;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.ShopComponent;
   import com.goodgamestudios.signal.ArraySignal;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class BasicShopWOListComponent extends BasicWOListComponent
   {
      
      public var onSelectShopItemSignal:ArraySignal = new ArraySignal();
      
      public function BasicShopWOListComponent(param1:DisplayObject)
      {
         super(param1);
      }
      
      override public function addEventsOnShow() : void
      {
         super.addEventsOnShow();
         GalaxyModel.costsData.primeOfferStartedSignal.add(this.fillItemsByGroup);
         GalaxyModel.costsData.primeOfferEndedSignal.add(this.fillItemsByGroup);
      }
      
      override public function removeEventsOnHide() : void
      {
         GalaxyModel.costsData.primeOfferStartedSignal.remove(this.fillItemsByGroup);
         GalaxyModel.costsData.primeOfferEndedSignal.remove(this.fillItemsByGroup);
         super.removeEventsOnHide();
      }
      
      override public function fillItemsByGroup() : void
      {
         super.fillItemsByGroup();
      }
      
      protected function fillAmountInfo(param1:MovieClip, param2:GalaxyWorldObjectVO) : void
      {
      }
      
      protected function collectPriceInfo(param1:MovieClip, param2:ShopComponent) : void
      {
         var _loc3_:Vector.<GalaxyWOValueVO> = null;
         var _loc4_:GalaxyWOValueVO = null;
         _loc3_ = new Vector.<GalaxyWOValueVO>();
         param1.mc_contentHolder.specialIconHolder.clear();
         if(param2.costTitan > 0)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.icon = Icon_Titan;
            _loc4_.type = "!titan";
            _loc4_.value = param2.costTitan;
            _loc4_.enough = GalaxyModel.stationData.stationResource.titan >= param2.costTitan;
            _loc3_.push(_loc4_);
         }
         if(param2.costEnergy > 0)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.icon = Icon_Energy;
            _loc4_.type = "!energy";
            _loc4_.value = param2.costEnergy;
            _loc4_.enough = GalaxyModel.stationData.stationResource.energy >= param2.costEnergy;
            _loc3_.push(_loc4_);
         }
         if(param2.costSilicon > 0)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.icon = Icon_Silicon;
            _loc4_.type = "!silicon";
            _loc4_.value = param2.costSilicon;
            _loc4_.enough = GalaxyModel.stationData.stationResource.silicon >= param2.costSilicon;
            _loc3_.push(_loc4_);
         }
         if(Math.ceil(param2.modifiedCostPremium) > 0)
         {
            _loc4_ = new GalaxyWOValueVO();
            _loc4_.icon = Icon_Premium;
            _loc4_.type = "!premium";
            _loc4_.value = Math.ceil(param2.modifiedCostPremium);
            _loc4_.enough = GalaxyModel.userData.premium >= Math.ceil(param2.modifiedCostPremium);
            _loc3_.push(_loc4_);
            if(GalaxyModel.costsData.primeOffer && !GalaxyModel.tutorialData.active)
            {
               param1.mc_contentHolder.specialIconHolder.addChild(new GalaxyModel.costsData.primeOfferIcon() as MovieClip);
            }
         }
         this.fillPriceInfo(param1,_loc3_);
      }
      
      protected function fillPriceInfo(param1:MovieClip, param2:Vector.<GalaxyWOValueVO>) : void
      {
         var _loc5_:MovieClip = null;
         var _loc3_:int = 4;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.mc_contentHolder.getChildByName("txt_cost" + _loc4_) as MovieClip;
            if(_loc4_ < param2.length)
            {
               textfieldManager.setText(_loc5_.txt_cost,String(param2[_loc4_].value));
               (_loc5_.holder as GoodgameMovieClip).replaceIcon(param2[_loc4_].icon);
               _loc5_.holder.mouseEnabled = true;
               _loc5_.holder.mouseChildren = true;
               param2[_loc4_].icon.scaleX = param2[_loc4_].icon.scaleY = 0.8;
               _loc5_.notEnough.visible = !param2[_loc4_].enough;
               _loc5_.visible = true;
            }
            else
            {
               _loc5_.visible = false;
            }
            _loc4_++;
         }
      }
      
      public function onRemoveDragItem() : void
      {
      }
   }
}

