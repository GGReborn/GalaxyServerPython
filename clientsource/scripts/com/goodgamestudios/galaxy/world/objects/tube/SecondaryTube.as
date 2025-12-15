package com.goodgamestudios.galaxy.world.objects.tube
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.tube.basic.BasicTube;
   import com.goodgamestudios.galaxy.world.vo.tube.BasicTubeVO;
   import com.goodgamestudios.galaxy.world.vo.tube.SecondaryTubeVO;
   
   public class SecondaryTube extends BasicTube
   {
      
      private const TUBE_SECONDARY:String = "Tube_Secondary_";
      
      private const TO_RIGHT:String = "_To_Right";
      
      private const TO_LEFT:String = "_To_Left";
      
      private const PVE_SUFFIX:String = "TubeGorox";
      
      public function SecondaryTube()
      {
         super();
      }
      
      override protected function initVisualRep() : void
      {
         super.initVisualRep();
         var _loc1_:RegExp = /Tube/g;
         var _loc2_:String = this.tubeVO.tubeClipClassName;
         var _loc3_:String = _loc2_;
         if(GalaxyModel.stationData.stationType == BaseType.PVE)
         {
            _loc3_ = _loc2_.replace(_loc1_,this.PVE_SUFFIX);
         }
         addClipSource(_loc3_);
         setTexturePackerObjectClipPosition(objectClip,this.tubeVO.height);
         if(this.tubeVO.height == 2)
         {
            objectClip.x -= Constants_Basic.ISOTILESIZE_Y / 2;
            objectClip.y -= Constants_Basic.ISOTILESIZE_Y / 4;
         }
         if(this.tubeVO.height == 3)
         {
            objectClip.x -= Constants_Basic.ISOTILESIZE_Y;
            objectClip.y -= Constants_Basic.ISOTILESIZE_Y / 2;
         }
         if(this.tubeVO.tubeClipClassName.indexOf(this.TUBE_SECONDARY + BasicTubeVO.END + this.TO_RIGHT) > -1)
         {
            objectClip.x += Constants_Basic.ISOTILESIZE_Y / 2;
            objectClip.y -= Constants_Basic.ISOTILESIZE_Y / 4;
         }
         if(this.tubeVO.tubeClipClassName.indexOf(this.TUBE_SECONDARY + BasicTubeVO.END + this.TO_LEFT) > -1)
         {
            objectClip.x -= Constants_Basic.ISOTILESIZE_Y / 2;
            objectClip.y += Constants_Basic.ISOTILESIZE_Y / 4;
         }
         addExpandButton();
      }
      
      private function get tubeVO() : SecondaryTubeVO
      {
         return vo as SecondaryTubeVO;
      }
   }
}

