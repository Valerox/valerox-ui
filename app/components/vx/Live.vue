<template>
  <span class="vx-live">
    <!-- "Live" indicator: a soft ping signals that the numbers next to it
         refresh. Only show it when values were really loaded just now. -->
    <svg
      aria-hidden="true"
      width="10"
      height="10"
      viewBox="0 0 12 12"
    ><circle
      class="vx-live__ping"
      cx="6"
      cy="6"
      r="5.5"
      fill="currentColor"
    /><circle
      cx="6"
      cy="6"
      r="5.5"
      fill="currentColor"
    /></svg><slot>Live</slot>
  </span>
</template>
