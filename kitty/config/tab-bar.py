from kitty.borders import BorderColor


def on_tab_bar_dirty(boss, window, data):
    tab_bar = data["tab_manager"].tab_bar
    if tab_bar.is_vertical or getattr(tab_bar, "_left_margin_matches_first_tab", False):
        return

    update = tab_bar.update

    def update_with_matching_margin(tabs):
        borders_changed = update(tabs)
        if not tabs or tab_bar.tab_bar_align != "start":
            return borders_changed

        geometry = tab_bar.window_geometry
        for index, rect in enumerate(tab_bar.blank_rects):
            if rect[:4] == (0, geometry.top, geometry.left, geometry.bottom):
                if rect.color == BorderColor.tab_bar_left_edge_color:
                    break
                # Kitty samples this color from the first cell and draws it opaque.
                rects = list(tab_bar.blank_rects)
                rects[index] = rect._replace(color=BorderColor.tab_bar_left_edge_color)
                tab_bar.blank_rects = tuple(rects)
                return True
        return borders_changed

    tab_bar.update = update_with_matching_margin
    tab_bar._left_margin_matches_first_tab = True
