<script>
  let { size = 14, color = "currentColor" } = $props();
</script>

<svg
  class="ornament"
  width={size}
  height={size}
  viewBox="0 0 24 24"
  fill="none"
  aria-hidden="true"
>
  <path
    d="M12 0 C12 6.5 13.5 10 12 12 C13.5 14 12 17.5 12 24 C12 17.5 10.5 14 12 12 C10.5 10 12 6.5 12 0 Z
       M0 12 C6.5 12 10 10.5 12 12 C14 10.5 17.5 12 24 12 C17.5 12 14 13.5 12 12 C10 13.5 6.5 12 0 12 Z"
    fill={color}
  />
</svg>

<style>
  .ornament {
    display: inline-block;
    flex-shrink: 0;
  }
</style>
