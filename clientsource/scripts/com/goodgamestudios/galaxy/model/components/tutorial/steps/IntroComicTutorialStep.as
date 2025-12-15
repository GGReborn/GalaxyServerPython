package com.goodgamestudios.galaxy.model.components.tutorial.steps
{
   import com.goodgamestudios.galaxy.constants.Constants_LayoutStates;
   import com.goodgamestudios.galaxy.view.panels.intro.GalaxyIntroComicPanel;
   import com.gskinner.motion.GTween;
   import flash.display.MovieClip;
   
   public class IntroComicTutorialStep extends AbstractTutorialStep
   {
      
      public static const CLOSE_INTROCOMIC:String = "CLOSE_INTROCOMIC";
      
      public function IntroComicTutorialStep()
      {
         super();
      }
      
      override public function init() : void
      {
         super.init();
         layoutManager.state = Constants_LayoutStates.STATE_TUTORIAL_START;
      }
      
      override protected function intSubSteps() : void
      {
         super.intSubSteps();
         setSubStep(CLOSE_INTROCOMIC,GalaxyIntroComicPanel.onFinishIntroComic,saveStep,false);
      }
      
      override public function setQuestCharacter(param1:MovieClip) : MovieClip
      {
         return super.setTipCharacter(param1);
      }
      
      override protected function onStart() : void
      {
         layoutManager.showPanel(GalaxyIntroComicPanel.NAME);
      }
      
      override protected function onCompleteMapTween(param1:GTween) : void
      {
         super.onCompleteMapTween(param1);
      }
   }
}

