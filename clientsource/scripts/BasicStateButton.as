package
{
   import flash.events.MouseEvent;
   
   public class BasicStateButton extends BasicButton
   {
      
      protected const STATE_UP:int = 1;
      
      protected const STATE_OVER:int = 2;
      
      protected const STATE_DOWN:int = 3;
      
      protected const STATE_DISABLE:int = 4;
      
      protected const STATE_SELECTED:int = 5;
      
      protected const STATE_SELECTED_OVER:int = 6;
      
      protected var _state:int;
      
      protected var mouseOver:Boolean;
      
      protected var mouseDown:Boolean;
      
      public function BasicStateButton()
      {
         super();
         this._state = this.STATE_UP;
      }
      
      override protected function init() : void
      {
         super.init();
         this.mouseOver = false;
         this.mouseDown = false;
         _selected = false;
         this.updateState();
      }
      
      public function update() : void
      {
         this.updateState();
      }
      
      protected function updateState() : void
      {
         if(enabled)
         {
            if(this.mouseOver)
            {
               if(this.mouseDown && !_selected)
               {
                  this.setState(this.STATE_DOWN);
               }
               else if(_selected)
               {
                  if(this.STATE_SELECTED_OVER <= this.framesLoaded)
                  {
                     this.setState(this.STATE_SELECTED_OVER);
                  }
                  else
                  {
                     this.setState(this.STATE_SELECTED);
                  }
               }
               else
               {
                  this.setState(this.STATE_OVER);
               }
            }
            else if(_selected)
            {
               this.setState(this.STATE_SELECTED);
            }
            else
            {
               this.setState(this.STATE_UP);
            }
         }
         else
         {
            this.setState(this.STATE_DISABLE);
         }
      }
      
      override public function set enableButton(param1:Boolean) : void
      {
         enabled = param1;
         this.updateState();
      }
      
      protected function setState(param1:int) : void
      {
         this._state = param1;
         if(param1 <= this.framesLoaded)
         {
            gotoAndStop(param1);
            initElements();
            this.updateTextfield();
            return;
         }
         gotoAndStop(this.STATE_UP);
      }
      
      override protected function updateTextfield() : void
      {
         if(textField)
         {
            textField.text = _label;
            this.updateTextfieldSize();
            this.updateTextfieldPosition();
         }
         updateBackground();
      }
      
      protected function updateTextfieldSize() : void
      {
      }
      
      protected function updateTextfieldPosition() : void
      {
      }
      
      override public function set isSelected(param1:Boolean) : void
      {
         super.isSelected = param1;
         this.updateState();
      }
      
      override protected function onRollOut(param1:MouseEvent) : void
      {
         this.mouseOver = false;
         this.updateState();
      }
      
      override protected function onRollOver(param1:MouseEvent) : void
      {
         this.mouseOver = true;
         this.updateState();
      }
      
      override protected function onMouseDown(param1:MouseEvent) : void
      {
         this.mouseDown = true;
         this.updateState();
      }
      
      override protected function onMouseUp(param1:MouseEvent) : void
      {
         this.mouseDown = false;
         this.updateState();
      }
   }
}

