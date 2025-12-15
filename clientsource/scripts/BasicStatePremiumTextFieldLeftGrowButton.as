package
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class BasicStatePremiumTextFieldLeftGrowButton extends BasicStateTextFieldLeftGrowButton implements IBasicStatePremiumTextfieldButton
   {
      
      private var _cost:int;
      
      private var iconHolder:emptyMC;
      
      public function BasicStatePremiumTextFieldLeftGrowButton()
      {
         super();
      }
      
      override protected function updateBackgroundSize(param1:Number) : void
      {
         if(myBackground)
         {
            myBackground.width = param1 + 30;
         }
      }
      
      override protected function updateTextfieldPosition() : void
      {
      }
      
      override protected function updateBackgroundPosition() : void
      {
      }
      
      override protected function updateBackground() : void
      {
         super.updateBackground();
         this.cost = this._cost;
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
            if((this as MovieClip).mc_background)
            {
               (this as MovieClip).mc_background.x = -((this as MovieClip).mc_cost.txt_cost.textWidth + 10 + (this as MovieClip).mc_background.width);
               (this as MovieClip).txt_label.x = (this as MovieClip).mc_background.x + 5;
            }
         }
      }
   }
}

