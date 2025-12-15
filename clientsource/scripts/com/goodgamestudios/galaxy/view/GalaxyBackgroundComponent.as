package com.goodgamestudios.galaxy.view
{
   import com.goodgamestudios.basic.EnvGlobalsHandler;
   import com.goodgamestudios.basic.IEnvironmentGlobals;
   import com.goodgamestudios.basic.view.BasicBackgroundComponent;
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.Constants_LoadingPriority;
   import com.goodgamestudios.galaxy.view.helper.BitmapClipLoaderHelper;
   import flash.display.Sprite;
   
   public class GalaxyBackgroundComponent extends BasicBackgroundComponent
   {
      
      public var scaleLayer:Sprite;
      
      private const SUPPORT_BTN_OFFSET:int = 25;
      
      public function GalaxyBackgroundComponent(param1:GalaxyTitle)
      {
         super(param1);
         this.scaleLayer = new Sprite();
         this.scaleLayer.graphics.beginFill(Constants_Basic.SPACECOLOR);
         this.scaleLayer.graphics.drawRect(0,0,Constants_Basic.GAME_WIDTH,Constants_Basic.GAME_HEIGHT);
         this.scaleLayer.graphics.endFill();
         this.scaleLayer.x = -this.scaleLayer.width / 2;
         this.scaleLayer.y = -this.scaleLayer.height / 2;
         background.holder.addChildAt(this.scaleLayer,0);
      }
      
      public function createDisp() : void
      {
         var _loc1_:String = EnvGlobalsHandler.globals.baseURL + "/" + ItemVersions.instance.getItemPath("MainBackgroundAsset");
         var _loc2_:String = "MainBackground";
         BitmapClipLoaderHelper.loadBitmap(background.holder,_loc1_,_loc2_,false,Constants_LoadingPriority.LOADING_PRIORITY_HIGH);
      }
      
      override public function updatePosition() : void
      {
         var _loc1_:Number = NaN;
         if(Boolean(background) && Boolean(background.stage))
         {
            if(this.env.hasNetworkBuddies)
            {
               this.scaleLayer.scaleX = this.scaleLayer.scaleY = background.stage.stageWidth / Constants_Basic.GAME_WIDTH;
            }
            else
            {
               this.scaleLayer.scaleX = this.scaleLayer.scaleY = background.stage.stageHeight / Constants_Basic.GAME_HEIGHT;
            }
            _loc1_ = this.scaleLayer.scaleX;
            background.x = background.stage.stageWidth / 2;
            background.y = background.stage.stageHeight / 2;
            progressBar.x = (background.stage.stageWidth - Constants_Basic.GAME_WIDTH * _loc1_) / 2 + Constants_Basic.GAME_WIDTH * _loc1_ / 2;
            progressBar.y = 500 * _loc1_;
            versionTextfield.y = background.stage.stageHeight / 2 - versionTextfield.height;
            versionTextfield.x = background.stage.stageWidth / 2 - versionTextfield.width;
            supportBtn.y = background.stage.stageHeight / 2 - versionTextfield.height - this.SUPPORT_BTN_OFFSET;
            supportBtn.x = background.stage.stageWidth / 2 - this.SUPPORT_BTN_OFFSET;
         }
      }
      
      override public function destroy() : void
      {
      }
      
      override protected function get env() : IEnvironmentGlobals
      {
         return EnvGlobalsHandler.globals;
      }
   }
}

