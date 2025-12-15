package com.goodgamestudios.galaxy.outerspace.objects
{
   import com.goodgamestudios.galaxy.constants.Constants_Outerspace;
   import com.goodgamestudios.galaxy.outerspace.vo.BasicOuterSpaceObjectVO;
   import com.goodgamestudios.galaxy.world.objects.IIngameUICapable;
   import com.goodgamestudios.isocore.vo.VisualVO;
   import flash.display.Sprite;
   
   public class BasicOuterSpaceObject extends VisualOuterSpaceElement implements IIngameUICapable
   {
      
      protected var objectLayer:Sprite;
      
      public function BasicOuterSpaceObject()
      {
         super();
      }
      
      protected function onVOChange(param1:VisualVO) : void
      {
         initVisualRep();
      }
      
      override public function get initialX() : Number
      {
         return vo.x * Constants_Outerspace.POSITION_TILE_SIZE_X - this.basicObjectVO.parentSector.x;
      }
      
      override public function get initialY() : Number
      {
         return vo.y * Constants_Outerspace.POSITION_TILE_SIZE_Y - this.basicObjectVO.parentSector.y;
      }
      
      public function get basicObjectVO() : BasicOuterSpaceObjectVO
      {
         return vo as BasicOuterSpaceObjectVO;
      }
      
      override public function remove() : void
      {
         this.basicObjectVO.updateValuesFromServerSignal.remove(this.onVOChange);
         super.remove();
      }
      
      public function get hasRingMenu() : Boolean
      {
         return false;
      }
      
      public function set hasRingMenu(param1:Boolean) : void
      {
      }
   }
}

