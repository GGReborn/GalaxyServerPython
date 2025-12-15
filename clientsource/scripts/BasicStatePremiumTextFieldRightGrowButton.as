package
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class BasicStatePremiumTextFieldRightGrowButton extends BasicStateTextFieldRightGrowButton implements IBasicStatePremiumTextfieldButton
   {
      
      private var _cost:int;
      
      private const DEFAULTCOSTWIDTH:int = 35;
      
      private const PREMIUMCOSTPLACEHOLDERIDENTIFY:int = -1;
      
      private var iconHolder:emptyMC;
      
      public function BasicStatePremiumTextFieldRightGrowButton()
      {
         super();
      }
      
      override protected function updateTextfieldPosition() : void
      {
         if(textField)
         {
            textField.x = 0;
         }
      }
      
      override protected function updateBackgroundSize(param1:Number) : void
      {
         if(myBackground)
         {
            myBackground.width = param1 + 20;
         }
      }
      
      override protected function updateBackgroundPosition() : void
      {
         if(myBackground)
         {
            myBackground.x = -10;
         }
      }
      
      override protected function updateBackground() : void
      {
         super.updateBackground();
         if(this._cost != this.PREMIUMCOSTPLACEHOLDERIDENTIFY)
         {
            this.cost = this._cost;
         }
      }
      
      override protected function initElements() : void
      {
         super.initElements();
         this.iconHolder = (this as MovieClip).specialIconHolder;
      }
      
      public function setSpecialIcon(param1:DisplayObject) : void
      {
         this.iconHolder.clear();
         this.iconHolder.addChild(param1);
      }
      
      public function removeSpecialIcon() : void
      {
         this.iconHolder.clear();
      }
      
      public function set cost(param1:int) : void
      {
         this._cost = param1;
         if((this as MovieClip).mc_cost)
         {
            (this as MovieClip).mc_cost.txt_cost.text = String(this._cost);
            (this as MovieClip).mc_cost.x = (this as MovieClip).mc_background.x + (this as MovieClip).mc_background.width - this.DEFAULTCOSTWIDTH + ((this as MovieClip).mc_cost.txt_cost.textWidth + 5);
            if(this.iconHolder)
            {
               this.iconHolder.x = (this as MovieClip).mc_cost.x + (this as MovieClip).mc_cost.width - 20;
            }
         }
      }
      
      public function setPlaceHolder() : void
      {
         this._cost = this.PREMIUMCOSTPLACEHOLDERIDENTIFY;
         if((this as MovieClip).mc_cost)
         {
            (this as MovieClip).mc_cost.txt_cost.text = "--";
            (this as MovieClip).mc_cost.x = (this as MovieClip).mc_background.x + (this as MovieClip).mc_background.width - this.DEFAULTCOSTWIDTH + ((this as MovieClip).mc_cost.txt_cost.textWidth + 5);
         }
      }
   }
}

