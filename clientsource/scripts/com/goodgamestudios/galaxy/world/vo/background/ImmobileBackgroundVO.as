package com.goodgamestudios.galaxy.world.vo.background
{
   import com.goodgamestudios.isocore.vo.IsoObjectVO;
   
   public class ImmobileBackgroundVO extends IsoObjectVO
   {
      
      public var sizeX:int = 1800;
      
      public var sizeY:int = 1200;
      
      public var zoomFactor:Number = 2;
      
      public var pixelSizeX:int;
      
      public var pixelSizeY:int;
      
      public function ImmobileBackgroundVO()
      {
         super();
         _group = "Background";
         _name = "";
         _type = "Immobile";
      }
      
      public function get realSizeX() : int
      {
         return this.sizeX * this.zoomFactor;
      }
      
      public function get realSizeY() : int
      {
         return this.sizeY * this.zoomFactor;
      }
   }
}

