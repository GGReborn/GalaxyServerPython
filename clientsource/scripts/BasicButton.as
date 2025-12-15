package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public dynamic class BasicButton extends MovieClip
   {
      
      protected var disableButton:NewBasicColorMatrix = new NewBasicColorMatrix();
      
      public var textField:TextField;
      
      protected var myBackground:MovieClip;
      
      protected var _selected:Boolean;
      
      protected var _minWidth:int = 70;
      
      protected var _label:String = "";
      
      protected var textXOffset:Number = 0;
      
      protected var initScale:Number;
      
      protected var mouseOverScale:Number = 1.05;
      
      public function BasicButton()
      {
         super();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         this.initElements();
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         this.init();
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveToStage);
      }
      
      protected function onRemoveToStage(param1:Event) : void
      {
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveToStage);
         removeEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         removeEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
      }
      
      protected function init() : void
      {
         useHandCursor = true;
         buttonMode = true;
         mouseChildren = false;
         tabEnabled = false;
         this.label = " ";
         this.disableButton.desaturate();
         this.enableButton = enabled;
         this.initScale = Math.min(this.scaleX,this.scaleY);
         addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
      }
      
      protected function initElements() : void
      {
         this.textField = this.txt_label;
         this.myBackground = this.mc_background;
      }
      
      public function set minWidth(param1:int) : void
      {
         this._minWidth = param1;
         this.updateTextfield();
      }
      
      public function set label(param1:String) : void
      {
         this._label = param1;
         this.updateTextfield();
      }
      
      protected function updateTextfield() : void
      {
         if(this.textField)
         {
            this.textField.text = this._label;
         }
         this.updateBackground();
      }
      
      protected function updateBackground() : void
      {
      }
      
      public function set enableButton(param1:Boolean) : void
      {
         enabled = param1;
         this.filters = param1 ? null : [this.disableButton.filter];
         this.updateTextfield();
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         this._selected = param1;
      }
      
      public function get isSelected() : Boolean
      {
         return this._selected;
      }
      
      protected function onRollOut(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.scaleX = this.scaleY = this.initScale;
         }
      }
      
      protected function onRollOver(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.scaleX = this.scaleY = this.initScale * this.mouseOverScale;
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.scaleX = this.scaleY = this.initScale - 0.05;
         }
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.scaleX = this.scaleY = this.initScale;
         }
      }
   }
}

