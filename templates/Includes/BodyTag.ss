<body
    class="
        title-colour-$TitleColour
        <% if $SimpleLayout %>
            simple-layout no-rocket-show no-quote no-video
        <% else %>
            <% if $NoRocketShow %>no-rocket-show<% else %>has-rocket-show theme-rocket<% end_if %>
            <% if $HasQuote %>has-quote<% else %>no-quote<% end_if %>
            <% if $HasVideo %>has-video<% else %>no-video<% end_if %>
        <% end_if %>
    "
    id="top"
    <% if not $SimpleLayout %>
        <% if $RandomImage %>data-bg-image="$RandomImage"<% end_if %>
        <% if $RandomImageX %>data-bg-image-x="$RandomImageX.Nice"<% end_if %>
        <% if $RandomImageY %>data-bg-image-y="$RandomImageY.Nice"<% end_if %>
        <% if $VimeoVideoID %>data-video-id="$VimeoVideoID"<% end_if %>
    <% end_if %>
    data-shadow-over-logo="$ShadowOverLogo"
    <%-- data-theme="" --%>
    data-theme="theme-<% if $DefaultTheme %>$DefaultTheme<% else %>sun<% end_if %>"
>
