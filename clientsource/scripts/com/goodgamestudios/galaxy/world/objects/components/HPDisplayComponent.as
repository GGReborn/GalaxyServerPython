package com.goodgamestudios.galaxy.world.objects.components
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.factories.GalaxyWorldObjectCreator;
   import com.goodgamestudios.galaxy.world.objects.GalaxyInteractiveFloorObject;
   import com.goodgamestudios.graphics.utils.ColorMatrix;
   import com.goodgamestudios.graphics.utils.ColorUtils;
   import com.goodgamestudios.textfield.manager.GoodgameTextFieldManager;
   import com.goodgamestudios.textfield.manager.ITextFieldManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.getTimer;
   
   public class HPDisplayComponent implements IProgressBarComponent
   {
      
      private var staticIconLayer:Sprite;
      
      private var interactiveFloorObject:GalaxyInteractiveFloorObject;
      
      private var hpInfo:MovieClip;
      
      public function HPDisplayComponent(param1:GalaxyInteractiveFloorObject, param2:Sprite)
      {
         super();
         this.interactiveFloorObject = param1;
         this.staticIconLayer = param2;
      }
      
      public function init() : void
      {
         if(this.interactiveFloorObject.worldObjectVO.name == GalaxyWorldObjectCreator.NAME_HQ)
         {
            this.hpInfo = new HP_ProgressInfo_Component_HQ();
         }
         else
         {
            this.hpInfo = new HP_ProgressInfo_Component();
         }
         this.interactiveFloorObject.bounds = this.interactiveFloorObject.uiBounds;
         this.staticIconLayer.addChild(this.hpInfo);
         this.interactiveFloorObject.executeUpdate(getTimer());
         this.updatePosition();
      }
      
      public function remove() : void
      {
         if(this.hpInfo)
         {
            if(this.staticIconLayer.contains(this.hpInfo))
            {
               this.staticIconLayer.removeChild(this.hpInfo);
            }
            this.hpInfo = null;
         }
      }
      
      public function update(param1:Number, param2:Number) : void
      {
         var _loc3_:ColorMatrix = null;
         if(this.hpInfo)
         {
            this.hpInfo.barMc.scaleX = param2;
            _loc3_ = new ColorMatrix();
            if(param2 > Constants_Basic.NORMAL_HP_MIN)
            {
               _loc3_.colorize(ColorUtils.toColor(Constants_Basic.NORMAL_HP_COLOR),1);
            }
            else if(param2 > Constants_Basic.MID_HP_MIN)
            {
               _loc3_.colorize(ColorUtils.toColor(Constants_Basic.MID_HP_COLOR),1);
            }
            else
            {
               _loc3_.colorize(ColorUtils.toColor(Constants_Basic.LOW_HP_COLOR),1);
            }
            this.hpInfo.barMc.filters = [_loc3_.filter];
         }
         else
         {
            this.init();
            this.update(param1,param2);
         }
      }
      
      public function updatePosition() : void
      {
         this.hpInfo.x = 0;
         this.hpInfo.y = 0;
      }
      
      public function hide() : void
      {
         this.hpInfo.visible = false;
      }
      
      public function show() : void
      {
         if(!this.hpInfo)
         {
            this.init();
         }
         if(this.hpInfo.visible == false)
         {
            this.updatePosition();
         }
         this.hpInfo.visible = true;
      }
      
      protected function get textFieldManager() : ITextFieldManager
      {
         return GoodgameTextFieldManager.getInstance();
      }
   }
}

