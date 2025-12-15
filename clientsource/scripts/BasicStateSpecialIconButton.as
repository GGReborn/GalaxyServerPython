package
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   
   public class BasicStateSpecialIconButton extends BasicStateButton implements ISpecialIconContainer
   {
      
      private var iconHolder:emptyMC;
      
      public function BasicStateSpecialIconButton()
      {
         super();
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
   }
}

