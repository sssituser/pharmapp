
<%
  response.setHeader("Cache-Control","no-cache, no-store, must-revalidate");
  response.setHeader("Pragma","no-cache");
  response.setDateHeader("Expires", 0);
%>
<script>
  window.history.forward();
  function noBack() {
      window.history.forward();
  }
  window.onload = noBack;
  window.onpageshow = function(evt) {
      if (evt.persisted) noBack();
  };
  window.onunload = function() {};
</script>
