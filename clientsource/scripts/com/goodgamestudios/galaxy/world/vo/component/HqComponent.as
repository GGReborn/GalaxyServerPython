package com.goodgamestudios.galaxy.world.vo.component
{
   import com.goodgamestudios.component.AComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import flash.geom.Point;
   
   public class HqComponent extends AComponent
   {
      
      public static const TYPE:String = "Hq";
      
      private var _eventBillboardPositions:Vector.<Point> = new Vector.<Point>();
      
      public function HqComponent()
      {
         super();
         type = TYPE;
      }
      
      override protected function onInit() : void
      {
         super.onInit();
         this.eventBillboardPositions.push(new Point(Constants_Basic.ISOTILESIZE_X * 1.5,Constants_Basic.ISOTILESIZE_Y * 3));
         this.eventBillboardPositions.push(new Point(Constants_Basic.ISOTILESIZE_X,Constants_Basic.ISOTILESIZE_Y));
         this.eventBillboardPositions.push(new Point(Constants_Basic.ISOTILESIZE_X,Constants_Basic.ISOTILESIZE_Y));
      }
      
      public function get eventBillboardPositions() : Vector.<Point>
      {
         return this._eventBillboardPositions;
      }
      
      public function set eventBillboardPositions(param1:Vector.<Point>) : void
      {
         this._eventBillboardPositions = param1;
      }
   }
}

