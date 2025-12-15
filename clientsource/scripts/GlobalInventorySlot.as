package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol3386")]
   public dynamic class GlobalInventorySlot extends MovieClip
   {
      
      public var amount:MovieClip;
      
      public var slot_closed_bg:MovieClip;
      
      public var slot_closed_front:MovieClip;
      
      public var icon_lock:MovieClip;
      
      public var btn_delete:Btn_Delete;
      
      public var txt_name:TextField;
      
      public var icon_layer:emptyMC;
      
      public var free_slot_bg:GlobalInventorySlotFree;
      
      public var slot_frame:GlobalInventorySlotFrame;
      
      public function GlobalInventorySlot()
      {
         super();
      }
   }
}

