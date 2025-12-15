package com.goodgamestudios.galaxy.view.dialogs.worldobject
{
   import com.goodgamestudios.galaxy.view.dialogs.GalaxyDialog;
   import com.goodgamestudios.galaxy.view.dialogs.worldobject.properties.GalaxyWorldObjectDialogProperties;
   import com.goodgamestudios.galaxy.view.helper.WodPicHelper;
   import com.goodgamestudios.galaxy.world.vo.GalaxyWorldObjectVO;
   import com.goodgamestudios.galaxy.world.vo.component.LevelComponent;
   import com.goodgamestudios.galaxy.world.vo.component.UpgradeComponent;
   import com.goodgamestudios.galaxy.world.vo.component.stringComponent.StringComponent;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class GalaxyWorldObjectDialog extends GalaxyDialog
   {
      
      protected var upgradeVO:GalaxyWorldObjectVO;
      
      protected var currentLevel:LevelComponent;
      
      protected var upgradeLevel:LevelComponent;
      
      public function GalaxyWorldObjectDialog(param1:Sprite)
      {
         super(param1);
      }
      
      override protected function applyProperties() : void
      {
         super.applyProperties();
         this.currentLevel = this.dialogProperties.vo.getComponent(LevelComponent.TYPE) as LevelComponent;
         this.upgradeVO = (this.dialogProperties.vo.getComponent(UpgradeComponent.TYPE) as UpgradeComponent).upgradeVO as GalaxyWorldObjectVO;
         if(this.upgradeVO)
         {
            this.upgradeLevel = this.upgradeVO.getComponent(LevelComponent.TYPE) as LevelComponent;
         }
         this.addPic();
      }
      
      override public function destroy() : void
      {
         if(this.upgradeVO)
         {
            this.upgradeVO.destroy();
         }
         super.destroy();
      }
      
      protected function addPic() : void
      {
         var _loc1_:StringComponent = this.dialogProperties.vo.getComponent(StringComponent.TYPE) as StringComponent;
         WodPicHelper.addWodPicWithClassName(_loc1_.getPreviewClipClassName,this.worldObjectInfoDialog.overview.infolayer.assetHolder);
      }
      
      protected function get worldObjectInfoDialog() : MovieClip
      {
         return disp as MovieClip;
      }
      
      protected function get dialogProperties() : GalaxyWorldObjectDialogProperties
      {
         return properties as GalaxyWorldObjectDialogProperties;
      }
   }
}

