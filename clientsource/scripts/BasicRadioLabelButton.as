package
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public dynamic class BasicRadioLabelButton extends MovieClip
   {
      
      public var textField:TextField;
      
      public var hitBox:MovieClip;
      
      protected const STATE_UNSELECTED:int = 1;
      
      protected const STATE_SELECTED:int = 2;
      
      protected const STATE_NORMAL:int = 1;
      
      protected const STATE_OVER:int = 2;
      
      protected const STATE_DOWN:int = 3;
      
      protected var _state:int;
      
      protected var _selected:Boolean;
      
      protected var _label:String = "";
      
      public function BasicRadioLabelButton()
      {
         super();
         this._state = this.STATE_UNSELECTED;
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
         removeEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         removeEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveToStage);
      }
      
      protected function init() : void
      {
         addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
         addEventListener(MouseEvent.MOUSE_UP,this.onMouseUp);
         mouseChildren = false;
         mouseEnabled = true;
         this.useHandCursor = true;
         this.buttonMode = true;
         this.label = " ";
         this.updateState();
      }
      
      protected function onRollOut(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.gotoAndStop(this.STATE_NORMAL);
         }
      }
      
      protected function onRollOver(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.gotoAndStop(this.STATE_OVER);
         }
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.gotoAndStop(this.STATE_DOWN);
         }
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         if(enabled)
         {
            this.gotoAndStop(this.STATE_NORMAL);
         }
      }
      
      public function set label(param1:String) : void
      {
         this._label = param1;
         this.updateTextfield();
      }
      
      protected function initElements() : void
      {
         this.textField = this.txt_label;
         this.hitBox = this.mc_hitBox;
      }
      
      public function update() : void
      {
         this.updateState();
      }
      
      protected function updateState() : void
      {
         this.gotoAndStop(this.STATE_NORMAL);
         if(this._selected)
         {
            this.mc_checker.gotoAndStop(this.STATE_SELECTED);
            return;
         }
         this.mc_checker.gotoAndStop(this.STATE_UNSELECTED);
      }
      
      public function set isSelected(param1:Boolean) : void
      {
         this._selected = param1;
         this.updateState();
      }
      
      protected function updateTextfield() : void
      {
         if(this.textField)
         {
            this.textField.text = this._label;
         }
      }
   }
}

