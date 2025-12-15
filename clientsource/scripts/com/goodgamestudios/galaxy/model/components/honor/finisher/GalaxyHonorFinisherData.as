package com.goodgamestudios.galaxy.model.components.honor.finisher
{
   import com.goodgamestudios.galaxy.constants.Constants_Honor;
   import com.goodgamestudios.galaxy.constants.Constants_Resources;
   import com.goodgamestudios.galaxy.factories.GalaxyRewardCreator;
   import com.goodgamestudios.galaxy.model.GalaxyModel;
   import com.goodgamestudios.galaxy.model.components.GalaxyDialogHandler;
   import com.goodgamestudios.galaxy.model.components.quest.RewardVO;
   import com.goodgamestudios.galaxy.view.dialogs.honor.GalaxyHonorFinisherDialog;
   import com.goodgamestudios.galaxy.view.dialogs.properties.GalaxyHonorFinisherDialogPropteries;
   
   public class GalaxyHonorFinisherData
   {
      
      private var honorFinsisherVO:HonorFinisherVO;
      
      public function GalaxyHonorFinisherData()
      {
         super();
      }
      
      public function parseHCF(param1:Object) : void
      {
         if(GalaxyModel.tutorialData.active)
         {
            return;
         }
         this.honorFinsisherVO = new HonorFinisherVO();
         this.honorFinsisherVO = new HonorFinisherVO();
         this.honorFinsisherVO.userHonorPoints = param1.UH;
         this.honorFinsisherVO.userHonorRanking = param1.UHR;
         this.honorFinsisherVO.allianceHonorPoints = param1.AH;
         this.honorFinsisherVO.allianceHonorRanking = param1.AHR;
         this.honorFinsisherVO.allianceReward = param1.AR ? this.parseReward(param1.AR) : this.createAllianceLooserReward();
         this.honorFinsisherVO.userReward = param1.UR ? this.parseReward(param1.UR) : this.createUserLooserReward();
         if(this.honorFinsisherVO.userHonorRanking <= Constants_Honor.BEST_RANK_MAX)
         {
            this.honorFinsisherVO.rankingCategory = Constants_Honor.BEST_RANKING;
         }
         else if(this.honorFinsisherVO.userHonorRanking <= Constants_Honor.MID_RANK_MAX)
         {
            this.honorFinsisherVO.rankingCategory = Constants_Honor.MID_RANKING;
         }
         else
         {
            this.honorFinsisherVO.rankingCategory = Constants_Honor.LOW_RANKING;
         }
         GalaxyDialogHandler.getInstance().registerDialogs(GalaxyHonorFinisherDialog.NAME,new GalaxyHonorFinisherDialogPropteries(this.honorFinsisherVO),true);
      }
      
      private function createAllianceLooserReward() : Vector.<RewardVO>
      {
         var _loc1_:Vector.<RewardVO> = new Vector.<RewardVO>();
         var _loc2_:RewardVO = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(Constants_Resources.TITAN,0);
         _loc1_.push(_loc2_);
         _loc2_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(Constants_Resources.SILICON,0);
         _loc1_.push(_loc2_);
         _loc2_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(Constants_Resources.ENERGY,0);
         _loc1_.push(_loc2_);
         return _loc1_;
      }
      
      private function createUserLooserReward() : Vector.<RewardVO>
      {
         var _loc1_:Vector.<RewardVO> = new Vector.<RewardVO>();
         var _loc2_:RewardVO = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(Constants_Resources.PREMIUM,0);
         _loc1_.push(_loc2_);
         return _loc1_;
      }
      
      private function parseReward(param1:String) : Vector.<RewardVO>
      {
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:RewardVO = null;
         var _loc2_:Vector.<RewardVO> = new Vector.<RewardVO>();
         var _loc3_:Array = param1.split(GalaxyRewardCreator.SEPERATOR_DOLLAR);
         if(_loc3_.length >= 1)
         {
            _loc3_.pop();
         }
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.split(GalaxyRewardCreator.SEPERATOR_EXCLAMATION);
            _loc6_ = int(_loc5_.shift());
            _loc7_ = String(_loc5_.shift());
            _loc8_ = GalaxyRewardCreator.getInstance().createRewardVObyRewardType(_loc7_,_loc6_);
            _loc2_.push(_loc8_);
         }
         return _loc2_;
      }
   }
}

