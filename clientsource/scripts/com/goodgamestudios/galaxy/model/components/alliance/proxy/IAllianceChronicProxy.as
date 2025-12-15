package com.goodgamestudios.galaxy.model.components.alliance.proxy
{
   public interface IAllianceChronicProxy
   {
      
      function get dateString() : String;
      
      function get secondsSinceHappened() : Number;
      
      function get clockString() : String;
      
      function get playerName() : String;
      
      function get chronicTextID() : String;
      
      function get textParams() : Array;
   }
}

