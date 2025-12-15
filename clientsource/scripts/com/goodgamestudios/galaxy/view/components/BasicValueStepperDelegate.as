package com.goodgamestudios.galaxy.view.components
{
   import com.goodgamestudios.signal.IntSignal;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class BasicValueStepperDelegate extends GalaxyFlashUIComponent
   {
      
      private var _maxPage:int = 0;
      
      private var _currentPage:int = 0;
      
      private var _stepLabel:String = "";
      
      public var stepperSwitchPageSignal:IntSignal = new IntSignal();
      
      public function BasicValueStepperDelegate(param1:DisplayObject)
      {
         super(param1);
      }
      
      public function updateSteps(param1:int, param2:int, param3:String) : void
      {
         this.currentPage = param1;
         this.maxPage = param2;
         this.stepLabel = param3;
         this.stepper.btn_leftArrow.update();
         this.stepper.btn_rightArrow.update();
         this.stepper.btn_rightArrow.enableButton = this.maxPage > 0 && param1 < this.maxPage && param1 < this.maxPage + 1;
         this.stepper.btn_leftArrow.enableButton = this.maxPage > 0 && param1 > 0;
         if(this.stepper.txt_site)
         {
            if(param3.length > 0)
            {
               textfieldManager.saveAndSetText(this.stepper.txt_site,param3,[param1 + 1,this.maxPage + 1]);
            }
            else
            {
               textfieldManager.setText(this.stepper.txt_site,param1 + 1 + "/" + (this.maxPage + 1));
            }
         }
      }
      
      override protected function onClick(param1:MouseEvent) : void
      {
         super.onClick(param1);
         if(param1.target is BasicButton && !(param1.target as BasicButton).enabled)
         {
            return;
         }
         switch(param1.target)
         {
            case this.stepper.btn_rightArrow:
            case this.stepper.btn_leftArrow:
               this.onClickArrow(param1);
         }
      }
      
      private function onClickArrow(param1:MouseEvent) : void
      {
         var _loc2_:int = this.currentPage;
         if(param1.target == this.stepper.btn_leftArrow)
         {
            this.currentPage = Math.max(0,this.currentPage - 1);
         }
         else
         {
            this.currentPage = Math.min(this.maxPage,this.currentPage + 1);
         }
         if(_loc2_ != this.currentPage)
         {
            this.stepperSwitchPageSignal.signal(this.currentPage);
         }
      }
      
      public function get stepper() : MovieClip
      {
         return disp as MovieClip;
      }
      
      public function get currentPage() : int
      {
         return this._currentPage;
      }
      
      public function set currentPage(param1:int) : void
      {
         this._currentPage = param1;
      }
      
      public function get maxPage() : int
      {
         return this._maxPage;
      }
      
      public function get stepLabel() : String
      {
         return this._stepLabel;
      }
      
      public function set stepLabel(param1:String) : void
      {
         this._stepLabel = param1;
      }
      
      public function set maxPage(param1:int) : void
      {
         this._maxPage = param1;
      }
   }
}

