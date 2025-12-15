package com.goodgamestudios.galaxy.world.objects.tube
{
   import com.goodgamestudios.galaxy.constants.Constants_Basic;
   import com.goodgamestudios.galaxy.constants.shared.BaseType;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.world.objects.tube.basic.BasicTube;
   import com.goodgamestudios.galaxy.world.vo.tube.BuildingTubeVO;
   import com.goodgamestudios.rendering.clipsource.IExternalClipSource;
   
   public class BuildingTube extends BasicTube
   {
      
      private const PVE_SUFFIX:String = "Gorox";
      
      public function BuildingTube()
      {
         super();
      }
      
      override protected function validateTubes() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc7_:IExternalClipSource = null;
         var _loc1_:String = "";
         if(GalaxyModel.stationData.stationType == BaseType.PVE)
         {
            _loc1_ = this.PVE_SUFFIX;
         }
         var _loc2_:int = Math.max(this.tubeVO.height,this.tubeVO.width);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this.tubeVO.directionLeft && _loc3_ == 0)
            {
               _loc6_ = "Tube" + _loc1_ + "_Building_With_Connection_To_Left_Size_1_Tube" + _loc1_;
            }
            else if(!this.tubeVO.directionLeft && _loc3_ == _loc2_ - 1)
            {
               _loc6_ = "Tube" + _loc1_ + "_Building_With_Connection_To_Right_Size_1_Tube" + _loc1_;
            }
            else
            {
               _loc6_ = "Tube" + _loc1_ + "_Building_Without_Connection_Size_1_Tube" + _loc1_;
            }
            _loc4_ = _loc3_ * (Constants_Basic.ISOTILESIZE_X / 2);
            _loc7_ = addClipSource(_loc6_);
            setTexturePackerObjectClipPosition(objectClip,1);
            objectClip.x += _loc4_;
            objectClip.y += _loc3_ * (Constants_Basic.ISOTILESIZE_Y / 2);
            _loc3_ += 1;
            _loc3_--;
            if(this.tubeVO.betweenTiles)
            {
               objectClip.y += Constants_Basic.ISOTILESIZE_Y / 4;
               objectClip.x -= Constants_Basic.ISOTILESIZE_X / 4;
            }
            _loc3_++;
         }
      }
      
      public function get tubeVO() : BuildingTubeVO
      {
         return vo as BuildingTubeVO;
      }
   }
}

