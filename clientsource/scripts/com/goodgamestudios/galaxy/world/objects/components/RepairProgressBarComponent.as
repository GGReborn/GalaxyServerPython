package com.goodgamestudios.galaxy.world.objects.components
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.graphics.utils.ColorUtils;
   import flash.display.Sprite;
   import flash.utils.getTimer;
   
   public class RepairProgressBarComponent implements IProgressBarComponent
   {
      
      private var staticIconLayer:Sprite;
      
      private var interactiveFloorObject:GalaxyInteractiveFloorObject;
      
      private var repairInfo:Repair_ProgressInfo_Component;
      
      public function RepairProgressBarComponent(param1:GalaxyInteractiveFloorObject, param2:Sprite)
      {
         super();
         this.interactiveFloorObject = param1;
         this.staticIconLayer = param2;
      }
      
      public function init() : void
      {
         this.repairInfo = new Repair_ProgressInfo_Component();
         this.repairInfo.mouseChildren = this.repairInfo.mouseEnabled = false;
         this.interactiveFloorObject.bounds = this.interactiveFloorObject.uiBounds;
         this.staticIconLayer.addChild(this.repairInfo);
         this.staticIconLayer.mouseChildren = this.staticIconLayer.mouseEnabled = false;
         this.interactiveFloorObject.executeUpdate(getTimer());
         this.show();
         this.updatePosition();
      }
      
      public function remove() : void
      {
         if(this.repairInfo)
         {
            this.staticIconLayer.mouseChildren = this.staticIconLayer.mouseEnabled = true;
            if(this.staticIconLayer.contains(this.repairInfo))
            {
               this.staticIconLayer.removeChild(this.repairInfo);
            }
            this.repairInfo = null;
         }
      }
      
      public function show() : void
      {
         if(!this.repairInfo)
         {
            this.init();
         }
         if(this.repairInfo.visible == false)
         {
            this.updatePosition();
         }
         this.repairInfo.visible = true;
      }
      
      public function hide() : void
      {
         this.repairInfo.visible = false;
      }
      
      public function update(param1:Number, param2:Number) : void
      {
         var _loc3_:ColorMatrix = null;
         if(this.repairInfo)
         {
            this.repairInfo.barMc.scaleX = param2;
            _loc3_ = new ColorMatrix();
            if(param2 > 0.66)
            {
               _loc3_.colorize(ColorUtils.toColor(Constants_Basic.NORMAL_HP_COLOR),1);
            }
            else if(param2 < 0.33)
            {
               _loc3_.colorize(ColorUtils.toColor(Constants_Basic.LOW_HP_COLOR),1);
            }
            else
            {
               _loc3_.colorize(ColorUtils.toColor(Constants_Basic.MID_HP_COLOR),1);
            }
            this.repairInfo.barMc.filters = [_loc3_.filter];
         }
         else
         {
            this.init();
            this.update(param1,param2);
         }
      }
      
      public function updatePosition() : void
      {
         this.repairInfo.x = 0;
         this.repairInfo.y = 0;
      }
   }
}

