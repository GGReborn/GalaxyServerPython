package com.goodgamestudios.galaxy.world.objects.components
{
   public interface IProgressBarComponent
   {
      
      function init() : void;
      
      function remove() : void;
      
      function show() : void;
      
      function hide() : void;
      
      function update(param1:Number, param2:Number) : void;
      
      function updatePosition() : void;
   }
}

