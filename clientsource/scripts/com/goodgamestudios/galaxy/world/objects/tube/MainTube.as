package com.goodgamestudios.galaxy.world.objects.tube
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.tube.basic.BasicTube;
   import com.goodgamestudios.galaxy.world.tubesystem.GalaxyTubeSystem;
   import com.goodgamestudios.galaxy.world.vo.tube.MainTubeVO;
   
   public class MainTube extends BasicTube
   {
      
      private const PVE_SUFFIX:String = "TubeGorox";
      
      public function MainTube()
      {
         super();
      }
      
      override protected function validateTubes() : void
      {
         var _loc1_:RegExp = /Tube/g;
         var _loc2_:String = this.tubeVO.tubeClipClassName;
         var _loc3_:String = _loc2_;
         if(GalaxyModel.stationData.stationType == BaseType.PVE)
         {
            _loc3_ = _loc2_.replace(_loc1_,this.PVE_SUFFIX);
         }
         addClipSource(_loc3_);
         setTexturePackerObjectClipPosition(objectClip,1);
         objectClip.x += Constants_Basic.ISOTILESIZE_Y / 2 * (this.tubeVO.width - 1);
         if(this.tubeVO.width == 3)
         {
            objectClip.y += Constants_Basic.ISOTILESIZE_Y / 2;
         }
         if(this.tubeVO.width == 2)
         {
            objectClip.y += Constants_Basic.ISOTILESIZE_Y / 4;
         }
         if(this.tubeVO.tubeClipClassName == GalaxyTubeSystem.END_TO_LEFT_SIZE_1)
         {
            objectClip.x -= Constants_Basic.ISOTILESIZE_Y / 2;
            objectClip.y -= Constants_Basic.ISOTILESIZE_Y / 4;
         }
         if(this.tubeVO.tubeClipClassName == GalaxyTubeSystem.END_TO_RIGHT_SIZE_1)
         {
            objectClip.x += Constants_Basic.ISOTILESIZE_Y / 2;
            objectClip.y += Constants_Basic.ISOTILESIZE_Y / 4;
         }
         addExpandButton();
      }
      
      private function get tubeVO() : MainTubeVO
      {
         return vo as MainTubeVO;
      }
   }
}

