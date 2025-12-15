package com.goodgamestudios.galaxy.model.components
{
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.textfield.vo.TextVO;
   
   public class PremiumButtonModel
   {
      
      private var _premiumCosts:Number;
      
      private var _button:BasicButton;
      
      private var modifiyValue:Number;
      
      public function PremiumButtonModel(param1:BasicButton)
      {
         super();
         this._button = param1;
         GalaxyModel.costsData.primeOfferStartedSignal.add(this.setCostToButton);
         GalaxyModel.costsData.primeOfferEndedSignal.add(this.setCostToButton);
         this.modifiyValue = 0;
      }
      
      public function set premiumCosts(param1:Number) : void
      {
         this._premiumCosts = param1;
         this.setCostToButton();
      }
      
      public function setCostToButton() : void
      {
         this.handleIcon();
         if(this._button is IBasicStatePremiumTextfieldButton)
         {
            (this._button as IBasicStatePremiumTextfieldButton).cost = GalaxyModel.costsData.getFinalCostsPremium(this._premiumCosts) + this.modifiyValue;
         }
         else if(this._button.textField)
         {
            GoodgameTextFieldManager.getInstance().registerTextField(this._button.textField,new TextVO((GalaxyModel.costsData.getFinalCostsPremium(this._premiumCosts) + this.modifiyValue).toString()));
         }
      }
      
      private function handleIcon() : void
      {
         if(GalaxyModel.costsData.primeOffer && !GalaxyModel.tutorialData.active)
         {
            (this._button as ISpecialIconContainer).setSpecialIcon(new GalaxyModel.costsData.primeOfferIcon());
         }
         else
         {
            (this._button as ISpecialIconContainer).removeSpecialIcon();
         }
      }
      
      public function modifyForDisplay(param1:Number) : void
      {
         this.modifiyValue = param1;
      }
      
      public function destroy() : void
      {
         GalaxyModel.costsData.primeOfferStartedSignal.remove(this.setCostToButton);
         GalaxyModel.costsData.primeOfferEndedSignal.remove(this.setCostToButton);
      }
      
      public function get button() : BasicButton
      {
         return this._button;
      }
      
      public function get premiumCosts() : Number
      {
         return this._premiumCosts;
      }
   }
}

