package com.goodgamestudios.isocore.vo.ground
{
   import com.goodgamestudios.isocore.vo.IsoObjectVO;
   
   public class BasicGroundVO extends IsoObjectVO
   {
      
      public function BasicGroundVO()
      {
         super();
      }
      
      override public function calcBounds() : void
      {
         if(_isoRotation % 2 == 0)
         {
            _x2 = _x + _width;
            _y2 = _y + _height;
         }
         else
         {
            _x2 = _x + _height;
            _y2 = _y + _width;
         }
      }
   }
}

