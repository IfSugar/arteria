<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="X-UA-Compatible" content="IE=Edge"/>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
<meta http-equiv="Pragma" content="no-cache"/>
<meta http-equiv="Expires" content="-1"/>
<link rel="shortcut icon" href="images/favicon.png"/>
<link rel="icon" href="images/favicon.png"/>
<title>Arteria</title>
<!-- arteria-version: 2.4.0 (must match VERSION in arteria.sh) -->
<link rel="stylesheet" type="text/css" href="index_style.css"/>
<link rel="stylesheet" type="text/css" href="form_style.css"/>
<script type="text/javascript" src="/js/jquery.js"></script>
<script type="text/javascript" src="/state.js"></script>
<script type="text/javascript" src="/general.js"></script>
<script type="text/javascript" src="/popup.js"></script>
<script type="text/javascript" src="/help.js"></script>
<script type="text/javascript" src="/validator.js"></script>
<style>
#ar {
	--surface: #2b3539;
	--line: #3d4a4f;
	--axis: #4a585d;
	--ink: #f0efec;
	--ink-2: #c3c2b7;
	--muted: #93a9b1;
	--accent: #ffcc00;
	--dn: #59c3ff;
	--up: #ff8a3d;
	--dnt: #9bdcff;
	--upt: #ffb27a;
	--mesh: #a99cf5;
	--bad: #ff9c8a;
	--warn: #ffcc00;       /* warnings: the same on every theme */
	--ctl: #6b7b80;        /* the controls' borders, their "on" fill, the fields, tracks and icon tiles: the firmware's slate */
	--ctl-on: #3a4549;
	--field: #1f272a;
	--track: #1a2225;
	--tile: #1c2427;
	--scroll: #4a585d;
	--bar-line: #7d8c90;
	--big: #4d595d;        /* the expanded view's background */
	--floor1: #43535b; --floor2: #2e3b41; --wall1: #28343a; --wall2: #1b2428;   /* the room on the map */
	width: 728px;
	margin: 0 auto;
	font-family: system-ui, -apple-system, "Segoe UI", Arial, sans-serif;
	color: var(--ink);
	font-size: 12px;
}
#ar * { box-sizing: border-box; }
#ar button { font-family: inherit; cursor: pointer; }
#ar button:focus-visible { outline: 2px solid var(--accent); outline-offset: 2px; }
/* The tab bar: its controls 6px clear of its line, and 6px below the panel's top (the panel's own 5px, plus 1px) */
#ar .ar-bar { display: flex; align-items: center; gap: 10px; height: 41px; padding-bottom: 6px; border-bottom: 1px solid var(--bar-line); margin: 1px 0 12px; }
#ar .ar-tabs { display: flex; gap: 10px; align-self: stretch; margin-bottom: -6px; }   /* the tabs reach down to the line, their text level with the controls' */
#ar .ar-tabs button { background: none; border: 0; border-bottom: 2px solid transparent; color: #e3eaec; font-size: 13px; padding: 0 6px 5px; min-width: 44px; margin-bottom: -1px; }
#ar .ar-tabs button:hover { color: #fff; }
#ar .ar-tabs button.on { color: #fff; border-bottom-color: var(--accent); font-weight: 600; cursor: default; }
#ar .ar-sum { flex: 1; display: flex; align-items: baseline; justify-content: flex-end; gap: 12px; white-space: nowrap; font-variant-numeric: tabular-nums; color: var(--ink); }
#ar .ar-sum .k { color: #e3eaec; }
#ar .ar-sum b { font-weight: 600; }
#ar .ar-sum .v { display: inline-block; min-width: 10.6ch; }   /* room for the widest number ("↓ 99.9 MB/s"), so nothing moves as numbers change */
#ar .ar-sum .n { display: inline-block; min-width: 9.6ch; text-align: right; }
#ar .ar-sum .dn { color: var(--dnt); font-weight: 700; }
#ar .ar-sum .up { color: var(--upt); font-weight: 700; }
/* Every pill-shaped control is the same: 34px tall overall, a dark fill, the same border, 12px text, 14px sides */
#ar .ar-unit { display: flex; flex: none; height: 34px; border: 1px solid var(--ctl); border-radius: 17px; overflow: hidden; background: var(--surface); }
#ar .ar-unit button { background: none; border: 0; margin: 0; padding: 0 14px; min-width: 34px; color: #c3c2b7; font-size: 12px; font-weight: 600; font-variant-numeric: tabular-nums; }
#ar .ar-unit button:hover { color: #fff; }
#ar .ar-unit button.on { background: var(--ctl-on); color: #fff; cursor: default; }
#ar .ar-live { height: 34px; padding: 0 14px; display: flex; align-items: center; gap: 8px; border-radius: 17px; border: 1px solid var(--ctl); background: var(--surface); color: var(--ink); font-size: 12px; font-weight: 600; white-space: nowrap; flex: none; }
#ar .ar-live .dot { width: 8px; height: 8px; border-radius: 4px; background: var(--muted); flex: none; }
#ar .ar-live.live .dot { background: #3ddc97; animation: arblink 1.6s ease-in-out infinite; }
#ar .ar-live.warn .dot { background: var(--warn); }
#ar .ar-ibtn { width: 34px; height: 34px; flex: none; margin: 0; padding: 0; display: flex; align-items: center; justify-content: center; border-radius: 17px; border: 1px solid var(--ctl); background: var(--surface); color: var(--ink); }
#ar .ar-ibtn:hover { background: var(--ctl-on); }
#ar .ar-stage { position: relative; width: 728px; height: 518px; border-radius: 12px; background: var(--surface); border: 1px solid var(--line); overflow: hidden; overflow: clip; }   /* clip: never scrolled, not even to show a focused label */
#ar .ar-view { display: none; position: absolute; left: 0; top: 0; width: 726px; height: 516px; }
#ar .ar-view.on { display: block; }
#ar .ar-view > svg { position: absolute; left: -1px; top: -1px; display: block; }
#ar .eyebrow { font-size: 10.5px; line-height: 13px; font-weight: 600; letter-spacing: .08em; text-transform: uppercase; color: var(--muted); }
#ar .ar-over { position: absolute; font-size: 11px; line-height: 15px; color: var(--ink-2); pointer-events: none; }
/* the expanded map zooms and pans: the scene and the labels share one transform; the text overlays stay put between them */
#ar #arMapScene, #ar #arMapLabels { position: absolute; left: 0; top: 0; width: 100%; height: 100%; transform-origin: 0 0; }
#ar #arMapLabels { pointer-events: none; } #ar #arMapLabels .ar-lb { pointer-events: auto; }
#ar #arMap { overflow: hidden; overflow: clip; }
#ar.big #arMap { cursor: grab; touch-action: none; user-select: none; -webkit-user-select: none; } #ar.big #arMap.grabbing { cursor: grabbing; }
#ar .ar-zoom { display: none; position: absolute; right: 16px; bottom: 12px; height: 34px; border: 1px solid var(--ctl); border-radius: 17px; overflow: hidden; background: var(--surface); }
#ar.big .ar-zoom { display: flex; }
#ar .ar-zoom button { background: none; border: 0; margin: 0; padding: 0 12px; min-width: 34px; color: #e3eaec; font-size: 15px; font-weight: 600; cursor: pointer; }
#ar .ar-zoom #arZoomFit { font-size: 12px; min-width: 58px; color: #c3c2b7; font-variant-numeric: tabular-nums; border-left: 1px solid var(--scroll); border-right: 1px solid var(--scroll); }
#ar .ar-zoom button:hover { background: var(--ctl-on); } #ar .ar-zoom button:disabled { color: var(--ctl); cursor: default; background: none; }
#ar .ar-legend { display: flex; flex-direction: column; gap: 5px; }
#ar .ar-legend span.sw { display: inline-block; width: 8px; height: 8px; border-radius: 4px; margin-right: 6px; vertical-align: 0; }
#ar .ar-notice { display: flex; align-items: center; gap: 7px; max-width: 420px; font-size: 11.5px; color: var(--ink); }
#ar .ar-notice .sw { width: 8px; height: 8px; border-radius: 4px; flex: none; background: var(--muted); }
#ar .ar-lb { position: absolute; height: 44px; margin: 0; padding: 0; border: 0; background: transparent; color: var(--ink); display: flex; align-items: center; transition: opacity .3s ease; }
#ar .ar-lb > span { display: flex; flex-direction: column; justify-content: center; gap: 1px; height: 34px; padding: 0 9px; border-radius: 8px; background: rgba(14,20,23,.93); border: 1px solid rgba(255,255,255,.2); text-align: left; white-space: nowrap; box-shadow: 0 2px 6px rgba(0,0,0,.28); max-width: 100%; overflow: hidden; }
#ar .ar-lb:hover > span { background: #101619; }
#ar .ar-lb.on > span { border-color: var(--accent); }
#ar .ar-lb.dim { opacity: .5; }
#ar .ar-lb .n { font-size: 11px; line-height: 14px; font-weight: 700; overflow: hidden; text-overflow: ellipsis; }
#ar .ar-lb .v { font-size: 10.5px; line-height: 13px; font-variant-numeric: tabular-nums; }
#ar .ar-lb .x { font-size: 10px; line-height: 12px; color: var(--muted); overflow: hidden; text-overflow: ellipsis; font-variant-numeric: tabular-nums; }
#ar .ar-lb.x3 > span { height: 46px; }
#ar .c-dn { color: var(--dnt); } #ar .c-up { color: var(--upt); } #ar .c-mut { color: var(--ink-2); } #ar .c-bad { color: var(--bad); } #ar .c-warn { color: var(--warn); }
#ar .ar-cards { display: flex; gap: 12px; margin-top: 12px; height: 224px; }
/* an open list below the map (a switch's devices, a "+N more"): the cards grow to show its rows, up to 10, then it scrolls */
#ar .ar-cards.tall, #ar.big.narrow .ar-cards.tall { height: auto; min-height: 224px; }
#ar .ar-cards.tall .ar-more-list { flex: none; max-height: 400px; }
#ar .ar-card { background: var(--surface); border: 1px solid var(--line); border-radius: 12px; min-width: 0; }
#ar .ar-readout { width: 440px; flex: none; padding: 14px 16px; display: flex; flex-direction: column; gap: 10px; }
#ar .ar-ro-head { display: flex; align-items: center; justify-content: space-between; gap: 8px; height: 16px; }
#ar .ar-badge { font-size: 10.5px; line-height: 14px; padding: 0 7px; border-radius: 8px; border: 1px solid var(--axis); color: var(--ink-2); white-space: nowrap; }
#ar .ar-ro-id { display: flex; align-items: center; gap: 10px; height: 36px; }
#ar .ar-ico { width: 36px; height: 36px; border-radius: 9px; background: var(--tile); border: 1px solid var(--line); display: flex; align-items: center; justify-content: center; flex: none; }
#ar .ar-ro-name { font-size: 16px; line-height: 19px; font-weight: 700; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
#ar .ar-ro-link { font-size: 12px; line-height: 15px; color: var(--ink-2); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
/* The name and, for a device you can rename, a pencil after it: one thing to click, only as wide as the two, in a row as tall
   as the field row it turns into and in the same place, so nothing moves when you start editing. */
#ar .ar-ro-nrow { display: flex; align-items: center; gap: 2px; width: fit-content; max-width: 100%; height: 26px; margin: -4px 0 -1px; min-width: 0; }
#ar .ar-ro-nrow .ar-ro-name { flex: 0 1 auto; min-width: 0; }
#ar .ar-ro-nrow.ed { cursor: pointer; }
#ar .ar-ro-ed { display: flex; align-items: stretch; gap: 6px; height: 26px; margin: -4px 0 -1px -6px; }   /* its text where the name's was */
#ar .ar-ro-in { flex: 1; min-width: 0; height: 26px; margin: 0; padding: 0 7px 0 5px; border: 1px solid var(--ctl); border-radius: 6px; background: var(--field); color: var(--ink); font-family: inherit; font-size: 16px; font-weight: 700; line-height: 24px; box-sizing: border-box; }
#ar .ar-ro-in:focus { outline: none; border-color: #59c3ff; box-shadow: 0 0 0 2px rgba(89,195,255,.25); }
#ar .ar-ro-ed button { flex: none; width: 26px; height: 26px; margin: 0; padding: 0; border-radius: 6px; border: 1px solid var(--ctl); background: var(--field); display: flex; align-items: center; justify-content: center; cursor: pointer; box-sizing: border-box; }
#ar .ar-ro-ed button:hover { background: var(--ctl-on); }
/* the edit button is just the pencil: dim, full while the name or the pencil is hovered; a ring only for the keyboard */
#ar button.ar-ro-edit { flex: none; width: 26px; height: 26px; margin: 0; padding: 0; border: 0; border-radius: 6px; background: none; display: flex; align-items: center; justify-content: center; cursor: pointer; opacity: .6; transition: opacity .15s ease; }
#ar .ar-ro-nrow.ed:hover button.ar-ro-edit, #ar button.ar-ro-edit:focus-visible { opacity: 1; }
#ar button.ar-ro-edit:focus-visible { outline: 2px solid var(--accent); outline-offset: -2px; }
#ar .ar-metrics { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 20px; }
#ar .ar-metric { display: flex; flex-direction: column; gap: 4px; min-width: 0; }
#ar .ar-metric .top { display: flex; align-items: baseline; gap: 5px; height: 28px; }
#ar .ar-metric .lbl { font-size: 11px; color: var(--muted); width: 68px; flex: none; }
#ar .ar-metric .num { font-size: 24px; line-height: 28px; font-weight: 700; font-variant-numeric: tabular-nums; }
#ar .ar-metric .unit { font-size: 12px; color: var(--muted); }
#ar .ar-track { height: 4px; border-radius: 2px; background: var(--track); overflow: hidden; }
#ar .ar-track > div { height: 4px; border-radius: 2px; width: 0; transition: width .4s ease; }
#ar .ar-metric .share { font-size: 10.5px; line-height: 13px; color: var(--muted); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
#ar .ar-stats { display: flex; gap: 16px; height: 29px; }
#ar .ar-stat { display: flex; flex-direction: column; gap: 1px; min-width: 0; }
#ar .ar-stat .k { font-size: 10.5px; line-height: 13px; color: var(--muted); white-space: nowrap; }
#ar .ar-stat .v { font-size: 12px; line-height: 15px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
#ar #arRoTraffic { display: flex; flex-direction: column; gap: 10px; }
#ar .ar-ro-tools { display: flex; align-items: center; gap: 6px; }
#ar .ar-det { position: relative; height: 20px; margin: -2px 0; padding: 0 8px; border-radius: 10px; border: 1px solid var(--axis); background: transparent; color: var(--ink-2); font-size: 10.5px; }
#ar .ar-det::before { content: ""; position: absolute; inset: -12px -6px; }
#ar .ar-det:hover { color: #fff; }
#ar .ar-det.on { border-color: var(--accent); color: #fff; }
#ar .ar-details { display: grid; grid-template-columns: minmax(0, .9fr) minmax(0, 1.35fr) minmax(0, 1fr) minmax(0, .95fr); gap: 8px 12px; align-content: start; flex: 1 1 0; min-height: 0; }
#ar .ar-details .ar-stat .v { font-size: 11.5px; -webkit-user-select: text; user-select: text; }
#ar .ar-note { font-size: 11px; line-height: 15px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; color: var(--ink-2); }
#ar .ar-side { flex: 1 1 0; padding: 12px 8px 6px; display: flex; flex-direction: column; gap: 6px; }
#ar .ar-top button { height: 44px; width: 100%; margin: 0; padding: 0 8px; display: flex; align-items: center; gap: 9px; border-radius: 8px; border: 1px solid transparent; background: transparent; color: var(--ink); text-align: left; min-width: 0; }
#ar .ar-top button:hover { background: rgba(255,255,255,.04); }
#ar .ar-top button.on { border-color: var(--accent); background: var(--ctl-on); }
#ar .ar-top .nm { font-size: 12px; line-height: 14px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; display: block; }
#ar .ar-top .bar { display: block; height: 3px; border-radius: 2px; background: var(--track); margin-top: 5px; }
#ar .ar-top .bar > span { display: block; height: 3px; border-radius: 2px; background: var(--dn); width: 0; transition: width .4s ease; }
#ar .ar-top .rt { display: flex; flex-direction: column; align-items: flex-end; gap: 1px; font-size: 11px; line-height: 14px; font-variant-numeric: tabular-nums; white-space: nowrap; flex: none; }
#ar .ar-more-head { display: flex; align-items: center; justify-content: space-between; gap: 8px; height: 16px; padding: 0 0 0 8px; }
#ar .ar-x { width: 44px; height: 44px; margin: -14px -8px -14px 0; border: 0; background: transparent; color: var(--ink-2); font-size: 18px; line-height: 1; border-radius: 8px; }
#ar .ar-x:hover { color: #fff; }
#ar .ar-more-list button { height: 40px; }
#ar .ar-more-note { padding: 6px 8px 2px; color: var(--muted); font-size: 11.5px; line-height: 15px; }
#ar .ar-more-list { flex: 1 1 0; min-height: 0; overflow-y: auto; overscroll-behavior: contain; scrollbar-width: thin; scrollbar-color: var(--scroll) transparent; }
#ar .ar-more-list::-webkit-scrollbar { width: 6px; } #ar .ar-more-list::-webkit-scrollbar-thumb { background: var(--scroll); border-radius: 3px; }
#ar .ar-empty { padding: 8px; color: var(--muted); font-size: 11.5px; }
#ar .ar-hist { flex: 1 1 0; padding: 14px 16px; display: flex; flex-direction: column; gap: 10px; }
#ar .ar-hist .vals { display: flex; gap: 16px; height: 22px; }
#ar .ar-hist .vals span.n { font-size: 18px; line-height: 22px; font-weight: 700; font-variant-numeric: tabular-nums; }
#ar .ar-hist .vals span.u, #ar .ar-hist .vals span.l { font-size: 11px; color: var(--muted); }
#ar .ar-flowbar { position: absolute; left: 12px; top: 10px; right: 16px; height: 44px; display: flex; align-items: center; gap: 14px; }
#ar .ar-seg { display: flex; height: 34px; border-radius: 17px; border: 1px solid var(--ctl); overflow: hidden; flex: none; background: var(--surface); }
#ar .ar-seg button { height: 32px; margin: 0; padding: 0 14px; border: 0; background: transparent; color: var(--ink-2); font-size: 12px; font-weight: 600; white-space: nowrap; }
#ar .ar-seg button.on-dn { background: #1f4a63; color: var(--dnt); }
#ar .ar-seg button.on-up { background: #5a3520; color: var(--upt); }
#ar .ar-scale { display: flex; align-items: center; gap: 7px; flex: none; font-size: 11px; color: var(--ink-2); font-variant-numeric: tabular-nums; white-space: nowrap; }
#ar .ar-scale .sw { width: 4px; height: 24px; border-radius: 2px; background: var(--dn); }
#ar .ar-row { position: absolute; margin: 0; padding: 0 6px; display: flex; align-items: center; gap: 6px; border-radius: 8px; border: 1px solid transparent; background: rgba(255,255,255,.035); color: var(--ink); text-align: left; overflow: hidden; }
#ar .ar-row.on { border-color: var(--accent); background: var(--ctl-on); }
#ar .ar-row.off { opacity: .6; }
#ar .ar-row .tx { flex: 1 1 0; min-width: 0; display: flex; flex-direction: column; gap: 1px; }
#ar .ar-row .nm { font-size: 12px; line-height: 15px; font-weight: 600; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
#ar .ar-row .sb { font-size: 10.5px; line-height: 13px; color: var(--muted); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
#ar .ar-row .vl { display: flex; flex-direction: column; align-items: flex-end; gap: 1px; flex: none; }
#ar .ar-row .vl .n { font-size: 13px; line-height: 15px; font-weight: 700; font-variant-numeric: tabular-nums; }
#ar .ar-row .vl .u { font-size: 10px; line-height: 13px; color: var(--muted); }
#ar .ar-row .cx { flex: none; font-size: 11px; color: var(--ink-2); text-align: right; white-space: nowrap; font-variant-numeric: tabular-nums; }
#ar .ar-row .c1 { width: 56px; } #ar .ar-row .c2 { width: 70px; }
#ar .ar-fscroll { position: absolute; left: 0; top: 0; right: 0; bottom: 0; }
#ar .ar-foot { margin-top: 8px; color: var(--muted); font-size: 11px; display: flex; justify-content: space-between; gap: 10px; }
#ar .ar-foot a { color: var(--muted); }
#ar .ar-foot-r { display: flex; gap: 14px; }
#ar .ar-link { border: 0; background: none; padding: 0; color: var(--muted); font: inherit; text-decoration: underline; cursor: pointer; }
#ar .ar-link:hover, #ar .ar-foot a:hover { color: var(--ink-2); }
#ar .ar-side.ar-report { flex: 1 1 0; width: auto; }
#ar .ar-report textarea { flex: 1 1 0; min-height: 0; margin: 0 4px; resize: none; border: 1px solid var(--line); border-radius: 8px; background: var(--field); color: var(--ink-2);
	font: 10px/14px ui-monospace, SFMono-Regular, Menlo, Consolas, monospace; padding: 6px 8px; white-space: pre; overflow: auto; }
#ar .hide { display: none !important; }
/* The expanded view: the same page, over the router's own, filling the window. Cards move to a column on
   the right (below the stage under 1180 px). */
#ar.big { position: fixed; left: 0; top: 0; right: 0; bottom: 0; z-index: 9000; width: auto; margin: 0; padding: 8px 16px 10px; background: var(--big); overflow: auto;
	display: grid; grid-template-areas: "bar bar" "stage cards" "foot foot"; grid-template-rows: auto 1fr auto; grid-template-columns: minmax(0, 1fr) 372px; column-gap: 12px; }
#ar.big .ar-bar { grid-area: bar; } #ar.big .ar-stage { grid-area: stage; align-self: start; } #ar.big .ar-foot { grid-area: foot; }
#ar.big .ar-cards { grid-area: cards; flex-direction: column; height: auto; margin-top: 0; min-height: 0; overflow: hidden; }
#ar.big .ar-readout { width: auto; flex: none; }
#ar.big .ar-details { grid-template-columns: minmax(0, 1fr) minmax(0, 1.3fr); flex: none; }
#ar.big .ar-side, #ar.big .ar-hist { flex: 1 1 0; min-height: 0; }
#ar.big #arTop .ar-top { flex: 1 1 0; min-height: 0; overflow-y: auto; scrollbar-width: thin; scrollbar-color: var(--scroll) transparent; }
#ar.big:not(.narrow) #arHist svg { width: 100%; height: auto; }
#ar.big .ar-fscroll { overflow-y: auto; overscroll-behavior: contain; scrollbar-width: thin; scrollbar-color: var(--scroll) transparent; }
#ar.big .ar-scale { margin-left: auto; }
#ar.big .ar-flowbar { left: 0; right: 10px; top: 0; height: 54px; padding: 10px 6px 0 12px; background: var(--surface); z-index: 1; }
#ar.big.narrow { grid-template-areas: "bar" "stage" "cards" "foot"; grid-template-rows: auto auto auto auto; grid-template-columns: minmax(0, 1fr); }
#ar.big.narrow .ar-cards { flex-direction: row; height: 224px; margin-top: 12px; }
#ar.big.narrow .ar-readout { width: 440px; }
#ar.big.narrow .ar-details { grid-template-columns: minmax(0, .9fr) minmax(0, 1.35fr) minmax(0, 1fr) minmax(0, .95fr); }
/* Animation: CSS only, so the browser does the work and the router just answers a poll every 2 s. */
#ar .df-a { animation-timing-function: linear; animation-iteration-count: infinite; }
#ar .df-led { animation-name: arled; }
#ar .df-rgb { animation-name: arrgb; }
#ar .df-flame { animation-name: arflame; }
#ar .df-ripple { transform-box: fill-box; transform-origin: center; animation-name: arripple; animation-duration: 2.6s; animation-timing-function: ease-out; }
#ar.paused .df-a, #ar.paused .ar-live .dot { animation-play-state: paused !important; }
#ar.moving .df-a { animation-play-state: paused !important; }   /* while the map is dragged or zoomed: it only has to move */
/* The pulsing rings, the LEDs and a boiler's flame animate a scale or an opacity, which the browser draws as layers of their
   own, even paused; zooming has to redraw and move each in step with the map, and one a frame late flickers. While the map
   moves they don't animate at all, so it is drawn as one picture. */
#ar.moving .df-ripple, #ar.moving .df-led, #ar.moving .df-flame { animation: none !important; }
#ar .lk, #ar .ob, #ar .rb { transition: opacity .3s ease; }
/* Zoomed in, tracing a device dims the rest at once: a fade makes the browser draw every fading part as a layer of its own
   for its .3 s, dozens of them and large at 400%, and that flickers. */
#ar.zoomed .lk, #ar.zoomed .ob, #ar.zoomed .rb, #ar.zoomed .ar-lb { transition: none; }
#ar .ob { cursor: pointer; }
#ar .lk.dim { opacity: .14; } #ar .ob.dim { opacity: .38; } #ar .ob.off { opacity: .3; }
#ar .rb.dim { opacity: .2; } #ar .rb.mid { opacity: .55; }
#ar .alt-off { stroke: #ff9c8a; } #ar .alt-nd { stroke: #c3c2b7; } #ar .alt-warn { stroke: var(--warn); }
#ar .rf { fill-opacity: .34; stroke-opacity: .55; stroke-width: 1px; }
#ar .m-dn .rf, #ar .m-dn .bf { fill: #59c3ff; stroke: #59c3ff; }
#ar .m-up .rf, #ar .m-up .bf { fill: #ff8a3d; stroke: #ff8a3d; }
#ar .bf, #ar .bm { stroke: none !important; }
#ar .bm { fill: #a99cf5; }
#ar .m-dn .rf.bhc, #ar .m-up .rf.bhc { fill: #a99cf5; stroke: #a99cf5; }
#ar .rf.loc { fill-opacity: .2; }
#ar .rf.nd { fill-opacity: .16; stroke-dasharray: 3 4; }
#ar .rf.hl { fill-opacity: .8; stroke-opacity: 1; }
#ar .m-dn .sk { stroke: #d5f0ff; } #ar .m-up .sk { stroke: #ffdcc2; }
#ar .sk { stroke-opacity: .9; fill: none; stroke-width: 2.2px; stroke-linecap: round; }
@keyframes arblink { 0%, 100% { opacity: 1; } 50% { opacity: .25; } }
@keyframes arled { 0%, 40%, 60%, 100% { opacity: 1; } 50% { opacity: .15; } }
@keyframes arrgb { 0%, 100% { fill: #ff5e7a; } 17% { fill: #ffb03d; } 33% { fill: #ffe45c; } 50% { fill: #3ddc97; } 67% { fill: #59c3ff; } 83% { fill: #a99cf5; } }
@keyframes arflame { 0%, 100% { opacity: 1; } 22% { opacity: .62; } 47% { opacity: .92; } 71% { opacity: .55; } }
@keyframes arripple { from { transform: scale(1); opacity: .75; } to { transform: scale(2.3); opacity: 0; } }
/* A device that asks for less motion gets still packets (the legend says so, with a button to animate them anyway: .anim) */
@media (prefers-reduced-motion: reduce) { #ar:not(.anim) .df-a, #ar:not(.anim) .ar-live .dot { animation: none !important; } #ar:not(.anim) .lk, #ar:not(.anim) .ob, #ar:not(.anim) .rb, #ar:not(.anim) .ar-lb { transition: none; } }
#ar #arMotion { pointer-events: auto; color: var(--ink-2); }
/* The router's own theme: ROG and TUF models' pages are black, with red or amber. Arteria follows: the controls, the room on the
   map and the highlights (the traffic's colours stay: they mean download, upload and backhaul everywhere). */
#ar.th-rog, #ar.th-tuf { --surface: #17181a; --line: #2d2f32; --axis: #3d4043; --muted: #a2a6a9; --ctl: #4c5054; --ctl-on: #2b2d30; --field: #101112;
	--track: #0e0f10; --tile: #101112; --scroll: #3d4043; --bar-line: #5c6064; --big: #0b0b0c;
	--floor1: #36393c; --floor2: #242629; --wall1: #232528; --wall2: #17181a; }
#ar.th-rog { --accent: #ff3349; }
#ar.th-tuf { --accent: #ffbb28; }
</style>
<style id="arPackets"></style>
<script type="text/javascript">
/* Everything below is private, so nothing clashes with the firmware's globals (jQuery's $, store, ...).
   Only initial() (called by <body onload>) and the Arteria object (used by the page's buttons) are global. */
(function () {
'use strict';
/* The router logs you out after its Auto Logout time (Administration > System, 30 minutes by default), counted by its
   state.js. A page you leave open to watch, like its own System Log and real-time Traffic Monitor, turns that off for as
   long as it's open, the same way: 0 means no automatic logout. */
if ('AUTOLOGOUT_MAX_MINUTE' in window) window.AUTOLOGOUT_MAX_MINUTE = 0;
var VERSION = '2.4.0';
var BASE = '/ext/arteria/';
var DN = '#59c3ff', UP = '#ff8a3d', DNT = '#9bdcff', UPT = '#ffb27a', MESH = '#a99cf5', ACC = '#ffcc00', WARN = '#ffcc00', BAD = '#ff9c8a', MUTED = '#93a9b1', INK2 = '#c3c2b7';   /* ACC follows the router's theme (theme()) */
/* Packets: one CSS class per bucket (b0 = busiest). As throughput rises on a log scale, packets grow
   (wider and longer) and sit closer together. They all move at the same slow, steady speed, so nothing
   speeds up or flickers when traffic changes: watching the map for minutes should be calm. */
var PERIODS = [28, 32, 36, 41, 47, 54, 62, 71, 80];   /* spacing, px */
var PK_W = [8.0, 7.2, 6.4, 5.6, 4.9, 4.2, 3.6, 3.0, 2.6];   /* width, px */
var PK_D = [5.0, 4.5, 4.0, 3.5, 3.0, 2.5, 2.0, 1.5, 1.0];   /* length beyond the round caps, px */
var SPEED = 40, SK_SPEED = 42;   /* px per second: map packets, flow streaks */

var A = {
	tab: 'map', mode: 'dn', unit: 'Mb', sel: null, paused: false,
	interval: 2, seq: null, up: null, fresh: 0, started: Date.now(), useForm: false, gotAny: false, halt: null,
	prev: {}, sm: {}, bk: {}, names: null, namesAt: 0,
	net: null, mapSig: '', flowSig: '', slot: {}, slotAt: 0, flowPick: null, flowMem: {}, flowK: {}, pz: { s: 1, x: 0, y: 0 }, pzEat: 0, ren: null, renMsg: null,
	hist: [], timers: {}, mapRefs: null, flowRefs: null, big: false, narrow: false, slotBy: {}
};

/* ---------------------------------------------------------------- small helpers */
function $(id) { return document.getElementById(id); }
function esc(s) {
	return String(s === null || s === undefined ? '' : s).replace(/[&<>"']/g, function (c) {
		return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
	});
}
function n1(v) { return (Math.round(v * 10) / 10).toString(); }
function hash(s) { var h = 7; for (var i = 0; i < s.length; i++) h = (h * 31 + s.charCodeAt(i)) % 100003; return h; }
/* Rates are kept in Mb/s (megabits); A.unit 'MB' shows them in megabytes (÷ 8): kB/s, MB/s, GB/s.
   Link rates (Wi-Fi and Ethernet) stay in Mb/s, as the hardware states them. */
function fmt(x) {
	if (x === null || x === undefined || isNaN(x)) return { n: '—', u: '' };
	var B = A.unit === 'MB', v = B ? x / 8 : x, k = B ? 'kB/s' : 'kb/s', m = B ? 'MB/s' : 'Mb/s';
	if (v < 0.0005) return { n: '0', u: k };
	if (v < 0.9995) return { n: String(Math.round(v * 1000)), u: k };
	if (v < 99.95) return { n: v.toFixed(1), u: m };
	if (v < 999.5) return { n: v.toFixed(0), u: m };
	return { n: (v / 1000).toFixed(2), u: B ? 'GB/s' : 'Gb/s' };
}
function full(x) { var f = fmt(x); return f.u ? f.n + ' ' + f.u : f.n; }
/* The short form for labels and lists: small letters for bits (47k, 2.1m, 1.25g), capitals for bytes (47K, 2.1M, 1.25G) */
function short(x) { var f = fmt(x), u = f.u.charAt(0).toLowerCase(); return f.n === '0' ? '0' : f.n + (/[kmg]/.test(u) ? (A.unit === 'MB' ? u.toUpperCase() : u) : ''); }
function store(k, v) {
	try { if (v === undefined) return localStorage.getItem('arteria.' + k); localStorage.setItem('arteria.' + k, v); }
	catch (e) { return null; }
}
function mix(hex, t, to) {
	to = to || '#ffffff';
	var a = [1, 3, 5].map(function (i) { return parseInt(hex.substr(i, 2), 16); });
	var b = [1, 3, 5].map(function (i) { return parseInt(to.substr(i, 2), 16); });
	return '#' + a.map(function (v, i) { var c = Math.round(v + (b[i] - v) * t); return (c < 16 ? '0' : '') + c.toString(16); }).join('');
}
/* Density bucket for a smoothed rate, with hysteresis so a rate sitting on a boundary doesn't
   re-start the packets every poll. */
function bucketOf(key, x) {
	if (!(x > 0.0005)) { A.bk[key] = 'bx'; return 'bx'; }
	var p = 80 - 17 * Math.log10(10 * x + 1), want = PERIODS.length - 1;
	for (var i = 0; i < PERIODS.length; i++) if (p <= PERIODS[i]) { want = i; break; }
	var cur = A.bk[key];
	if (cur && cur !== 'bx') {
		var c = +cur.substr(1), lo = c > 0 ? PERIODS[c - 1] - 1.5 : -1e9, hi = PERIODS[c] + 1.5;
		if (p > lo && p <= hi) return cur;
	}
	A.bk[key] = 'b' + want;
	return A.bk[key];
}
function packetCss() {
	var out = [], keys = {};
	PERIODS.forEach(function (P, i) {
		keys[P] = 1; keys[2 * P] = 1;
		out.push('#ar .pk.b' + i + '{stroke-dasharray:' + PK_D[i] + ' ' + (P - PK_D[i]) + ';animation-name:arp' + P + ';animation-duration:' + (P / SPEED).toFixed(3) + 's;stroke-width:' + PK_W[i] + 'px}');
		out.push('#ar .pk.h.b' + i + '{stroke-width:' + (PK_W[i] * 1.9).toFixed(1) + 'px}');
		out.push('#ar .pk.t.b' + i + '{stroke-width:' + (PK_W[i] * 0.8).toFixed(1) + 'px}#ar .pk.t.h.b' + i + '{stroke-width:' + (PK_W[i] * 1.5).toFixed(1) + 'px}');
		out.push('#ar .sk.b' + i + '{stroke-dasharray:11 ' + (2 * P - 11) + ';animation-name:arp' + (2 * P) + ';animation-duration:' + (2 * P / SK_SPEED).toFixed(3) + 's}');
	});
	out.push('#ar .pk.bx,#ar .sk.bx{display:none}');
	Object.keys(keys).forEach(function (k) { out.push('@keyframes arp' + k + '{from{stroke-dashoffset:0}to{stroke-dashoffset:-' + k + '}}'); });
	return out.join('\n');
}

/* ---------------------------------------------------------------- icons (24x24 strokes) */
function rr(x, y, w, h, r) {
	return 'M' + (x + r) + ' ' + y + 'h' + (w - 2 * r) + 'a' + r + ' ' + r + ' 0 0 1 ' + r + ' ' + r + 'v' + (h - 2 * r) + 'a' + r + ' ' + r + ' 0 0 1 ' + (-r) + ' ' + r +
		'h' + (-(w - 2 * r)) + 'a' + r + ' ' + r + ' 0 0 1 ' + (-r) + ' ' + (-r) + 'v' + (-(h - 2 * r)) + 'a' + r + ' ' + r + ' 0 0 1 ' + r + ' ' + (-r) + 'z';
}
function ci(cx, cy, r) { return 'M' + (cx - r) + ' ' + cy + 'a' + r + ' ' + r + ' 0 1 0 ' + (2 * r) + ' 0a' + r + ' ' + r + ' 0 1 0 ' + (-2 * r) + ' 0z'; }
var ICON = {
	tick: 'M5 12.5l4.5 4.5L19 7.5', cross: 'M6.5 6.5l11 11M17.5 6.5l-11 11', pencil: 'M4.5 19.5h4L19 9l-4-4L4.5 15.5zM13 7l4 4',
	globe: ci(12, 12, 9) + 'M3 12h18M12 3c3.2 3.4 3.2 14.6 0 18M12 3c-3.2 3.4-3.2 14.6 0 18',
	router: rr(3, 13, 18, 6, 2) + 'M7 13V7M12 13V5M17 13V7M7 16h.01M10 16h.01',
	mesh: rr(7, 3, 10, 18, 3) + 'M10 8a3 3 0 0 1 4 0M12 15h.01',
	nas: rr(5, 3, 14, 18, 2) + 'M9.5 7v9M14.5 7v9M9.5 18.5h.01M14.5 18.5h.01',
	laptop: rr(5, 5, 14, 10, 1) + 'M2.5 19h19',
	phone: rr(7.5, 3, 9, 18, 2) + 'M11 18h2',
	tv: rr(3, 5, 18, 12, 1.5) + 'M9 21h6M12 17v4',
	tablet: rr(5, 3, 14, 18, 2) + 'M11 18h2',
	console: rr(3, 8, 18, 9, 4.5) + 'M8 11v3M6.5 12.5h3M15.5 12h.01M17.5 13.5h.01',
	generic: rr(4, 7, 16, 10, 2) + 'M8 12h.01M12 12h4',
	switch: rr(2.5, 8, 19, 8, 1.5) + 'M6 12h.01M9 12h.01M12 12h.01M15 12h.01M18 12h.01',
	desktop: rr(2.5, 6, 12, 9, 1.5) + 'M6 19h5M8.5 15v4' + rr(17, 4, 4.5, 16, 1.2) + 'M19.25 7.5h.01',
	mac: rr(3, 3, 18, 11, 1.5) + rr(7, 17, 10, 4, 1.5) + 'M9.5 19h.01',
	light: 'M9.5 18h5M10.5 21h3M12 3a6 6 0 0 0-3.7 10.7c.7.6 1.2 1.3 1.2 2.3h5c0-1 .5-1.7 1.2-2.3A6 6 0 0 0 12 3z',
	strip: 'M2.5 10.8c3 0 3.6-3.2 6.4-3.2S12.3 10.8 15.1 10.8s3.6-3.2 6.4-3.2M2.5 16.3c3 0 3.6-3.2 6.4-3.2S12.3 16.3 15.1 16.3s3.6-3.2 6.4-3.2M2.5 10.8v5.5M21.5 7.6v5.5M5.8 11.95h.01M12 11.95h.01M18.3 11.95h.01',
	air: rr(3, 5, 18, 8, 2) + 'M6.5 10h11M8 16v2M12 16v3.5M16 16v2',
	speaker: rr(6.5, 3, 11, 18, 2.5) + ci(12, 14, 3) + 'M12 7.5h.01',
	printer: 'M7 8V4h10v4' + rr(3.5, 8, 17, 8, 2) + 'M7 13.5h10V20H7z',
	watch: rr(7, 7, 10, 10, 2.5) + 'M9.2 7l.6-3.5h4.4l.6 3.5M9.2 17l.6 3.5h4.4l.6-3.5M12 10v2.2l1.4.9',
	camera: rr(3, 7, 12.5, 10, 2) + 'M15.5 10.5l5.5-2.5v8l-5.5-2.5',
	repeater: rr(7, 3, 10, 13, 2.5) + 'M10 16v4.5M14 16v4.5M10 7.5a3 3 0 0 1 4 0M12 11h.01',
	cube: rr(5, 8, 14, 11, 2.5) + 'M9.5 12.5a3.5 3.5 0 0 1 5 0M12 15.5h.01',
	puck: 'M3 13c0-2.2 4-4 9-4s9 1.8 9 4-4 4-9 4-9-1.8-9-4zM3 13v2.5c0 2.2 4 4 9 4s9-1.8 9-4V13M10 5.5a3 3 0 0 1 4 0',
	streamer: rr(4, 9, 16, 7, 2) + 'M7.5 12.5h.01M4 20h16',
	soundbar: rr(2.5, 9, 19, 6, 2) + 'M6 12h.01M9.5 12h8',
	doorbell: rr(8, 3, 8, 18, 2.5) + ci(12, 8, 1.6) + ci(12, 15.5, 1.2),
	lock: rr(5, 10.5, 14, 10, 2) + 'M8.5 10.5V7.5a3.5 3.5 0 0 1 7 0v3M12 14.5v2',
	sensor: ci(12, 12, 3) + 'M5.6 7.5a8 8 0 0 0 0 9M18.4 7.5a8 8 0 0 1 0 9',
	thermostat: ci(12, 12, 8.5) + 'M12 12l3-3.5M8 16.5h8',
	boiler: rr(6, 2.5, 12, 15, 2) + 'M12 6.3c.5 1.6 3 3 3 5.6a3 3 0 0 1-6 0c0-1.3.6-2.3 1.4-3 .1 1 .6 1.7 1.3 1.8-.2-1.7.1-3.2.3-4.4zM9.5 17.5v4M12 17.5v4M14.5 17.5v4',
	plug: 'M9 2.5V7M15 2.5V7M6.5 7h11v4a5.5 5.5 0 0 1-11 0zM12 16.5V21',
	hub: rr(4, 13, 16, 6, 2) + 'M8 16h.01M12 16h.01M16 16h.01M8.5 9.5a5 5 0 0 1 7 0M10.6 11.4a2 2 0 0 1 2.8 0',
	vacuum: ci(12, 12, 8.5) + ci(12, 9, 2) + 'M9.5 16.5h5',
	appliance: rr(5, 3, 14, 18, 2) + ci(12, 13.5, 3.5) + 'M8 6.5h.01M11 6.5h5',
	washer: rr(5, 3, 14, 18, 2) + ci(12, 13.5, 3.5) + 'M8 6.5h.01M11 6.5h5M10 14.5c.7-.6 1.3-.6 2 0s1.3.6 2 0',
	dryer: rr(5, 3, 14, 18, 2) + ci(12, 13.5, 3.5) + 'M8 6.5h.01M11 6.5h5M10.5 12.5h3M10.5 14.5h3',
	dishwasher: rr(5, 3, 14, 18, 2) + 'M5 8.5h14M8 6h.01M11 6h5M9 11.5h6',
	iot: rr(5, 5, 14, 14, 3) + 'M12 9.5v2.5M12 14.5h.01',
	pi: rr(2.5, 6, 19, 12, 2) + rr(8.5, 10, 5, 5, 1) + 'M5.5 8.5h7' + rr(16, 9.5, 3.5, 6, .8),
	stick: rr(2.5, 9, 13.5, 6, 2) + 'M16 10.5h3.5v3H16M6 12h.01',
	smartspeaker: 'M6 5.5c0-1.4 2.7-2.5 6-2.5s6 1.1 6 2.5v13c0 1.4-2.7 2.5-6 2.5s-6-1.1-6-2.5zM6 5.5c0 1.4 2.7 2.5 6 2.5s6-1.1 6-2.5',
	purifier: rr(6.5, 3, 11, 18, 3.5) + 'M9.5 6.5h5M9.5 10v5M12 10v5M14.5 10v5' + rr(8.5, 16.5, 7, 2.5, .8),
	wallswitch: rr(4, 4, 16, 16, 2.5) + rr(9, 7, 6, 10, 1.5) + 'M12 9v2',
	contact: rr(3.5, 5, 6, 14, 1.5) + rr(12, 8, 3.5, 8, 1) + 'M6.5 8.5h.01M19.5 3v18',
	charger: rr(4, 3, 10, 13, 2) + 'M9.6 6l-2 3.5h3l-2 3.5M9 16v2a3 3 0 0 0 3 3h4a3 3 0 0 0 3-3v-6' + rr(17.2, 8, 3.6, 4, .8),
	car: 'M4.8 16H3.3A1.3 1.3 0 0 1 2 14.7v-1.5c0-.9.6-1.6 1.5-1.8l1.3-.3C7.2 9.3 9.7 8 12.8 8c2.3 0 3.9 1.2 5.4 3.3l2.3.5c1 .2 1.6 1 1.6 2v.9a1.3 1.3 0 0 1-1.3 1.3h-1M9.2 16h6.2M7 11.4h11' + ci(7, 16, 2.2) + ci(17.6, 16, 2.2),
	solar: 'M3 15l2.5-9h13l2.5 9zM4.3 10.5h15.4M9.5 6l-1.3 9M14.5 6l1.3 9M12 15v5M8.5 20h7',
	mower: 'M3.5 16c0-4.1 3.8-7.5 8.5-7.5s8.5 3.4 8.5 7.5zM12 8.5V6.5M10.5 5.2h3' + ci(7, 18, 2) + ci(17, 18, 2),
	vr: 'M2.5 11.5c0-1.9 1.5-3 3.5-3h12c2 0 3.5 1.1 3.5 3v1.6c0 2.1-1.5 3.4-3.6 3.4-1.5 0-2.3-.6-3-1.5-.6-.8-1.3-1.2-2.9-1.2s-2.3.4-2.9 1.2c-.7.9-1.5 1.5-3 1.5-2.1 0-3.6-1.3-3.6-3.4zM5.2 8.6C6.3 5.8 8.9 4.5 12 4.5s5.7 1.3 6.8 4.1M6 11.3c.5-.4 1.1-.6 1.8-.6',
	projector: rr(2.5, 8.5, 19, 8.5, 2) + ci(15.5, 12.75, 2.5) + 'M6 11.5h4M6 14h2.5M5 17v2M19 17v2M15.5 6V4M19 6.5l1.4-1.4M12 6.5l-1.4-1.4',
	garage: 'M3 21V9.5l9-5.5 9 5.5V21M7 21v-8.5h10V21M7 15.3h10M7 18.1h10',
	printer3d: 'M3 21h18M5 21V3.5h14V21M5 8.5h14' + rr(10, 8.5, 4, 3.2, .6) + 'M12 11.7v1.3' + rr(9.5, 15, 5, 6, 1),
	display: rr(3, 3.5, 18, 11.5, 2) + 'M5.5 15l-1.5 5.5h16L18.5 15M7 7.5h5M7 10.5h3',
	blinds: 'M3 4h18M5 4v10.5h14V4M5 7.5h14M5 11h14M16 14.5V18' + ci(16, 19.4, 1.4),
	sprinkler: 'M9.5 21h5M11 21v-5h2v5M12 16c-1.2-3.8-4.3-6.6-8-7M12 16c1.2-3.8 4.3-6.6 8-7M12 16V7.5M5 13.5h.01M19 13.5h.01M8.5 6.5h.01M15.5 6.5h.01',
	pet: 'M4 16h16l-1.4 3.8a2 2 0 0 1-1.9 1.2H7.3a2 2 0 0 1-1.9-1.2z' + ci(12, 10.2, 2.2) + ci(7.2, 7.6, 1.3) + ci(10.1, 4.2, 1.3) + ci(13.9, 4.2, 1.3) + ci(16.8, 7.6, 1.3),
	fitness: rr(4.5, 6.5, 3.2, 11, 1) + rr(16.3, 6.5, 3.2, 11, 1) + 'M2.5 9.5v5M21.5 9.5v5M7.7 12h8.6',
	more: ci(6, 12, 1.6) + ci(12, 12, 1.6) + ci(18, 12, 1.6),
	expand: 'M4 9V4h5M20 9V4h-5M4 15v5h5M20 15v5h-5',
	collapse: 'M9 4v5H4M15 4v5h5M9 20v-5H4M15 20v-5h5',
	full: rr(3, 5, 18, 14, 2) + 'M7 10V8.5h2M17 10V8.5h-2M7 14v1.5h2M17 14v1.5h-2'
};
function iconSvg(name, size, color) {
	return '<svg width="' + size + '" height="' + size + '" viewBox="0 0 24 24" aria-hidden="true" style="display:block;flex:none">' +
		'<path d="' + (ICON[name] || ICON.generic) + '" style="fill:none;stroke:' + color + ';stroke-width:1.7;stroke-linecap:round;stroke-linejoin:round"/></svg>';
}

/* ---------------------------------------------------------------- talking to the router
   The page asks the router to sample by "starting" a service named arteria (Merlin passes it to the addon's
   service-event hook): every 8 s until samples come, then every 45 s, since the router writes two lines to its
   system log for each request. Closing or pausing the page tells the router to stop at once; for a hidden page
   it stops 2 minutes after the last request, so a closed or hidden page costs the router nothing. */
function page() { return window.location.pathname.substring(1) || 'index.asp'; }
/* The same fields, with the same values, as the standard addon form below (formScriptActions):
   start_apply.htm is the router's settings handler, so it gets nothing else, and never an empty
   productid (the form's value is the router's own, filled in by the router). */
function pokeBody(action) {
	var f = document.formScriptActions, pid = f && f.productid ? f.productid.value : '';
	return (pid ? 'productid=' + encodeURIComponent(pid) + '&' : '') + 'current_page=' + encodeURIComponent(page()) +
		'&next_page=' + encodeURIComponent(page()) + '&action_mode=apply&action_script=' + encodeURIComponent(action) + '&action_wait=';
}
function poke(action) {
	if (A.useForm && action === 'start_arteria') {   // fallback: the same form other addon pages submit
		var f = document.formScriptActions;
		if (f) { f.current_page.value = page(); f.next_page.value = page(); f.action_script.value = action; f.submit(); }
		return;
	}
	try {
		fetch('/start_apply.htm', { method: 'POST', credentials: 'same-origin', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: pokeBody(action) })
			.catch(function () {});
	} catch (e) { /* old browser: the poll will notice */ }
}
function stopBeacon() {
	try { localStorage.removeItem('arteria.open.' + TAB_ID); } catch (e) { /* no storage: nothing to clean up */ }
	if (otherTabLive()) return;   /* another Arteria tab is still watching: let it keep the router sampling */
	try { if (navigator.sendBeacon) navigator.sendBeacon('/start_apply.htm', new Blob([pokeBody('start_arteriastop')], { type: 'application/x-www-form-urlencoded' })); }
	catch (e) { /* the router stops by itself */ }
}
function getJSON(name) {
	return fetch(BASE + name + '?_=' + Date.now(), { cache: 'no-store', credentials: 'same-origin' })
		.then(function (r) { if (!r.ok) throw new Error(r.status); return r.text(); })
		.then(function (t) { return JSON.parse(t); });
}
function running() { return !A.paused && !document.hidden; }
function heartbeat() {
	clearTimeout(A.timers.hb);
	if (!running() || (A.halt && A.halt.gaveup)) return;   /* gave up: no more requests until the Live button says try again */
	poke('start_arteria'); A.hbAt = Date.now();
	store('open.' + TAB_ID, String(Date.now()));   /* "this tab is sampling", for the other Arteria tabs of this browser */
	/* every 45 s while samples come; every 8 s until they do (a lost request costs little then); every 30 s while the
	   router has paused itself, until it resumes */
	A.timers.hb = setTimeout(heartbeat, A.halt ? 30000 : (A.fresh && !stale() ? 45000 : 8000));
}
/* Two Arteria tabs open: when one closes, it mustn't stop the sampling the other one is watching. Each tab notes
   its last heartbeat in this browser's storage; a tab that goes away only says "stop" if no other one is live. */
var TAB_ID = Math.random().toString(36).slice(2, 10);
function otherTabLive() {
	var live = false;
	try {
		for (var i = localStorage.length - 1; i >= 0; i--) {
			var k = localStorage.key(i);
			if (!k || k.indexOf('arteria.open.') !== 0 || k === 'arteria.open.' + TAB_ID) continue;
			var age = Date.now() - (+localStorage.getItem(k) || 0);
			if (age < 60000) live = true;   /* its last heartbeat, at most 45 s ago */
			else if (age > 300000) localStorage.removeItem(k);   /* a tab that closed without saying so */
		}
	} catch (e) { return false; }
	return live;
}
function poll() {
	clearTimeout(A.timers.poll);
	if (!running()) return;
	getJSON('live.htm').then(onSample, function () { onSample(null); }).then(null, logErr).then(function () {
		/* paused or gave up: only a look every 10 s (30 s after giving up) whether samples come again, from another tab, say;
		   until the page is live, every second (the router's second sample comes a second after its first) */
		A.timers.poll = setTimeout(poll, A.halt ? (A.halt.gaveup ? 30000 : 10000) : (A.fresh ? Math.max(1, A.interval) * 1000 : 1000));
		/* samples stopped while the page is watched (the router rebooted, say): ask again now, not at the next 45 s heartbeat */
		if (A.fresh && stale() && !A.halt && running() && Date.now() - (A.hbAt || 0) > 8000) heartbeat();
	});
	if (Date.now() - A.namesAt > 30000 && !(A.halt && A.halt.gaveup)) loadNames();
}
function loadNames() {
	A.namesAt = Date.now();
	getJSON('names.htm').then(function (n) { A.names = parseNames(n); A.namesAt = Date.now(); }, function () {});
}
function resume() {
	A.fresh = 0; A.started = Date.now(); if (A.halt && A.halt.gaveup) A.halt = null;
	heartbeat(); poll();
	setLive();
}
function suspend() {
	clearTimeout(A.timers.hb); clearTimeout(A.timers.poll);
	setLive();
}

/* ---------------------------------------------------------------- names and device kinds */
var JUNK_NAME = /^(dhcpcd|android-dhcp|udhcp|unknown|client|localhost|espressif|esp[_-]|wlan|\*|-)|:|^[0-9a-f]{10,}$/i;
function parseNames(n) {
	var out = { custom: {}, nmp: {}, lease: {}, cl: n && n.cl || {}, arp: {}, n6: {}, fixed: {} };
	out.raw = String(n && n.custom || '');   /* as the router has it: renaming rewrites one entry of it */
	String(n && n.custom || '').split('<').forEach(function (e) {
		var f = e.split('>');
		if (f.length >= 2 && /^[0-9A-Fa-f:]{17}$/.test(f[1])) out.custom[f[1].toUpperCase()] = { name: f[0], type: +f[3] || 0 };
	});
	var nmp = n && n.nmp || {};
	Object.keys(nmp).forEach(function (k) { if (nmp[k]) out.nmp[k.toUpperCase()] = nmp[k]; });
	String(n && n.leases || '').split('|').forEach(function (l) {
		var f = l.split(' ');
		if (f.length >= 4 && /^[0-9A-Fa-f:]{17}$/.test(f[1])) out.lease[f[1].toUpperCase()] = { exp: f[0], ip: f[2], host: f[3] === '*' ? '' : f[3], cid: f[4] || '' };   /* "*": no host name */
	});
	/* addresses the router has seen without a lease (static ones), IPv6 neighbours (globals first), reservations */
	String(n && n.arp || '').split('|').forEach(function (e) { var f = e.split(' '); if (f.length === 2 && /^[0-9A-Fa-f:]{17}$/.test(f[0])) out.arp[f[0].toUpperCase()] = f[1]; });
	String(n && n.n6 || '').split('|').forEach(function (e) {
		var f = e.split(' '), m = (f[0] || '').toUpperCase();
		if (f.length === 2 && /^[0-9A-F:]{17}$/.test(m) && (out.n6[m] = out.n6[m] || []).length < 4) out.n6[m].push(f[1]);
	});
	Object.keys(out.n6).forEach(function (m) { out.n6[m].sort(function (a, b) { return (/^fe80:/i.test(a) ? 1 : 0) - (/^fe80:/i.test(b) ? 1 : 0); }); });
	String(n && n.fixed || '').split('<').forEach(function (e) { var f = e.split('>'); if (/^[0-9A-Fa-f:]{17}$/.test(f[0])) out.fixed[f[0].toUpperCase()] = f[1] || ''; });
	return out;
}
/* A device's label, and where it came from: your nickname, a nickname matched by host name (al, see
   buildAliases), the name the device gave, its maker, or nothing ('tail': buildNet then uses the kind,
   "Light …F5:86", once the device is classified). */
/* The router's client editor fills its name box with what it shows, so saving just an icon can store "dhcpcd-6 8 2 …"
   or the maker's name as a nickname: those aren't yours, and the device's own name is better. */
var JUNK_NICK = /^(dhcpcd|android-dhcp|udhcp|espressif|esp[_-]|unknown|localhost|wlan\d*$)/i;
function nickOf(c, m) {
	var n = String(c && c.name || '').trim(), k = function (s) { return String(s || '').toLowerCase().replace(/[^a-z0-9]/g, ''); }, kn = k(n);
	if (!n || JUNK_NICK.test(n)) return '';
	if (m && kn.length >= 6 && [m.vendor, m.vendorclass].some(function (v) { return v && k(v).indexOf(kn) === 0; })) return '';
	return n;
}
function nameInfo(mac, al) {
	var N = A.names, c = N && N.custom[mac], m = N && N.nmp[mac], l = N && N.lease[mac];
	if (nickOf(c, m)) return { name: nickOf(c, m), src: 'nick' };
	if (al && al.name) return { name: al.name, src: 'alias' };
	if (m && m.name && !JUNK_NAME.test(m.name) && m.name !== m.vendor) return { name: String(m.name).trim(), src: 'device' };
	if (l && l.host && !JUNK_NAME.test(l.host)) return { name: l.host, src: 'device' };
	var v = String(m && (m.vendor || m.vendorclass) || '');
	if (v && !JUNK_NAME.test(v)) return { name: v.replace(/,? (Co\.|Inc\.|Ltd\.|Corp\.|Corporation|Limited|Technology|Technologies|Electronics|Manufacturing|Communication).*$/i, '').trim(), src: 'maker' };
	return { name: 'Device …' + mac.slice(-5), src: 'tail' };
}
/* ---- device kinds ----------------------------------------------------------------------------
   ASUS icon numbers (the "type" in custom_clientlist and in nmp_cl_json.js) -> Arteria kind.
   Source: client_function.js custom_icon_list_api.db and networkmap/db/nmp_*_type.js (3004.388.13). */
var TYPE_KIND = {
	1: 'desktop', 34: 'desktop', 72: 'desktop', 14: 'mac',
	6: 'laptop', 35: 'laptop', 37: 'laptop', 38: 'laptop',
	9: 'phone', 10: 'phone', 19: 'phone', 28: 'phone', 33: 'phone',
	20: 'tablet', 21: 'tablet', 25: 'tablet', 29: 'tablet', 73: 'tablet',
	23: 'tv', 11: 'streamer', 12: 'streamer', 27: 'streamer', 46: 'streamer', 47: 'soundbar',
	43: 'smartspeaker', 44: 'smartspeaker', 45: 'smartspeaker', 48: 'speaker', 81: 'speaker',   /* Google Home, Amazon Alexa, Apple HomePod: smart speakers */
	7: 'console', 74: 'console', 75: 'console', 76: 'console', 77: 'console',
	4: 'nas', 2: 'switch', 24: 'switch', 78: 'switch',
	18: 'printer', 26: 'printer',
	5: 'camera', 41: 'camera', 85: 'doorbell', 63: 'lock', 67: 'lock',
	49: 'air', 60: 'light', 61: 'vacuum', 66: 'plug', 70: 'plug',
	62: 'sensor', 68: 'sensor', 69: 'sensor', 64: 'watch', 65: 'watch',
	50: 'appliance', 52: 'appliance', 53: 'appliance', 54: 'appliance', 55: 'appliance', 56: 'appliance', 57: 'appliance', 58: 'appliance', 59: 'appliance',
	51: 'iot', 71: 'iot'
};
/* Icon numbers networkmap hands out from one loose keyword ("mac" -> 6, "win"/"pc"/"nb" -> 1, "desktop" -> 34,
   a DHCP vendor class -> 9/22/30/31): a clear name beats these, even when they were saved with a nickname. */
/* Renaming a device on the page saves the router's icon for what the name says, so the router's client list shows the same
   kind; a kind the router has no icon for saves none (0), so a stale guess doesn't outrank the name. An LED strip saves the
   router's light icon and a boiler its appliance icon: the name still makes them a strip and a boiler (see SUB). A smart
   speaker saves the router's icon for its maker's (Google Home, Amazon Alexa, Apple HomePod, see asusType); a plain speaker
   (a Sonos) none: the router has no icon for one. */
var ASUS_TYPE = { desktop: 34, mac: 14, laptop: 35, phone: 10, tablet: 20, tv: 23, streamer: 11, soundbar: 47, smartspeaker: 43, console: 7, nas: 4,
	printer: 18, camera: 5, doorbell: 85, lock: 63, air: 49, light: 60, vacuum: 61, plug: 70, sensor: 62, watch: 64, appliance: 50, strip: 60, boiler: 50 };
function asusType(kind, name, maker) {   /* a smart speaker: the name says whose, else the maker */
	if (kind === 'smartspeaker') return /homepod/i.test(name) ? 45 : /echo|alexa(?!['’]s)/i.test(name) ? 44 : /amazon/i.test(maker) ? 44 : /apple/i.test(maker) ? 45 : 43;
	return ASUS_TYPE[kind] || 0;
}
/* Kinds that are a closer look at a broader one the router has an icon for: a name saying one of these narrows that icon */
var SUB = { strip: 'light', boiler: 'appliance', washer: 'appliance', dryer: 'appliance', dishwasher: 'appliance', display: 'smartspeaker' };
/* An icon that gives way to a kind its device says it is: the router's Google Home icon on a speaker whose names (yours, or
   its own: SonosZP) or maker say it's a plain one, a Sonos. The router has no plain speaker icon, and earlier versions of
   Arteria saved the Google Home one for every speaker they renamed. An Alexa or HomePod icon was always picked by hand. */
var ICON_GIVES = { 43: 'speaker' };
/* The router's client list (custom_clientlist) with one device's entry changed, as the router's own editor writes it:
   "<name>MAC>0>icon>>", other fields kept as they were (newer firmware writes a few more empty ones: a new entry takes the
   shape of the others). No name removes the entry: the router's own name and icon come back. Every other entry stays as it
   is; a duplicate of the device's entry goes; and the list starts with "<" even if the router lost the first one. */
function renameList(raw, mac, name, type) {
	var MAC = String(mac).toUpperCase(), out = [], found = false, len = 0;
	String(raw || '').split('<').forEach(function (e) {
		if (!e) return;
		var f = e.split('>');
		if (!len && f.length >= 4 && /^[0-9A-Fa-f:]{17}$/.test(f[1])) len = f.length;
		if ((f[1] || '').toUpperCase() !== MAC) { out.push(e); return; }
		if (found || !name) return;
		found = true;
		f[0] = name; f[1] = MAC; while (f.length < 4) f.push('');
		f[2] = f[2] || '0'; f[3] = String(type || 0);
		out.push(f.join('>'));
	});
	if (name && !found) { var f = [name, MAC, '0', String(type || 0)]; while (f.length < Math.max(len, 6)) f.push(''); out.push(f.join('>')); }
	return out.length ? '<' + out.join('<') : '';
}
var TYPE_LOOSE = { 1: 1, 6: 1, 9: 1, 22: 1, 30: 1, 31: 1, 32: 1, 34: 1 };
/* Names that say what a device is. First match wins, so the specific ones come first. */
var KIND_STRONG = [
	/* LED strips by what people call them (also in German, French, Spanish, Italian, Dutch and Bulgarian), TV backlights,
	   WLED, LED controllers, Govee's strips (ihoment_H61…), Tapo L900-L930 and Kasa KL400-KL430; "strip" on its own unless
	   the name says it's a power strip */
	['strip', /(led|light|lights|rgb|rgbw|rgbic|neon)[ _-]?(strip|stripe|tape|rope)|lightstrip|ledstrip|strip[ _-]?lights?|\bleds\b|backlight|neon[ _-]?(flex|rope|sign)|rope[ _-]?lights?|led[ _-]?(streifen|band|lint|leiste)|lichtstreifen|ruban[ _-]?led|tira[ _-]?(de[ _-]?)?led|striscia[ _-]?led|(led|лед)[ _-]?лента|ihoment[_-]?h61|^(tapo[ _-]?)?l9\d\d(-\d+)?[a-z]?$|^kl4\d\d|\bwled\b|led[ _-]?controller|gledopto|lifx[ _-]?(z|neon)\b|^(?!.*(power|surge|outlet|socket|plug|extension|smart)).*\bstrips?\b/i],
	['mac', /\bmac[ _-]?(studio|mini|pro)\b|\bimac/i],
	['laptop', /mac[ _-]?book|\bmbp\b|\bmba\b|laptop|notebook|thinkpad|latitude|zenbook|vivobook|ideapad|chromebook|surface|elitebook|probook|\bxps\b|\byoga\b|magicbook|matebook|galaxy[ _-]?book|zephyrus|\bspectre\b/i],
	['pi', /raspberry|\brpi\d*\b|^rpi?\d([-_.]|$)|\bpi[ _-]?[345]\b|pi[ _-]?hole/i],   /* before desktop and nas: a Pi often runs a server */
	['desktop', /^desktop-[a-z0-9]{4,}|^win-[a-z0-9]{6,}|desktop|workstation|\btower\b|\bpc\b|optiplex|\bnuc\b|thinkcentre|prodesk|\bhtpc\b/i],
	['nas', /\bnas\b|synology|diskstation|qnap|dxp\d|truenas|freenas|unraid|terramaster|asustor|ugreen|proxmox|\bserver\b|openmediavault|\bomv\b|xpenology|my[ _-]?cloud|readynas|\bdrobo\b|zimacube|jellyfin|\bplex\b|nextcloud/i],
	['vr', /\bquest[ _-]?\d?\b|oculus|\bvr\b|vision[ _-]?pro|\bpico[ _-]?(neo|[34])\b|\bvive\b|valve[ _-]?index|\bpsvr/i],
	['stick', /fire[ _-]?tv(?![ _-]?(cube|edition|omni))|fire[ _-]?stick|chromecast|roku[ _-]?(stick|express)|streaming[ _-]?stick|\bmi[ _-]?stick/i],
	['streamer', /apple[ _-]?tv|fire[ _-]?tv[ _-]?cube|\bshield\b|\broku\b|set[ -]?top|\bstb\b|\bmi ?box|tv[ _-]?(box|streamer)|android[ _-]?box|\bmag\d{3}\b|formuler|ugoos|homatics|dune[ _-]?hd|zappiti|\bmecool|\bzidoo|\bosmc\b|libreelec|coreelec|\bkodi\b|\btivo|\bsky[ _-]?(q|stream)\b|\bhumax|dreambox|enigma2|\bvu[ _-]?(\+|plus|uno|duo|zero|solo)/i],
	['projector', /projector|beamer|xgimi|\boptoma\b|\bbenq\b|nebula[ _-]?(capsule|mars|cosmos)|dangbei|formovie|\bepson[ _-]?(eh|ef|co|tw)[ _-]?\w|\bvava\b|\bwemax\b|\bvidda\b|hisense[ _-]?(c[12]|pl[12])\b|freestyle|cinebeam|\bjmgo\b/i],
	['soundbar', /sound ?bar|sonos[ _-]?(arc|beam|ray)|playbar|playbase|av[ -]?receiver|\bavr\b|denon(?![ _-]?home)|marantz|yamaha|onkyo|home[ -]?(cinema|theat)|\bhw-[a-z]{1,2}\d{2,3}|\bpolk\b|\barcam\b/i],   /* before TV: "Vizio soundbar" */
	['tv', /\btv\b|tv$|television|bravia|webos|tizen|\b[oq]led|hisense(?![ _-]?(ac|a\/c|air|fridge))|vizio|^(kd|xr|xbr|kdl)[-_]?\d{2}[a-z]|^(qn|un|qe|ue|gq)\d{2}[a-z]|\btcl\b(?![ _-]?(ac|a\/c|air|phone|tab))|viera|aquos|ambilight|vidaa|the[ _-]?frame|grundig|\bmetz\b|loewe/i],   /* with Sony and Samsung model numbers */
	['display', /echo[ _-]?(show|spot|hub)|nest[ _-]?hub|google[ _-]?home[ _-]?hub|smart[ _-]?(display|clock)|\bportal\b|lenovo[ _-]?smart|(photo|picture|digital)[ _-]?frame|nixplay|aura[ _-]?frame|meural|frameo|pix-?star/i],   /* before smart speaker: an Echo Show */
	['smartspeaker', /smart[ _-]?speaker|homepod|\becho\b|echo[ _-]?(dot|pop|studio)|alexa(?!['’]s)|google[ _-]?home|nest[ _-]?(mini|audio)|^amazon-[0-9a-f]{6,}$/i],   /* Amazon's own devices call themselves amazon-<hex>: Echos, most often */
	['speaker', /speaker|sonos|subwoofer|\bsubw\b|\bbose\b|\bheos\b|\bjbl\b|bluesound|\bwiim\b|libratone|bang[ _-]?(&|and)?[ _-]?olufsen|\bbeo(play|sound|lab)|harman|marshall|ultimate[ _-]?ears|\bnaim\b|devialet|\bkef\b|audio[ _-]?pro|volumio|moode|squeezebox|picoreplayer|denon[ _-]?home/i],
	['console', /playstation|\bps[345]\b|xbox|nintendo|steam ?(deck|machine)|\bswitch[ _-]?(oled|lite)\b|rog[ _-]?ally|legion[ _-]?go|ayaneo|retroid|anbernic|\bwii\b|msi[ _-]?claw/i],
	['fitness', /peloton|\btonal\b|treadmill|exercise|fitness|\browing|\brower\b|concept[ _-]?2|ergometer|hydrow|wahoo|\bkickr|\btacx|\bzwift|elliptical|spin[ _-]?bike|indoor[ _-]?(bike|cycle)|\bechelon|nordictrack|\bifit\b|technogym|bowflex|speediance/i],
	['tablet', /ipad|tablet|[ _-]pad([ _-]|\d|$)|matepad|lenovo[ _-]?tab|kindle|\bkobo\b|e-?reader|paperwhite|galaxy[ _-]?tab|\btab\b|\bsm-[tpx]\d{3}|\bmi[ _-]?pad|\bboox\b|remarkable|supernote|pocketbook|\btolino|\bnook\b|fire[ _-]?(hd|max)/i],
	['watch', /watch\b|fitbit|garmin|\bmi ?band\b|bracelet|\bsm-r\d{3}/i],
	['phone', /iphone|\bpixel[ _-]?\d|galaxy[ _-]?[asz]\d|phone\b|redmi|oneplus|\bpoco\b|galaxy[ _-]?(note|fold|flip|xcover)|\bsm-[asgfmnze]\d{3}|\bmoto[ _-]?(g|e|x|edge|razr|one)\b|motorola[ _-]?(edge|razr|one|moto)|\boppo\b|\bvivo\b|realme|xperia|\bhonor[ _-]?(\d|magic|x\d)|zenfone|fairphone|\bxiaomi[ _-]?\d|\bmi[ _-]?\d{1,2}\b|huawei[ _-]?(p\d|mate|nova|y\d)|\bnokia[ _-]?(\d|[cgx]\d|xr)|\bnubia|\balcatel|\btecno|\binfinix/i],
	['printer3d', /3d[ _-]?print|\bbambu|\bprusa|creality|octoprint|\boctopi\b|\bvoron|klipper|mainsail|fluidd|moonraker|\belegoo|anycubic|flashforge|snapmaker|\bqidi\b|\bender[ _-]?\d|\bsovol/i],   /* before printer */
	['printer', /printer|laserjet|officejet|deskjet|envy[ _-]?\d|\bepson|\bbrother\b|\bcanon\b|\bet-\d|\bmfc-|\bhl-l|scanner|^npi[0-9a-f]{6}\b|^hp[0-9a-f]{6}$|^br[nw][0-9a-f]{12}$|^epson[0-9a-f]{6}$|xerox|kyocera|ricoh|lexmark|pantum|\bmfp\b|\bdymo\b|\bzebra\b|konica|bizhub|\boki\b/i],   /* with HP's, Brother's and Epson's own host names: NPI3C2AF4, BRW…, EPSON3C2AF4 */
	['contact', /(door|window)[ _-]?(\/ ?window[ _-]?)?(sensor|contact)|contact[ _-]?sensor|shelly[ _-]?(door|dw)/i],
	['doorbell', /doorbell|ring[ _-]?pro|\bring[ _-]?(door|video)|nest[ _-]?hello|doorbird|intercom|door[ _-]?station|akuvox|video[ _-]?door/i],
	['pet', /pet[ _-]?(feeder|fountain|cam|door|camera)|feeder|litter|petlibro|petkit|whisker|sure[ _-]?(petcare|feed|flap)|cat[ _-]?flap|furbo|petcube|petsafe|\bdog[ _-]?cam|\bcat[ _-]?(cam|fountain)|tractive|bird[ _-]?buddy/i],   /* before camera: a pet camera */
	['camera', /\bcam\b|[a-z]cam(\b|\d)|camera|kamera|ipcam|reolink|\barlo\b|\bblink|\bwyze(?![ _-]?(bulb|plug|lock|vac|robot|scale|watch|band|switch|light))|\beufy(?![ _-]?(robo|clean|vac|bulb|lock|smart ?lock|scale|plug))|hikvision|dahua|\bnvr\b|nest[ _-]?cam|^(tapo[ _-]?)?c[1-5]\d\d(ws?)?$|\bimou\b|ezviz|annke|amcrest|foscam|\blorex|\bswann\b|\buvc[ _-]|baby[ _-]?(monitor|cam)|nanit|\bowlet|\bmiku\b|webcam|imilab|\bkc\d{3}\b|wansview|\bzosi\b|heimvision|simplisafe|\bcanary\b/i],   /* Tapo cameras name themselves by model: C200 */
	['lock', /\block\b|smart ?lock|\bnuki\b|\byale\b|schlage|tedee|ultraloq|lockly|danalock|igloohome|\blevel[ _-]?(lock|bolt|touch)|\bwelock|kwikset|\bloqed|deadbolt/i],
	['thermostat', /thermostat|\btstat|lennox|icomfort|honeywell|resideo|\bsensi\b|\bmysa\b|\btado\b|ecobee|\btrv\b|netatmo|nest[ _-]?(learning|thermostat)|\bhive\b|\bwiser\b|evohome|plugwise|remeha|\bnefit\b|bosch[ _-]?(easy[ _-]?control|ct\d{3})/i],
	/* after thermostat: a "boiler thermostat" is a thermostat. EMS-ESP, ebusd, OpenTherm Gateway, Vitoconnect and Buderus KM200
	   are gateways on the boiler itself; boiler and water heater in German, French, Italian, Spanish, Dutch and Bulgarian */
	['boiler', /boiler|\bcombi\b|ems[-_]?esp|ebusd|\botgw\b|opentherm|vitoconnect|viessmann|vaillant|buderus|\bkm\d{3}\b|intergas|incomfort|ariston|\bbaxi\b|worcester|ferroli|immergas|junkers|water[ _-]?heater|\bgeyser\b|bojler|бойлер|котел|\bkessel\b|heizung|chaudi[eè]re|caldaia|caldera|\bketel\b/i],
	['blinds', /blind|curtain|\bshades?\b|shutter|rollo|rolladen|jalousie|\bsomfy(?![ _-]?(garage|gate|alarm|cam|tahoma|box|connexoon))|smartwings|motion[ _-]?blinds|powerview|\bbrel\b|\btuiss|awning/i],   /* before switch and light: "blind switch" */
	['wallswitch', /wall ?switch|light ?switch|smart ?switch|switch ?module|\bdimmer\b|shelly[ _-]?(1|2|plus ?[12]|pro ?[12]|i4|dimmer)\b|sonoff[ _-]?(t[0-4]|tx|mini)\b|^(tapo[ _-]?)?s5\d\d[a-z]?$|^(hs2[0-2]0|ks2\d\d|es20m)\b/i],
	/* a network switch: the name says switch (Switch-01, Office switch), or a managed switch's own model name (Netgear GS308E,
	   TP-Link TL-SG108E, UniFi USW-Lite-8, MikroTik CRS305). On Wi-Fi, a "Switch" is a Nintendo Switch (classify) */
	['switch', /\bswitch\b|^gs\d{3}[a-z]*\b|\btl-?sg\d|\busw[ _-]|\bcrs\d{3}/i],
	/* Tapo and Kasa devices name themselves by model (L630, KL130), Govee's by its maker and model (ihoment_H6159_…) */
	['light', /bulb|\blamp|light\b|\bwiz\b|wiz[_-]|lifx|yeelight|yeelink|signify|nanoleaf|^(tapo[ _-]?)?l[5-9]\d\d[a-z]?$|^(kl|lb)\d{3}\b|ihoment[_-]?h(6|70)|twinkly|sengled|\bcync\b|lumary|magic[ _-]?home|flux[ _-]?led|\bhue[ _-]?(lamp|bulb|play|go|iris|bloom|gradient|signe)\b/i],
	['garage', /garage[ _-]?(door|opener|gate)|^garage$|\bmyq|liftmaster|chamberlain|tailwind|ratgdo|ismartgate|gogogate|aladdin[ _-]?connect|gate[ _-]?opener|meross[ _-]?msg/i],   /* before hub */
	['hub', /\bbridge\b|\bhub\b|home[ _-]?assistant|\bhass|smartthings|zigbee|\bthread\b|hubitat|\bhomey\b|\bhue\b|conbee|^(tapo[ _-]?)?h[12]00$|dirigera|tradfri|fibaro|\bezlo\b|\bvera(plus|edge|secure)?\b|homebridge|deconz|phoscon|zigbee2mqtt|\bz2m\b|z-?wave|\bmatter\b|openhab|node-?red|domoticz|iobroker|jeedom|homematic|\bccu3\b|raspberrymatic|\bslzb|smlight|tubeszb|\bajax\b|tahoma|connexoon|lutron|caseta|broadlink|harmony|\bihost\b|\bhoobs\b/i],
	['purifier', /purifier|humidifier|air[ _-]?(cleaner|performer|treatment)|philips[ _-]?air\b|\bblueair|levoit|\bcoway|\bwinix|airmega|ihoment[_-]?h71[24]|dyson[ _-]?(pure|hot|cool|purifier|humidify)|\bzhimi|\bmi[ _-]?air\b|smartmi|rabbit[ _-]?air|molekule/i],
	['air', /\bac\b|a\/c|air ?con|daikin|heat ?pump|climate|mitsubishi|sensibo|midea|\bgree\b|fujitsu|haier[ _-]?(ac|air)|tosot|cooper[ _-]?hunter|\bhvac\b|split[ _-]?(ac|unit)|airzone|intesis|\bdkn\b|onecta|melcloud|comfort[ _-]?cloud|windfree|\bcarrier\b|\btrane\b/i],
	['charger', /ev[ _-]?(charger|box|station)|car[ _-]?charger|charge ?point|wallbox|juicebox|\beasee\b|\bzappi\b|myenergi|wall[ _-]?connector|\bohme\b|pod[ _-]?point|\bgo-?e(charger)?\b|openevse|\bkeba\b|\balfen\b|zaptec|\bevse\b|emporia[ _-]?(ev|charger)|grizzl-?e|hypervolt|nrgkick|\bcharger\b/i],   /* before solar and car: a Tesla Wall Connector */
	['solar', /solar|(pv|hybrid|string)[ _-]?inverter|^inverter\b|\bpv\b|fronius|solaredge|enphase|\benvoy\b|sunny[ _-]?(boy|tripower|island)|sun2000|growatt|goodwe|\bsofar|solax|victron|\bcerbo|sungrow|powerwall|\bdeye\b|hoymiles|apsystems|\bsolix\b|ecoflow|zendure|bluetti|jackery|home[ _-]?battery|power[ _-]?station|kostal|\bsolis\b|sigenergy|\bsenec\b|sonnen|shine[ _-]?(wifi|lan|x)|opendtu|ahoy[ _-]?dtu|\bdtu\b|marstek|sunsynk/i],   /* before car: a Tesla Powerwall */
	['car', /\btesla\b|model[ _-]?[3sxy]\b|cybertruck|polestar|rivian|\blucid\b|\bvolvo\b|\bbmw\b|ioniq|mach[ _-]?e\b|\bcar\b|\bvw[ _-]?id|\bid\.?[3457]\b|e-?tron|enyaq|nissan[ _-]?leaf/i],
	['mower', /mower|landroid|\bworx\b|navimow|sileno|\bluba\b|mammotion|\byuka\b|ecovacs[ _-]?goat|\bgoat[ _-]?[goa]\d|husqvarna|\bstiga\b|robomow|\bindego\b|ambrogio|yarbo|\bkress\b|\blawn|dreame[ _-]?a\d|sunseeker|terramow/i],   /* before vacuum: Ecovacs and Dreame make both */
	['sprinkler', /sprinkler|irrigation|\brachio|rain[ _-]?bird|b-?hyve|hydrawise|gardena|opensprinkler|\bnetro\b|watering|eve[ _-]?aqua|linktap|hoselink|water[ _-]?timer/i],
	['vacuum', /vacuum|roborock|rockrobo|roomba|irobot|deebot|ecovacs|dreame|\bmop\b|^(tapo[ _-]?)?rv\d\d|robovac|\bneato|shark[ _-]?(iq|robot|ai|vac)|narwal|\bviomi|roidmi|proscenic|\blefant|\bmova\b|braava|kobold|\bconga|jet[ _-]?bot|robot[ _-]?(vacuum|cleaner|mop)|dyson[ _-]?360/i],
	/* Bosch, Siemens and Neff machines name themselves "BOSCH-WAX32EH0EU-…": the model number says what each is
	   (WA, WG, WM, WU washers; WT, WQ dryers; WN, WD, WV washer-dryers; SM, SN, SB, SP, SX dishwashers) */
	['dishwasher', /dish ?washer|geschirr|^(bosch|siemens|neff|gaggenau|bsh|constructa|balay|pitsos|profilo)[-_ ]s[mnbpgrx][a-z]{0,2}\d/i],
	['dryer', /tumble|dryer|trockner|^(bosch|siemens|neff|bsh|constructa|balay|pitsos|profilo)[-_ ]w[tq][a-z]{0,2}\d/i],
	['washer', /washer|washing|waschmaschine|^(bosch|siemens|neff|bsh|constructa|balay|pitsos|profilo)[-_ ]w[agmnuvdx][a-z]{0,2}\d/i],
	['appliance', /appliance|fridge|refrigerator|freezer|\boven\b|microwave|kettle|coffee|\bfan\b|heater|cooker|air ?fryer|ihoment[_-]?h7|^(bosch|siemens|neff|gaggenau|bsh)[-_ ][a-z]{2}|thermomix|nespresso|de'?[ _-]?longhi|\bjura\b|\bsmeg\b|\banova|\bmeater|instant[ _-]?pot|breville|cosori|\bthinq\b|espresso/i],
	['plug', /\bplug|\bchime|\bsp1\d\d\b|smart ?plug|\boutlet\b|socket|power ?strip|\bhs1\d\d\b|\bkp\d{3}\b|^(tapo[ _-]?)?p[13]\d\d[a-z]?$|^ep\d\d\b|meross[ _-]?mss|gosund|teckin|blitzwolf/i],
	['sensor', /sensor|\bmotion\b|\bleak\b|smoke|detector|alarm|weather ?station|aqara|ihoment[_-]?h5|thermometer|hygrometer|air[ _-]?(quality|monitor)|\bawair|airthings|\bco2\b|\bradon|purpleair|qingping|\bflood|(energy|power)[ _-]?meter|shelly[ _-]?(ht|h&t|flood|smoke|3?em)|emporia[ _-]?vue|iotawatt|\bsiren\b/i],
	['strip', /\bgovee/i],   /* a Govee with no other word in its name: most of Govee's Wi-Fi lights are LED strips */
	['iot', /espressif|\besp[-_]?(32|8266|home)|tuya|shelly|sonoff|meross|\btapo\b|\bkasa\b|tasmota|\bwled\b|dyson|smart ?life|ihoment/i]
];
/* Words as people run them together, split apart so the rules above find them: JohnsNas, KidsTV, LivingRoomLamp (camelCase),
   nas01, Camera2 (a number after a word), office_printer, ExampleDSPNAS (an acronym stuck to another, after a lower-case letter).
   Both the name as it is and this one are tried, so model numbers (DXP2800, L630) still match as written. */
function nameWords(s) {
	return String(s).replace(/([a-z])([A-Z]*?)(NAS|NVR|PC)(?![a-z])/g, '$1$2 $3').replace(/([a-z])([A-Z])/g, '$1 $2').replace(/([A-Z]+)([A-Z][a-z])/g, '$1 $2')
		.replace(/([a-z]{3,})(\d+)\b/gi, '$1 $2').replace(/[_.]+/g, ' ');
}
/* What a name says a device is: the first rule that matches the name as written, then (only when none did) with words run
   together split apart, so "Somfy TaHoma" stays a hub. Null when no rule matches. */
/* wifi: the device is on Wi-Fi, where a network switch isn't: a name that is just "Switch" (Nintendo Switch, Switch 2, Switch
   OLED) is a game console, and any other "… switch" (Fan switch, Tapo switch) is left to the kinds after it */
var CONSOLE_SWITCH = /^(nintendo[ _-]?)?switch([ _-]?(\d|oled|lite))?$/i;
function nameKind(s, wifi) {
	var w, i, k;
	if (!s) return null;
	var one = function (x, split) {
		for (i = 0; i < KIND_STRONG.length; i++) {
			k = KIND_STRONG[i][0];
			if (!KIND_STRONG[i][1].test(x)) continue;
			if (k === 'switch' && wifi) { if (CONSOLE_SWITCH.test(x.trim())) return { kind: 'console', i: i, split: split }; continue; }
			return { kind: k, i: i, split: split };
		}
		return null;
	};
	return one(s, false) || ((w = nameWords(s)) !== s ? one(w, true) : null);
}
/* A Wi-Fi module's maker and the host name its firmware sends, when the two together say what the device is:
   Daikin's Wi-Fi adapters (BRP069…) carry a Murata module and call themselves "Client". */
var MODULE_KIND = [
	['air', /murata/i, /^client$/i]
];
/* Weaker hints: the maker (from the MAC address) and the DHCP vendor class. Used only when nothing above matched. */
var KIND_WEAK = [
	['strip', /intellirocks/i],   /* Shenzhen Intellirocks: Govee, whose Wi-Fi lights are LED strips most often */
	['light', /signify|wiz connected|lifx|yeelight|nanoleaf|twinkly|ledworks/i],
	['air', /daikin|sensibo|gree electric|midea/i],
	['smartspeaker', /amazon technologies/i],   /* Amazon's own Wi-Fi: Echo speakers, most often */
	['speaker', /sonos|bose corp|bluesound|lenbrook|harman|bang & olufsen|devialet|linkplay/i],
	['printer3d', /bambu|creality|prusa|elegoo|anycubic|flashforge|snapmaker|qidi/i],
	['printer', /seiko epson|brother industries|canon|hewlett.*print|xerox|kyocera|ricoh|lexmark|pantum|zebra tech|konica/i],
	['vr', /oculus|meta platforms tech/i],
	['charger', /wallbox|easee|myenergi|chargepoint|zaptec|alfen|keba|ohme|pod point|go-e|juicebox|hypervolt/i],
	['solar', /fronius|solaredge|enphase|sma solar|growatt|goodwe|victron|sungrow|hoymiles|kostal|solax|sofar|sigenergy|sonnen|apsystems|ecoflow|zendure|bluetti|jackery/i],
	['car', /tesla/i],
	['mower', /husqvarna|positec|mammotion|stiga|robomow|segway|kress/i],
	['sprinkler', /rachio|rain bird|orbit irrigation|hunter industries|gardena/i],
	['garage', /chamberlain|tailwind|nexx|genie company/i],
	['blinds', /somfy|hunter douglas|smartwings|dooya/i],
	['pet', /petlibro|petkit|automated pet care|sure petcare|tomofun|petcube|whisker/i],
	['fitness', /peloton|tonal|ifit|echelon|technogym|hydrow|wahoo/i],
	['thermostat', /tado|ecobee|netatmo|resideo/i],
	['boiler', /viessmann|vaillant|bosch thermotechnik|ariston|baxi/i],
	['tv', /lg innotek|hisense|vizio|tcl king/i],
	['streamer', /\broku\b/i],
	['nas', /synology|qnap|ugreen/i],
	['pi', /raspberry/i],
	['console', /nintendo|sony interactive/i],
	['camera', /hikvision|dahua|reolink|arlo|ezviz|amcrest|foscam|wyze/i],
	['vacuum', /roborock|irobot|ecovacs|dreame|narwal|neato|sharkninja/i],
	['appliance', /electrolux|\baeg\b|bsh hausger|miele|whirlpool|bauknecht|haier|candy|beko|arcelik|liebherr|vorwerk/i],
	['iot', /espressif|tuya|shelly|itead|texas instruments|murata|azurewave|mxchip|\budhcp/i]
];
/* The kinds people carry or sit at: an icon of these saved on a home device is the router's guess (see classify) */
var PERSONAL = { desktop: 1, mac: 1, laptop: 1, phone: 1, tablet: 1, watch: 1, console: 1 };
/* Why a device got its kind: kept for the readout's Details and the classification report. */
function classify(mac, name, link, al) {
	var N = A.names, c = al ? { name: al.name, type: al.type || 0 } : N && N.custom[mac], m = N && N.nmp[mac], l = N && N.lease[mac];
	var ct = (c && c.type) || 0, nt = (m && +m.type) || 0, os = (m && +m.os_type) || 0;
	var res = function (kind, rule, tok) { return { kind: kind, rule: rule, tok: tok || '', ct: ct, nt: nt, os: os }; };
	var KEYS = ['nickname', 'label', 'hostname', 'router name'], names = [al ? c.name : nickOf(c, m), name, l && l.host, m && m.name], i, j, r;
	/* What a name says: as written first, then with words run together split apart (only when nothing matched as written,
	   so "Somfy TaHoma" stays a hub) */
	var byName = function (s, j) { var k = nameKind(s, link === 'wifi'); return k ? res(k.kind, 'name', KEYS[j] + ' #' + k.i + (k.split ? ' split' : '')) : null; };
	var gives = function (t) {   /* the saved icon gives way (ICON_GIVES): the first name that says a kind, else the maker, says that kind */
		if (!ICON_GIVES[t]) return false;
		for (var q = 0, s; q < names.length; q++) if ((s = byName(names[q], q))) return s.kind === ICON_GIVES[t];
		var w = [m && m.vendor, m && m.vendorclass].join(' ');
		return KIND_WEAK.some(function (e) { return e[0] === ICON_GIVES[t] && e[1].test(w); });
	};
	/* 1. the icon you picked in the router's client list. Saving a nickname there also saves whatever icon the editor showed,
	   often only the router's guess at the time, so the name comes first when the saved icon is:
	   - the router's own guess (the same icon it detects), or a loose one (any computer, any phone);
	   - a computer, phone, tablet, watch or console icon on a device you named after a home device ("Daikin AC"): nobody
	     picks a game console for their air conditioner. A nickname the editor filled in with the device's own name
	     (DESKTOP-…) isn't one you typed. Other icons you picked win over the name: a plug named for its lamp stays a plug.
	   A name that says a closer kind of what the icon shows narrows it: a light named "Desk LED strip" is an LED strip. */
	var key = function (s) { return String(s || '').toLowerCase().replace(/[^a-z0-9]/g, ''); };
	var typed = names[0] && [l && l.host, m && m.name].every(function (h) { return !h || key(h) !== key(names[0]); }), mine = typed ? byName(names[0], 0) : null;
	var gave = ct !== nt && gives(ct);
	if (ct && TYPE_KIND[ct] && ct !== nt && (!TYPE_LOOSE[ct] || nt) && !(mine && PERSONAL[TYPE_KIND[ct]] && !PERSONAL[mine.kind]) && !(mine && SUB[mine.kind] === TYPE_KIND[ct]) && !gave) return res(TYPE_KIND[ct], 'your icon');
	/* 2. a name that says what it is: your nickname, then the names the device gave */
	for (j = 0; j < names.length; j++) if ((r = byName(names[j], j))) return r;
	/* a Wi-Fi module's maker with the name its firmware gives, when the pair says what the device is */
	var mk = [m && m.vendor, m && m.vendorclass].join(' ');
	for (i = 0; i < MODULE_KIND.length; i++) if (MODULE_KIND[i][1].test(mk) && [l && l.host, m && m.name].some(function (h) { return h && MODULE_KIND[i][2].test(h); })) return res(MODULE_KIND[i][0], 'module', '#' + i);
	/* 3. the router's own icon number (not a saved one that gave way: the maker says what it is) */
	var t = gave ? nt : ct || nt;
	if (t === 30 || (!TYPE_KIND[t] && os === 2)) return res(link === 'wired' ? 'desktop' : 'laptop', 'windows + link');
	if (TYPE_KIND[t]) return res(TYPE_KIND[t], ct ? 'saved icon' : 'router icon');
	/* 4. Android says so itself (before the maker: phones carry Wi-Fi chips from module makers), then maker and DHCP vendor class */
	if (/^android-dhcp/i.test(m && m.vendorclass || '') || os === 1) return res('phone', 'android');
	var txt = [m && m.vendor, m && m.vendorclass].join(' ');
	for (i = 0; i < KIND_WEAK.length; i++) if (KIND_WEAK[i][1].test(txt)) return res(KIND_WEAK[i][0], 'maker', '#' + i);
	return res('generic', 'none');
}

/* ---- names: private addresses and re-identifying a device whose address changed (section 7) ---- */
function isPrivate(mac) { return /^.[26AEae]/.test(mac); }   /* locally administered: a randomised "private" Wi-Fi address */
/* Host names many devices share out of the box: never enough to say two addresses are one device. */
var GENERIC_HOST = /^(iphone|ipad|ipod|mac|imac|macbook(-?(air|pro))?|mac-?(mini|studio|pro)|apple-?watch|watch|android(-[0-9a-f]+)?|galaxy[-a-z0-9]*|pixel[-a-z0-9]*|localhost|espressif|esp[-_][0-9a-f]+|wlan\d*|unknown)$/i;
function hostKey(h) { h = String(h || '').trim().toLowerCase().replace(/\.(local|lan|home)$/, ''); return h.length >= 4 && !JUNK_NAME.test(h) && !GENERIC_HOST.test(h) ? h : ''; }
function hostMemo(set) {   /* per-browser memory of "this named address used this host name"; the router stores nothing */
	var m = {};
	try { m = JSON.parse(store('hosts') || '{}'); } catch (e) { m = null; }
	if (!m || typeof m !== 'object' || Array.isArray(m)) m = {};
	if (set) {
		Object.keys(set).forEach(function (k) { m[k] = set[k]; });
		var ks = Object.keys(m);
		if (ks.length > 300) ks.slice(0, ks.length - 300).forEach(function (k) { delete m[k]; });
		store('hosts', JSON.stringify(m));
	}
	return m;
}
/* online: { MAC: 1 } for every address in this sample. Returns { newMac: { mac: oldMac, name, type, host } }. */
function buildAliases(N, online) {
	var memo = hostMemo(), learn = {}, named = Object.create(null), fresh = Object.create(null), out = {};   /* keyed by host names: "constructor" is one */
	var hostOf = function (mac) { var l = N.lease[mac], m = N.nmp[mac]; return hostKey(l && l.host) || hostKey(m && m.name) || hostKey(memo[mac]); };
	Object.keys(N.custom).forEach(function (mac) {
		var h = hostOf(mac);
		if (!h || !N.custom[mac].name) return;
		if (memo[mac] !== h) learn[mac] = h;
		(named[h] = named[h] || []).push(mac);
	});
	if (Object.keys(learn).length) hostMemo(learn);
	Object.keys(online).forEach(function (mac) {
		var h = !N.custom[mac] && isPrivate(mac) ? hostOf(mac) : '';
		if (h) (fresh[h] = fresh[h] || []).push(mac);
	});
	Object.keys(fresh).forEach(function (h) {
		var olds = (named[h] || []).filter(function (m) { return !online[m]; });
		/* exactly one unnamed private address and exactly one named, absent address share this host name */
		if (fresh[h].length === 1 && olds.length === 1 && (named[h] || []).length === 1)
			out[fresh[h][0]] = { mac: olds[0], name: N.custom[olds[0]].name, type: N.custom[olds[0]].type, host: h };
	});
	return out;
}

/* ---- the Details view of the readout (section 6): up to 12 cells of [label, value, title] ---- */
var OS_NAME = { 1: 'Android', 2: 'Windows', 3: 'Linux', 4: 'ASUS', 5: 'Apple' };   /* networkmap.h BASE_TYPE_* */
var WIFI_STD = { n: 'Wi-Fi 4 (802.11n)', ac: 'Wi-Fi 5 (802.11ac)', ax: 'Wi-Fi 6 (802.11ax)', be: 'Wi-Fi 7 (802.11be)' };
var KIND_LABEL = { desktop: 'Desktop PC', mac: 'Mac desktop', laptop: 'Laptop', phone: 'Phone', tablet: 'Tablet', watch: 'Watch', printer: 'Printer', tv: 'TV', streamer: 'Streaming box',
	speaker: 'Speaker', soundbar: 'Home cinema', console: 'Game console', nas: 'NAS', camera: 'Camera', doorbell: 'Doorbell', lock: 'Smart lock', thermostat: 'Thermostat', light: 'Light', strip: 'LED strip', boiler: 'Boiler',
	hub: 'Smart-home hub', air: 'Air conditioner', vacuum: 'Robot vacuum', appliance: 'Appliance', washer: 'Washing machine', dryer: 'Dryer', dishwasher: 'Dishwasher', plug: 'Smart plug', sensor: 'Sensor', iot: 'Smart device', switch: 'Network device', generic: 'Device',
	pi: 'Single-board computer', stick: 'Streaming stick', smartspeaker: 'Smart speaker', purifier: 'Air purifier', wallswitch: 'Smart switch', contact: 'Door sensor',
	charger: 'EV charger', car: 'Car', solar: 'Solar or battery', mower: 'Robot mower', vr: 'VR headset', projector: 'Projector', garage: 'Garage door', printer3d: '3D printer',
	display: 'Smart display', blinds: 'Smart blinds', sprinkler: 'Sprinkler', pet: 'Pet device', fitness: 'Fitness equipment' };
function ago(s) {
	if (s === null || s === undefined || isNaN(s)) return '—';
	s = Math.max(0, Math.round(s));
	if (s < 90) return s + ' s';
	if (s < 5400) return Math.round(s / 60) + ' min';
	if (s < 172800) return Math.floor(s / 3600) + ' h ' + Math.round(s % 3600 / 60) + ' min';
	return Math.round(s / 86400) + ' days';
}
function osOf(m) {
	var vc = String(m && m.vendorclass || ''), a = /^android-dhcp-(\d+)/i.exec(vc);
	if (a) return 'Android ' + a[1];
	if (/^MSFT/i.test(vc)) return 'Windows';
	if (/^dhcpcd|^udhcp|linux/i.test(vc)) return 'Linux' + (/^udhcp/i.test(vc) ? ' (embedded)' : '');
	return OS_NAME[m && +m.os_type] || '—';
}
/* A device's IPv4 address: its DHCP lease, the router's ARP table, or the node's own client list. */
function ipOf(dv) {
	var N = A.names, mac = dv && dv.mac;
	if (!N || !mac) return '';
	var l = N.lease && N.lease[mac], cl = dv.node && N.cl && N.cl[dv.node.mac], ip = (l && l.ip) || (N.arp && N.arp[mac]) || '';
	if (!ip && cl) ['2G', '5G', '5G1', '6G'].forEach(function (b) { var e = cl[b] && (cl[b][mac] || cl[b][mac.toLowerCase()]); if (e && e.ip) ip = e.ip; });
	return ip;
}
function detailsFor(net, dv) {
	var N = A.names || { custom: {}, nmp: {}, lease: {}, arp: {}, n6: {}, fixed: {} }, mac = dv.mac, m = N.nmp[mac], l = N.lease[mac], al = dv.alias, w = dv.why || {};
	var ip = ipOf(dv);
	var v6 = (N.n6 && N.n6[mac]) || [], now = (net && net.epoch) || Date.now() / 1000;   /* the router's clock: the browser's can differ */
	var left = l && +l.exp ? +l.exp - now : 0;
	var lease = N.fixed && N.fixed[mac] ? 'Reserved' : (l ? (left > 0 ? 'DHCP · ' + (left >= 5400 ? Math.round(left / 3600) + ' h' : ago(left)) + ' left' : 'DHCP') : (ip ? 'Static' : '—'));
	var priv = mac && isPrivate(mac), wifi = dv.link === 'wifi';
	var std = WIFI_STD[dv.std] ? WIFI_STD[dv.std].split(' (')[0].slice(6) + (dv.band === '6' && dv.std === 'ax' ? 'E' : '') : '';   /* "6", "6E": the label says Wi-Fi */
	var kl = KIND_LABEL[dv.kind] || 'Device', why = { 'your icon': 'the icon you chose in the router\'s client list', name: 'its name', 'windows + link': 'Windows, and how it is connected',
		'saved icon': 'the icon saved in the router\'s client list', 'router icon': 'the type the router detected', maker: 'its maker', module: 'its Wi-Fi module\'s maker and the name it gives', android: 'Android' }[w.rule];
	var wifiTxt = (std || '—') + (dv.nss ? ' · ' + dv.nss + '×' + dv.nss : '') + (dv.bw ? ' · ' + dv.bw + ' MHz' : '');
	/* four columns; the second is the widest, for the MAC, the Wi-Fi details and IPv6 */
	var cells = [
		['IP address', ip || '—'],
		[priv ? 'MAC · private' : 'MAC address', mac || '—', priv ? mac + ': a private (randomised) Wi-Fi address. It can change, and it says nothing about the maker.' : ''],
		['Host name', (l && l.host && l.host !== '*' ? l.host : '') || (m && m.name) || '—'],
		['Maker', (m && m.vendor) || (priv ? 'Hidden' : '—'), priv && !(m && m.vendor) ? 'A private address hides the maker.' : ''],
		['System', osOf(m)],
		wifi ? ['Wi-Fi', wifiTxt, (WIFI_STD[dv.std] || 'Wi-Fi') + (dv.nss ? ', ' + dv.nss + ' spatial streams' : '') + (dv.bw ? ', ' + dv.bw + ' MHz channel' : '')
			+ (dv.lmac ? '. A multi-link device' + (dv.links > 1 ? ' on ' + dv.links + ' links' : '') + ': the radio lists it as ' + dv.lmac + (dv.links > 1 ? ' and more, one address a link' : ', its address on that link') + '.' : '')] : ['Port', (dv.portLabel || '—') + (dv.speed ? ' · ' + speedTxt(dv.speed) : '')],
		['Shown as', kl, kl + (why ? ': recognised by ' + why : '')],
		wifi ? ['Link ↓ / ↑ Mb/s', (dv.phy || '—') + ' / ' + (dv.phyUp || '—'), 'Link rate: ' + (dv.phy || '—') + ' Mb/s down, ' + (dv.phyUp || '—') + ' Mb/s up'] : (dv.sw ? ['Behind', dv.sw.name + ' · ' + devsTxt(dv.sw.count), dv.sw.count > 1 ? 'One of the ' + dv.sw.count + ' devices behind ' + dv.sw.name : 'The only device behind ' + dv.sw.name] : ['Devices on it', String(dv.count || 1)]),
		wifi ? ['Connected', ago(dv.conn), 'Connected for ' + ago(dv.conn) + (dv.idle > 0 ? ', idle for ' + ago(dv.idle) : '') + (dv.node ? ' (restarts when it roams between the router and a node)' : '')] : ['Connected', '—'],
		['IPv6', v6.length ? v6[0] + (v6.length > 1 ? ' +' + (v6.length - 1) : '') : '—', v6.join('\n')],
		['Address', lease, l && left > 0 ? 'DHCP lease, ' + ago(left) + ' left' : ''],
		al ? ['Matched', 'by host name', 'This private address has no name of its own. It uses the host name of the device you named "' + al.name + '", which is not connected now, so it is shown under that name.']
			: ['Name from', nickOf(N.custom[mac], m) ? 'your client list' : ((l && l.host) || (m && m.name) ? 'the device' : 'its maker or kind')]
	];
	return cells;
}

/* ---------------------------------------------------------------- rates
   Counters arrive as running byte totals; a rate is the difference between two samples. A counter
   that went down means the client reconnected or roamed: that sample is skipped, never negative. */
function rate(key, t, dnBytes, upBytes) {
	var cur = { t: t, d: +dnBytes, u: +upBytes }, p = A.prev[key];
	A.prev[key] = cur;
	if (!p || !(t > p.t) || isNaN(cur.d) || isNaN(cur.u)) return null;
	var dt = t - p.t;
	if (dt > 30 || cur.d < p.d || cur.u < p.u) return null;
	return { dn: (cur.d - p.d) * 8 / dt / 1e6, up: (cur.u - p.u) * 8 / dt / 1e6 };
}
function smooth(key, r) {
	var s = A.sm[key];
	if (!r) { if (s) s.age++; if (s) return s; s = zeroRate(); s.age = 0; return s; }
	if (!s) s = A.sm[key] = { dn: r.dn, up: r.up, sdn: r.dn, sup: r.up };
	else { s.dn += 0.6 * (r.dn - s.dn); s.up += 0.6 * (r.up - s.up); s.sdn += 0.2 * (r.dn - s.sdn); s.sup += 0.2 * (r.up - s.sup); }
	s.ok = true; s.age = 0;
	return s;
}
function measure(key, t, d, u) { return smooth(key, rate(key, t, d, u)); }
/* A backhaul link: the faster of the rates its last packets went at each way (Mb/s). A link is weak with a weak signal (a 6 GHz
   one reads lower for the same link: it gets until -78 dBm), or when it carries traffic (over 1 Mb/s) at under 200 Mb/s. An idle
   link's last packets are mostly control frames, sent slowly on purpose: that rate says nothing about the link. */
function linkRate(x) { return Math.max(+x.r[6] || 0, +x.r[7] || 0); }
/* A backhaul link is weak when it is slow carrying traffic (under 200 Mb/s), or when its signal is low (under -75 dBm, -80 on
   6 GHz, which reads lower for the same link) and it isn't fast anyway: a link at -73 dBm running at 864 Mb/s is a good one,
   and AiMesh calls it Great. An idle link's last packets (control frames, sent slowly) don't make it fast or slow. */
function linkWeak(x) {
	var r = x.r[5], p = linkRate(x), busy = x.s.sdn + x.s.sup > 1;
	var low = r !== null && r !== undefined && r !== '' && +r < (x.r[1] === '6' ? -80 : -75);
	return (low && !(busy && p >= 600)) || (busy && p > 0 && p < 200);
}

/* ---------------------------------------------------------------- the network, from one sample */
function zeroRate() { return { dn: 0, up: 0, sdn: 0, sup: 0, ok: false }; }   /* a rate that hasn't been measured yet */
/* A Wi-Fi 7 device on a Wi-Fi 7 router can join as a multi-link device (MLD), even over one link. The radio then lists the address it
   uses on that link, made from its own: the same middle four parts, the first with its "private" bit set, the last one changed
   (7E:…:1D:24 for 7C:…:1D:A2), or a random one (iPhones). Everything else, DHCP and the router's client list included, has its own
   address, the MLD address. The driver names it where it can (mldRow), which needs no guess. Where it doesn't:
   A radio's private address that nothing else knows, with exactly one known address made like that: it's that device. Never one
   that is on a radio as itself, or on a cable (not: buildNet's): copying a known device's address, a station could hide as it. */
function mldRow(r) { return isMac(r[13]) ? r[13] : ''; }   /* the device's own address, as the driver gives it for a multi-link device */
function mldKey(m) { return ('0' + (parseInt(m.slice(0, 2), 16) & 0xfd).toString(16)).slice(-2).toUpperCase() + m.slice(2, 14); }
function mldOf(m, not) {
	var N = A.names;
	if (!N || !isMac(m) || !(parseInt(m.slice(0, 2), 16) & 2)) return m;
	if (N.lease[m] || N.arp[m] || N.nmp[m] || N.custom[m] || N.fixed[m]) return m;   /* known as itself */
	if (!N.mld) {
		N.mld = Object.create(null);
		[N.custom, N.nmp, N.lease, N.arp, N.fixed].forEach(function (o) {
			Object.keys(o || {}).forEach(function (x) { if (isMac(x)) { var k = mldKey(x); (N.mld[k] = N.mld[k] || []).push(x); } });
		});
	}
	var c = (N.mld[mldKey(m)] || []).filter(function (x, i, a) { return x !== m && a.indexOf(x) === i; });
	return c.length === 1 && !(not && not[c[0]]) ? c[0] : m;
}
/* Two links of one multi-link device (on two bands): one device, the links' traffic together, its bands listed. It is shown with
   its link on the highest band: with its busiest one it went from band to band in Flow as its traffic did. Only the link rate is
   the busiest link's, over 1 Mb/s: an idle link's last packets (control frames, sent slowly) say nothing. */
function bothLinks(o, x) {
	var vo = o.top === undefined ? o.s.sdn + o.s.sup : o.top, vx = x.s.sdn + x.s.sup, keep = +x.band > +o.band ? x : o;
	var fast = Math.max(vo, vx) > 1 ? (vx > vo ? x : o) : keep, phy = [fast.phy, fast.phyUp];
	keep.s = { dn: o.s.dn + x.s.dn, up: o.s.up + x.s.up, sdn: o.s.sdn + x.s.sdn, sup: o.s.sup + x.s.sup, ok: o.s.ok || x.s.ok };
	keep.bands = (o.bands || [o.band]).concat(x.band).filter(function (b, i, a) { return a.indexOf(b) === i; }).sort(function (a, b) { return b - a; });
	keep.links = (o.links || 1) + 1; keep.top = Math.max(vo, vx); keep.phy = phy[0]; keep.phyUp = phy[1];
	keep.lmac = keep.lmac || o.lmac || x.lmac;   /* (one of its links can use the device's own address) */
	return keep;
}
function devsTxt(n) { return n + (n === 1 ? ' device' : ' devices'); }
function speedTxt(mbps) { return mbps >= 1000 ? mbps / 1000 + ' GbE' : mbps + ' Mb/s'; }   /* a port's link speed */
function dbm(v, none) { return v !== null && v !== undefined && v !== '' ? v + ' dBm' : (none === undefined ? '—' : none); }
/* The network a Wi-Fi device is on, by name, when it isn't one of the main networks (a guest network, or another of Guest Network
   Pro's): the radios' own interfaces carry the main ones, and a network with a main one's name is one too, wherever it is served
   (some setups serve a main network on wl0.1 and the like; a node serves it on wl0.1 when its radio's own interface is its
   uplink). nets: the interfaces of the router, or of the node the device is on; also: the router's, for a node's devices. */
function netName(nets, ifn, also) {
	var main = Object.create(null), n = null;   /* no inherited keys: a network called "toString" is a name like any other */
	(nets || []).concat(also || []).forEach(function (x) { if (x[2] === 1) main[x[1]] = 1; });
	(nets || []).forEach(function (x) { if (x[0] === ifn) n = x; });
	return n && n[1] && !main[n[1]] ? String(n[1]) : '';
}
/* a Wi-Fi device's band; a multi-link device's (MLO), all it has a link on: "MLO 6+5 GHz" */
function bandsOf(dv) { return dv.bands && dv.bands.length > 1 ? 'MLO ' + dv.bands.join('+') + ' GHz' : bandName(dv.band); }
function bandName(b) { return b === '2.4' ? '2.4 GHz' : (b === '6' ? '6 GHz' : (b === '5' ? '5 GHz' : 'Wi-Fi')); }
/* A port's name as printed on the router: from the firmware's own map when it has one (plab), else by its place in the router's
   list. Ports that share one interface (the RT-AX88U's LAN 5-8) are named by the one that is up, or as a range. */
function portLabel(d, ifn) {
	var lk = linkOf(d, ifn), sp = lk.speed, pl = d.plab || {}, n = pl[ifn];
	if (n && n.indexOf('+') > 0) return 'LAN ' + n;   /* a bond: its ports, whatever their speed together */
	/* a link from the firmware's port map: its numbers (the speed is its fastest port's, LAN 3 at 2.5 Gb/s among LAN 2-4) */
	if (lk.upl) return 'LAN ' + (lk.upl.indexOf(',') < 0 ? lk.upl : (n ? n.replace('-', '–') : lk.upl));
	if (sp >= 2500) return (sp >= 10000 ? '10G' : (sp / 1000) + 'G') + ' port';
	if (n) return 'LAN ' + n.replace('-', '–');
	return 'LAN ' + ((d.ports || []).indexOf(ifn) + 1);
}
function linkOf(d, ifn) {
	var l = (d.links || []).filter(function (x) { return x[0] === ifn; })[0];
	return { up: l ? l[1] === 1 : false, speed: l && l[2] > 0 ? l[2] : 0, upl: l && /^[0-9]{1,2}(,[0-9]{1,2}){0,7}$/.test(String(l[3])) ? String(l[3]) : '' };
}
/* Addresses and interface names become ids, and ids go into the scene's markup as attributes: anything
   that is not exactly a MAC address or an interface name is dropped here, wherever it came from. */
var MAC_RE = /^[0-9A-F]{2}(:[0-9A-F]{2}){5}$/, IF_RE = /^[A-Za-z0-9_.-]{1,16}$/;
function isMac(m) { return typeof m === 'string' && MAC_RE.test(m); }
/* an interface name; never one every JavaScript object has (__proto__, constructor, toString): names are keys in plain
   objects, and a node could send one */
function isIf(i) { return typeof i === 'string' && IF_RE.test(i) && !(i in Object.prototype); }
/* the firmware's port numbers: "1", or "5-8" for an interface several ports share */
function plab(o) {
	var r = Object.create(null);
	/* "1", "5-8" (several ports behind one interface), "1+2" (a bond) */
	if (o && typeof o === 'object') Object.keys(o).forEach(function (k) { if (isIf(k) && /^[0-9]{1,2}(-[0-9]{1,2}|(\+[0-9]{1,2}){1,7})?$/.test(String(o[k]))) r[k] = String(o[k]); });
	return r;
}
function cleanSample(d) {
	var rows = function (a) { return (Array.isArray(a) ? a : []).filter(function (r) { return Array.isArray(r) && isMac(r[2]) && isIf(r[0]); }); };
	return { router: d.router || {}, ms: d.ms, interval: d.interval, epoch: +d.epoch || 0, up: d.up, wan: isIf(d.wan) ? d.wan : '', wan2: isIf(d.wan2) ? d.wan2 : '',
		own: (Array.isArray(d.own) ? d.own : []).filter(isMac), ports: (Array.isArray(d.ports) ? d.ports : []).filter(isIf),
		links: (Array.isArray(d.links) ? d.links : []).filter(function (l) { return Array.isArray(l) && isIf(l[0]); }),
		ifs: (Array.isArray(d.ifs) ? d.ifs : []).filter(function (r) { return Array.isArray(r) && isIf(r[0]); }),
		macs: (Array.isArray(d.macs) ? d.macs : []).filter(function (pm) { return Array.isArray(pm) && isIf(pm[0]) && isMac(pm[1]); }),
		sta: rows(d.sta), plab: plab(d.plab),
		/* the Wi-Fi networks' names: plain text (escaped wherever shown), at most 64 characters, as a router's SSID is */
		nets: (Array.isArray(d.nets) ? d.nets : []).filter(function (x) { return Array.isArray(x) && isIf(x[0]) && typeof x[1] === 'string'; })
			.map(function (x) { return [x[0], x[1].slice(0, 64), x[2] === 1 ? 1 : 0]; }),
		nodes: (Array.isArray(d.nodes) ? d.nodes : []).filter(function (n) { return n && isMac(n.mac); }).map(function (n) {
			var arr = function (a, ok, max) { return (Array.isArray(a) ? a : []).filter(function (r) { return Array.isArray(r) && ok(r); }).slice(0, max); };
			return { mac: n.mac, ip: n.ip, model: String(n.model || ''), alias: String(n.alias || ''), state: n.state, up: n.up, c: rows(n.c), sta: String(n.sta || '').split(/\s+/).filter(isMac).join(' '),
				u: arr(n.u, function (r) { return isIf(r[0]) && /^[0-9]{1,20}$/.test(r[1]) && /^[0-9]{1,20}$/.test(r[2]); }, 8),
				/* its wired ports [ifname, carrier, Mb/s, rx, tx], the addresses on them, and the networks on its Wi-Fi interfaces */
				w: arr(n.w, function (r) { return isIf(r[0]) && (r[1] === 0 || r[1] === 1) && typeof r[2] === 'number' && r[2] >= 0 && /^[0-9]{1,20}$/.test(r[3]) && /^[0-9]{1,20}$/.test(r[4]); }, 8),
				m: arr(n.m, function (r) { return isIf(r[0]) && isMac(r[1]); }, 128),
				n: arr(n.n, function (r) { return isIf(r[0]) && typeof r[1] === 'string'; }, 16).map(function (x) { return [x[0], x[1].slice(0, 64), x[2] === 1 ? 1 : 0]; }),
				/* the addresses its bridges learned on its Wi-Fi: its devices, asleep ones too */
				a: (Array.isArray(n.a) ? n.a : []).filter(isMac).slice(0, 128) };
		}) };
}
function rtName(net) { return net.router.name || net.router.model || 'Router'; }   /* its AiMesh location, else its model */
function buildNet(d) {
	d = cleanSample(d);
	var t = parseFloat(d.up), own = {}, bh = {}, net = { router: {}, nodes: [], devs: [], hubs: [], byId: {}, ms: d.ms, interval: d.interval, epoch: d.epoch };
	/* the router: named by its AiMesh location when one is set (the AiMesh page), as the nodes are; its model is in the details */
	for (var rk in d.router) if (Object.prototype.hasOwnProperty.call(d.router, rk)) net.router[rk] = d.router[rk];
	net.router.name = String(d.router.alias || '').replace(/[\u0000-\u001f]/g, '').trim().slice(0, 40) || d.router.model || 'Router';
	(d.own || []).forEach(function (m) { own[m] = 1; });
	var ifs = {};
	(d.ifs || []).forEach(function (r) { ifs[r[0]] = r; });
	/* internet */
	var w = ifs[d.wan], w2 = d.wan2 && ifs[d.wan2];
	net.wan = w ? measure('wan', t, w[1], w[2]) : zeroRate();
	net.wanIf = d.wan; net.wanSpeed = linkOf(d, d.wan).speed;
	/* Dual WAN: the internet is both WANs together (the second one isn't local traffic); each is kept for the readout */
	if (w2) {
		var r2 = measure('wan2', t, w2[1], w2[2]), r1 = net.wan;
		net.wans = [{ ifn: d.wan, r: r1, speed: net.wanSpeed }, { ifn: d.wan2, r: r2, speed: linkOf(d, d.wan2).speed }];
		net.wan = { dn: r1.dn + r2.dn, up: r1.up + r2.up, sdn: r1.sdn + r2.sdn, sup: r1.sup + r2.sup, ok: r1.ok || r2.ok };
	}
	/* AiMesh nodes and the addresses they use to reach the router */
	(d.nodes || []).forEach(function (n, i) {
		var node = { id: 'node:' + n.mac, mac: n.mac, ip: n.ip, model: n.model || 'AiMesh node', alias: n.alias || '', state: n.state, nup: n.up,
			rows: n.c || [], up: n.u || [], ports: n.w || [], pmacs: n.m || [], nets: n.n || [], wmacs: n.a || [],
			sta: String(n.sta || '').split(/\s+/).filter(Boolean), bh: zeroRate(), bhRows: [], devs: [], idx: i };
		node.name = node.alias || node.model;
		node.sta.forEach(function (m) { bh[m] = node; });
		net.nodes.push(node);
	});
	/* A row whose own address the driver names (mldRow) is that device. Else, only a Wi-Fi 7 row's address can be a link address
	   (mldOf), and it isn't taken for: a station on a radio as itself, a node or its backhaul station, or a device on a cable (a node's port, a router port), where the device's own address was learned.
	   A port with a node behind it is the exception for a node's own Wi-Fi devices, whose own addresses are learned there too:
	   on a router port, or on a node's port another node is behind (a node wired behind a node). A station on the router's own
	   radios has its own address learned on those radios, never on a port: there, every port's addresses count. */
	var notMld = Object.create(null), notMldR = Object.create(null), viaNode = Object.create(null);
	var isNodeAddr = function (m, but) { return net.nodes.some(function (o) { return o !== but && (m === o.mac || o.sta.indexOf(m) >= 0); }); };
	var link7 = function (r, lk, router) { return mldRow(r) || (r[10] === 'be' ? mldOf(lk, router ? notMldR : notMld) : lk); };
	(d.sta || []).forEach(function (r) { notMld[r[2]] = 1; notMld[mldRow(r) || r[2]] = 1; });
	net.nodes.forEach(function (n) {
		var toNode = {};
		notMld[n.mac] = 1; n.sta.forEach(function (m) { notMld[m] = 1; });
		n.rows.forEach(function (r) { notMld[r[2]] = 1; notMld[mldRow(r) || r[2]] = 1; });
		n.pmacs.forEach(function (pm) { if (isNodeAddr(pm[1], n)) toNode[pm[0]] = 1; });
		n.pmacs.forEach(function (pm) { if (!toNode[pm[0]]) notMld[pm[1]] = 1; });
	});
	(d.macs || []).forEach(function (pm) { if (isNodeAddr(pm[1])) viaNode[pm[0]] = 1; });
	(d.macs || []).forEach(function (pm) { if (!viaNode[pm[0]]) notMld[pm[1]] = 1; });
	Object.keys(notMld).forEach(function (m) { notMldR[m] = 1; });
	(d.macs || []).forEach(function (pm) { notMldR[pm[1]] = 1; });
	/* the router's own Wi-Fi clients, and the nodes' backhaul stations */
	var seen = {};
	(d.sta || []).forEach(function (r) {
		var lk = r[2], mac = mldRow(r) || lk;   /* (a node's backhaul can be multi-link too) */
		if (bh[mac]) { bh[mac].bhRows.push({ r: r, s: measure('b:' + lk, t, r[3], r[4]) }); return; }
		if (own[mac]) return;
		mac = link7(r, lk, true);   /* a Wi-Fi 7 device's link address: the device's own address (its counters stay the link's) */
		var s = measure('r:' + lk, t, r[3], r[4]);
		var x = { ap: 'router', ifn: r[0], band: r[1], mac: mac, lmac: lk !== mac ? lk : '', rssi: r[5], phy: r[6], phyUp: r[7], conn: r[8], idle: r[9], std: r[10], nss: r[11], bw: r[12], s: s, st: 'ok' };
		seen[mac] = seen[mac] ? bothLinks(seen[mac], x) : x;
	});
	var pbm = {};   /* a router port's rate, measured once a sample however many nodes are behind it */
	var portRate = function (p) { var pr = ifs[p]; return pbm[p] || (pbm[p] = pr ? measure('pb:' + p, t, pr[2], pr[1]) : zeroRate()); };
	net.nodes.forEach(function (node) {
		var b = zeroRate(), best = null;
		var busiest = null;
		node.bhRows.forEach(function (x) {
			b.dn += x.s.dn; b.up += x.s.up; b.sdn += x.s.sdn; b.sup += x.s.sup; b.ok = b.ok || x.s.ok;
			if (!busiest || x.s.sdn + x.s.sup > busiest.s.sdn + busiest.s.sup) busiest = x;
			if (x.r[1] !== '2.4' && (!best || linkRate(x) > linkRate(best))) best = x;   /* the fastest link that isn't 2.4 GHz */
		});
		node.bh = b; node.online = node.bhRows.length > 0;
		/* A node has a link on each band it can use; the one that counts is the one carrying its traffic, or, while the node is
		   quiet, its fastest one that isn't 2.4 GHz (the band AiMesh keeps for when the others fail). */
		best = busiest && busiest.s.sdn + busiest.s.sup > 1 ? busiest : (best || busiest);
		if (best) { node.bhBand = best.r[1]; node.bhRssi = best.r[5]; node.bhPhy = linkRate(best) || null; }
		node.bhWeak = !!best && linkWeak(best);
		/* a node on a wired backhaul: its address on a LAN port. Several nodes can be behind one port (a switch, or one node wired
		   behind another): the port counts them all together, so a node that is read uses its own count (below) */
		(d.macs || []).forEach(function (pm) {
			if (pm[1] === node.mac || node.sta.indexOf(pm[1]) >= 0) {
				var pr = ifs[pm[0]];
				if (pr) { node.bh = portRate(pm[0]); node.online = true; node.wiredPort = pm[0]; }
			}
		});
		if (!node.online && node.state === 'ok') node.online = true;   /* read, but not on the router: wired behind another node */
		/* its clients, counted on the node itself */
		var nt = parseFloat(node.nup);
		/* and its backhaul, counted on the node too, in the same round as its clients (its uplink's own counters: bytes in are
		   what the router sent it). The router counts the backhaul every sample and the node its clients once a round, which
		   reaches the page a round later: a download that just started showed in the backhaul seconds before in its devices.
		   Counted together, the node's backhaul and its devices add up. */
		if (node.state === 'ok' && node.up.length) {
			var ud = 0, uu = 0;
			node.up.forEach(function (r) { ud += +r[1]; uu += +r[2]; });
			var nb = measure('nu:' + node.mac, nt, ud, uu), rb = node.bh;
			if (node.bhRows.length && !node.wiredPort) {   /* on a Wi-Fi backhaul (an unused uplink radio reads 0) */
				/* A check against the router's count: if the node's stays at nothing while the router counts over 1 Mb/s on this
				   backhaul for three of the node's rounds in a row, the node isn't counting its real uplink, and the router's count is
				   used. Rounds, not samples: a node slower than the page sends its figures a round later, which the check must allow. */
				A.nuBad = A.nuBad || {}; A.nuAt = A.nuAt || {};
				if (A.nuAt[node.mac] !== nt) {
					A.nuAt[node.mac] = nt;
					A.nuBad[node.mac] = nb.ok && nb.sdn + nb.sup < 0.05 && rb.sdn + rb.sup > 1 ? (A.nuBad[node.mac] || 0) + 1 : 0;
				}
				if (nb.ok && A.nuBad[node.mac] < 3) { node.bh = nb; node.bhOwn = true; }
			} else if (nb.ok) { node.bh = nb; node.bhOwn = true; }   /* wired: the port it learned the router's address on */
		}
		if (node.state === 'ok') {
			node.rows.forEach(function (r) {
				var lk = r[2], mac = mldRow(r) || lk;
				if (own[mac] || bh[mac] || mac === node.mac) return;
				mac = link7(r, lk);
				var s = measure('n:' + node.mac + ':' + lk, nt, r[3], r[4]);
				var cand = { ap: node.mac, node: node, ifn: r[0], band: r[1], mac: mac, lmac: lk !== mac ? lk : '', rssi: r[5], phy: r[6], phyUp: r[7], conn: r[8], idle: r[9], std: r[10], nss: r[11], bw: r[12], s: s, st: 'ok' };
				var o = seen[mac];   /* roaming: the newer association wins; another link of the same device on this node: one device */
				if (o && o.ap === node.mac && (o.lmac || cand.lmac)) seen[mac] = bothLinks(o, cand);
				else if (!o || (+cand.conn < +o.conn)) seen[mac] = cand;
			});
		} else if (A.names && A.names.cl[node.mac]) {   /* not readable: list its clients without numbers */
			var cl = A.names.cl[node.mac];
			[['2G', '2.4'], ['5G', '5'], ['5G1', '5'], ['6G', '6']].forEach(function (bk) {
				Object.keys(cl[bk[0]] || {}).forEach(function (k) {
					var m = k.toUpperCase();
					if (!isMac(m) || seen[m] || own[m] || bh[m]) return;
					seen[m] = { ap: node.mac, node: node, band: bk[1], mac: m, rssi: +((cl[bk[0]][k] || {}).rssi) || null, phy: null, s: zeroRate(), st: node.online ? 'nodata' : 'off' };
				});
			});
		}
	});
	/* A node behind another (b.via): wired to one of its ports, or a Wi-Fi client of its radios. The node in front passes b's
	   traffic on, so that link's figures, counted on the node in front in its round, come out of its own count; and they are
	   b's backhaul when b has no count of its own (it isn't read, or doesn't count its uplink) and isn't on a router port. A node
	   behind a Wi-Fi node is on none of the router's ports or radios: it is online when the node in front sees it. */
	var nodeOf = function (m) { return net.nodes.filter(function (n) { return n.mac === m || n.sta.indexOf(m) >= 0; })[0] || null; };
	net.nodes.forEach(function (a) {
		if (a.state !== 'ok') return;
		var nt = parseFloat(a.nup), out = zeroRate(), any = false;
		var behind = function (b, s, wired, r) {
			out.dn += s.dn; out.up += s.up; out.sdn += s.sdn; out.sup += s.sup; any = true;
			b.via = a; b.viaWired = wired;
			if (b.bhOwn || b.wiredPort) return;
			b.bh = s; b.online = true;
			if (r) { b.bhBand = r[1]; b.bhRssi = r[5]; b.bhPhy = linkRate({ r: r }) || null; b.bhWeak = linkWeak({ r: r, s: s }); }
		};
		a.ports.forEach(function (r) {
			var b = null;
			a.pmacs.forEach(function (pm) { var x = pm[0] === r[0] && !b && nodeOf(pm[1]); if (x && x !== a) b = x; });
			if (b) behind(b, measure('nd:' + a.mac + ':' + r[0], nt, r[4], r[3]), true, null);
		});
		a.rows.forEach(function (r) {
			var b = bh[mldRow(r) || r[2]];
			if (b && b !== a) behind(b, measure('nb:' + a.mac + ':' + r[2], nt, r[3], r[4]), false, r);
		});
		if (any) a.bh = { dn: Math.max(0, a.bh.dn - out.dn), up: Math.max(0, a.bh.up - out.up), sdn: Math.max(0, a.bh.sdn - out.sdn), sup: Math.max(0, a.bh.sup - out.sup), ok: a.bh.ok };
	});
	/* nodes behind one router port: each node that is read has its own count; one that isn't gets what the port carries beyond
	   theirs (two or more such nodes behind one port can't be told apart, and each shows that rest) */
	var byPort = {};
	net.nodes.forEach(function (n) { if (n.wiredPort) (byPort[n.wiredPort] = byPort[n.wiredPort] || []).push(n); });
	Object.keys(byPort).forEach(function (p) {
		var ns = byPort[p], pr = portRate(p), rest = { dn: pr.dn, up: pr.up, sdn: pr.sdn, sup: pr.sup, ok: pr.ok };
		if (ns.length < 2) return;
		ns.forEach(function (n) { if (n.bhOwn) { rest.dn -= n.bh.dn; rest.up -= n.bh.up; rest.sdn -= n.bh.sdn; rest.sup -= n.bh.sup; } });
		['dn', 'up', 'sdn', 'sup'].forEach(function (k) { rest[k] = Math.max(0, rest[k]); });
		ns.forEach(function (n) { if (!n.bhOwn) n.bh = { dn: rest.dn, up: rest.up, sdn: rest.sdn, sup: rest.sup, ok: rest.ok }; });
	});
	/* a node found online only now (behind another): its clients from the AiMesh list aren't offline, just not reported */
	Object.keys(seen).forEach(function (m) { var x = seen[m]; if (x.st === 'off' && x.node && x.node.online) x.st = 'nodata'; });
	/* wired: what the bridge has learned on each port. A port has one counter, so it is one device: the device on it, or the
	   switch it leads to, with the port's figures. A switch also lists the devices behind it (sw.behind): each is named and
	   can be picked like any device, but has no figures of its own (st 'shared'), and isn't drawn or counted again. */
	var wiredDev = function (dev, list, where) {   /* where: what the name says it's on (the port's label, or a node's name) */
		if (list.length === 1) { dev.id = list[0]; dev.mac = list[0]; }
		else {
			dev.count = list.length; dev.kind = list.length > 1 ? 'switch' : 'generic'; dev.name = (list.length > 1 ? 'Switch on ' : 'Device on ') + (where || dev.portLabel);
			if (list.length > 1) dev.behind = list.map(function (m) {
				return { id: m, mac: m, link: 'wired', port: dev.port, portLabel: dev.portLabel, speed: dev.speed, ap: dev.ap, node: dev.node || null, sw: dev, s: zeroRate(), st: 'shared' };
			});
		}
		net.devs.push(dev);
	};
	/* addresses known to be at a node (its own, the devices on its ports, a node behind it): the router learns them all on the
	   port the node is behind, and they are the node's, not that port's. And on a port a node is behind, what its bridges learned
	   on its Wi-Fi, not only who is on it now: a battery sensor asleep between readings is on no node's list then, while the
	   router still has its address on that port for minutes, and it showed as a device on a switch there. Only there: a device
	   that went from a node's Wi-Fi to a cable elsewhere shows on its new port at once. */
	var atNode = {}, onWifi = {};
	net.nodes.forEach(function (n) { atNode[n.mac] = 1; n.sta.forEach(function (m) { atNode[m] = 1; }); n.pmacs.forEach(function (pm) { atNode[pm[1]] = 1; }); n.wmacs.forEach(function (m) { onWifi[m] = 1; }); });
	var onPort = {};
	(d.macs || []).forEach(function (pm) {
		if (seen[pm[1]] || own[pm[1]] || bh[pm[1]] || atNode[pm[1]] || (onWifi[pm[1]] && byPort[pm[0]])) return;
		(onPort[pm[0]] = onPort[pm[0]] || []).push(pm[1]);
	});
	var holdNow = {};
	(d.ports || []).forEach(function (p) {
		var lk = linkOf(d, p), list = onPort[p] || [], pr = ifs[p], ns = byPort[p] || [];
		if (!lk.up) return;
		if (ns.length) {
			/* A port a node is behind: what else is there (on a switch with the node: a PC, a NAS) shows as on that port, with what
			   the port carries beyond the nodes, when each counts its own. Else its traffic is in the node's figure, and isn't
			   known apart (a node that isn't read can't say which of its port's addresses are its own: those show here too). */
			/* A switch the nodes are on, drawn between the router and them (their cables go through it): only where it is sure
			   to be there. Two or more things on the port (nodes, or a node and other devices) are on a switch, unless one node
			   is wired behind another (router, node, node: the router learns both on the port too). Which are is known only from
			   the nodes themselves, read over SSH: with a node that isn't read, the port is shown as before. Once sure, a port
			   stays so while the same nodes are on it and none has lost access (its key): a node that is busy, or not answering
			   for a while, doesn't make the switch come and go. On the map its cable carries the port's traffic, all of it. */
			var front = ns.filter(function (n) { return !(n.via && ns.indexOf(n.via) >= 0); });
			var read = ns.every(function (n) { return n.state === 'ok'; }), nkey = ns.map(function (n) { return n.mac; }).sort().join(' '), was = (A.hubHold || {})[p];
			var held = !read && was && was.key === nkey && ns.every(function (n) { return n.state === 'ok' || HUB_HOLD[n.state]; });
			if (held) front = ns.filter(function (n) { return was.front.indexOf(n.mac) >= 0; });
			var sure = (read || held) && front.length + (list.length ? 1 : 0) >= 2;
			if (sure) holdNow[p] = { key: nkey, front: front.map(function (n) { return n.mac; }) };
			var all = ns.every(function (n) { return n.bhOwn; }), pt = portRate(p), s = zeroRate(), sw = null;
			if (list.length) {
				if (all) ['dn', 'up', 'sdn', 'sup'].forEach(function (k) { s[k] = Math.max(0, pt[k] - ns.reduce(function (a, n) { return a + n.bh[k]; }, 0)); });
				s.ok = all && pt.ok;
				sw = { id: 'port:' + p, link: 'wired', port: p, portLabel: portLabel(d, p), speed: lk.speed, s: s, st: all ? 'ok' : 'nodata', ap: 'router', beside: ns };
				wiredDev(sw, list);
			}
			if (sure) {
				var pr2 = { dn: pt.dn, up: pt.up, sdn: pt.sdn, sup: pt.sup, ok: pt.ok }, one = sw && !sw.behind ? sw : null;
				/* the devices on the port listed by a switch of their own: that one is it. Else (only nodes, or one device, which
				   keeps its own name and figure) a switch of its own, which the map draws and nothing else lists */
				if (!sw || one) {
					sw = { id: 'port:' + p, link: 'wired', port: p, portLabel: portLabel(d, p), speed: lk.speed, s: pr2, st: 'ok', ap: 'router', beside: ns,
						kind: 'switch', name: 'Switch on ' + portLabel(d, p), hubOnly: true, count: 0, with: one };
					sw.dn = pr2.dn; sw.up = pr2.up; sw.sdn = pr2.sdn; sw.sup = pr2.sup;
					net.byId[sw.id] = sw;
				}
				sw.hub = { nodes: front, s: pr2 };
				net.hubs.push(sw);
			}
			return;
		}
		var s2 = pr ? measure('p:' + p, t, pr[2], pr[1]) : smooth('p:' + p, null);
		wiredDev({ id: 'port:' + p, link: 'wired', port: p, portLabel: portLabel(d, p), speed: lk.speed, s: s2, st: 'ok', ap: 'router' }, list);
	});
	A.hubHold = holdNow;
	/* a node's wired ports, read on the node as the router reads its own (its uplink to the router is left out there). A port
	   with an address known elsewhere (the router's, a node's, a Wi-Fi device's) leads back into the network, not to a device of
	   this node's: it is left out too, whole. Its devices are the node's, counted in its backhaul like its Wi-Fi ones. */
	net.nodes.forEach(function (node) {
		if (node.state !== 'ok' || !node.ports.length) return;
		var nt = parseFloat(node.nup), on = {}, back = {};
		node.pmacs.forEach(function (pm) {
			var m = pm[1];
			if (own[m] || bh[m] || seen[m] || net.nodes.some(function (n) { return n.mac === m; })) { back[pm[0]] = 1; return; }
			(on[pm[0]] = on[pm[0]] || []).push(m);
		});
		node.ports.forEach(function (r) {
			if (r[1] !== 1 || back[r[0]]) return;
			wiredDev({ id: 'port:' + node.mac + ':' + r[0], link: 'wired', port: r[0], portLabel: node.name + ' LAN', speed: r[2],
				s: measure('nw:' + node.mac + ':' + r[0], nt, r[4], r[3]), st: 'ok', ap: node.mac, node: node }, on[r[0]] || [], node.name);
		});
	});
	Object.keys(seen).forEach(function (mac) {
		var x = seen[mac];
		net.devs.push({ id: mac, mac: mac, link: 'wifi', ap: x.ap, node: x.node || null, ifn: x.ifn, band: x.band,
			net: x.ap === 'router' ? netName(d.nets, x.ifn) : (x.node && x.ifn ? netName(x.node.nets, x.ifn, d.nets) : ''),
			rssi: x.rssi, phy: x.phy, phyUp: x.phyUp, conn: x.conn, idle: x.idle, std: x.std, nss: x.nss, bw: x.bw, s: x.s, st: x.st, lmac: x.lmac || '', links: x.links || 1, bands: x.bands || null });
	});
	/* private addresses that took over a named device's host name (section 7): worked out again only when
	   the names or the set of connected addresses change */
	var online = {}, all = net.devs.slice();
	net.devs.forEach(function (dv) { if (dv.behind) all = all.concat(dv.behind); });   /* and the devices behind each switch */
	all.forEach(function (dv) { if (dv.mac) online[dv.mac] = 1; });
	var akey = (A.namesAt || 0) + ':' + Object.keys(online).sort().join(',');
	if (akey !== A.aliasKey) { A.aliasKey = akey; A.aliases = A.names ? buildAliases(A.names, online) : {}; }
	all.forEach(function (dv) {
		var al = dv.mac && A.aliases && A.aliases[dv.mac];
		if (al) dv.alias = al;
		if (!dv.name) { var ni = nameInfo(dv.mac, al); dv.name = ni.name; dv.nameSrc = ni.src; }
		if (!dv.kind) { dv.why = classify(dv.mac, dv.nameSrc === 'tail' ? '' : dv.name, dv.link, al); dv.kind = dv.why.kind; }
		if (dv.nameSrc === 'tail' && dv.kind !== 'generic') dv.name = KIND_LABEL[dv.kind] + ' …' + dv.mac.slice(-5);
		dv.dn = dv.s.dn; dv.up = dv.s.up; dv.sdn = dv.s.sdn; dv.sup = dv.s.sup;
		net.byId[dv.id] = dv;
		if (dv.node && !dv.sw) dv.node.devs.push(dv);
	});
	/* A managed switch has an address of its own, which the router learns on the port with the devices behind it. That one is the
	   switch itself, not a device behind it: the switch takes its name and details (renaming it renames the switch), and lists
	   only the others. Picking it from anywhere picks the switch. Only one whose name says "switch" (yours, or the one it gives
	   itself), not its maker's: the type the router detected can be wrong (it called a TV tuner a router), and so can an icon in the
	   router's client list. That list has no switch icon, only a router's and a repeater's, the ones the router hands out itself to
	   what it can't place, and saving a nickname there keeps the icon the router showed then. A switch's model name (GS724T) may be
	   any of several switches chained on the port.
	   Two or more whose names say so: switches chained on the port, and the router learns them all there, so which one is on the
	   port can't be told. The port's switch is named after them all (teg-switch01 + tpe-switch02, in name order, so it doesn't
	   change from sample to sample), and they stay in its list, each with its details. */
	net.devs.forEach(function (dv) {
		var me = dv.behind ? dv.behind.filter(function (b) { return b.kind === 'switch' && (b.nameSrc === 'nick' || b.nameSrc === 'alias' || b.nameSrc === 'device') && /switch/i.test(b.name); }) : [];
		if (me.length > 1) {
			var nm = me.slice().sort(byName).map(function (b) { return b.name; });
			dv.name = nm.slice(0, 2).join(' + ') + (nm.length > 2 ? ' + ' + (nm.length - 2) + ' more' : '');
			return;
		}
		if (me.length !== 1) return;
		me = me[0];
		dv.self = me; dv.behind = dv.behind.filter(function (b) { return b !== me; }); dv.count = dv.behind.length;
		dv.mac = me.mac; dv.alias = me.alias; dv.why = me.why;
		if (me.nameSrc !== 'tail') { dv.name = me.name; dv.nameSrc = me.nameSrc; }   /* a name of its own, not "Network device …12:34" */
		net.byId[me.id] = dv;
	});
	net.devs.forEach(function (dv) { if (dv.behind) dv.behind.sort(byName); });
	/* totals: everything the router delivered = its own clients + the nodes' backhaul, a router port with nodes behind it once
	   (the port's own count: its nodes, and anything on a switch with them) */
	var tot = zeroRate(), add = function (r) { tot.dn += r.dn; tot.up += r.up; tot.sdn += r.sdn; tot.sup += r.sup; };
	net.devs.forEach(function (dv) { if (!dv.node && !dv.beside && dv.st === 'ok') add(dv); });
	Object.keys(byPort).forEach(function (p) { add(portRate(p)); });
	net.nodes.forEach(function (n) {
		if (!n.wiredPort) add(n.bh);
		/* A link near the line goes weak and back from one sample to the next: the warning changes only once the other reading
		   has held for 10 s (on the router's clock). The first reading with the link's traffic measured shows at once. */
		var raw = n.online && !n.wiredPort && !n.viaWired && !!n.bhWeak, wh = A.weakHold = A.weakHold || {}, h = wh[n.mac];
		if (!h && n.bh.ok) h = wh[n.mac] = { on: raw, raw: raw, since: t };
		if (h) {
			if (raw !== h.raw) { h.raw = raw; h.since = t; }
			if (h.raw !== h.on && t - h.since >= 10) h.on = h.raw;
			if (!n.online) h.on = h.raw = false;
		}
		n.weak = h ? h.on : raw;
		n.devs.sort(byName);
		if (n.state === 'ok') {   /* what the node's clients add up to, vs the backhaul */
			n.sum = n.devs.reduce(function (a, dv) { return a + dv.dn + dv.up; }, 0);
		}
	});
	net.total = tot;
	net.local = { dn: Math.max(0, Math.min(tot.dn - net.wan.dn, tot.dn)), up: Math.max(0, Math.min(tot.up - net.wan.up, tot.up)),
		sdn: Math.max(0, tot.sdn - net.wan.sdn), sup: Math.max(0, tot.sup - net.wan.sup) };
	net.clients = net.devs.filter(function (dv) { return dv.st !== 'off'; }).reduce(function (a, dv) { return a + (dv.behind ? dv.count + (dv.self ? 1 : 0) : 1); }, 0);
	net.byId.wan = { id: 'wan' }; net.byId.router = { id: 'router' };
	net.nodes.forEach(function (n) { net.byId[n.id] = n; });
	return net;
}
function byName(a, b) { return a.name.toLowerCase() < b.name.toLowerCase() ? -1 : (a.name.toLowerCase() > b.name.toLowerCase() ? 1 : 0); }
function busy(x) { return (x.sdn || 0) + (x.sup || 0); }

/* ---------------------------------------------------------------- one sample arrived */
function onSample(d) {
	var nowMs = Date.now();
	/* The router paused sampling to leave itself alone: it was busy or low on memory (arteria.sh's guard). The page says
	   why and keeps asking, less often; the router starts again after 2 minutes if it's better. */
	if (d && d.v === 1 && d.paused) {
		var was = A.halt && A.halt.paused;
		A.halt = { paused: d.paused, load: d.load, cpus: d.cpus, mem: d.mem };   /* the latest reason and figures */
		if (!was) heartbeat();
		setLive(); render(); return;
	}
	/* sampling again after a pause: the minute before giving up (and before trying the classic form) starts now */
	if (A.halt && A.halt.paused && d && d.v === 1) { A.halt = null; A.started = nowMs; heartbeat(); }
	if (d && d.v === 1 && (d.seq !== A.seq || d.up !== A.up)) {
		var first = A.seq === null;
		A.seq = d.seq; A.up = d.up;
		if (d.interval > 0) A.interval = d.interval;
		A.net = buildNet(d);
		if (!first) {
			if (!A.fresh) loadNames();   /* live now: the router wrote the names with its first sample */
			A.fresh = nowMs; A.gotAny = true; if (A.halt) { A.halt = null; heartbeat(); }   /* samples again after giving up */
		}
		var w = A.net.wan;
		A.hist.push({ dn: w.dn, up: w.up });
		if (A.hist.length > Math.round(120 / A.interval)) A.hist.shift();
	}
	/* the router hasn't answered the first requests: try the classic form once */
	if (!A.fresh && !A.useForm && nowMs - A.started > 12000) { A.useForm = true; poke('start_arteria'); }
	/* No sample for a minute: stop asking the router (each request runs a script there) and say what to check. The Live
	   button tries again. */
	if (!A.halt && nowMs - (A.fresh || A.started) > 60000) { A.halt = { gaveup: true }; clearTimeout(A.timers.hb); }
	setLive();
	render();
}
function stale() { return !A.fresh || Date.now() - A.fresh > (A.interval * 3 + 4) * 1000; }

/* ---------------------------------------------------------------- the isometric map */
/* G: everything the map and the flow need to know about size (section "geometry" below). The page's own
   view is geomSmall(), 728 × 518, and never moves; the expanded view swaps in geomBig() for the window. */
var CC = Math.cos(Math.PI / 6), G = null;
function P(X, Y, Z) { return [G.OX + (X - Y) * CC * G.U, G.OY + (X + Y) * 0.5 * G.U - (Z || 0) * G.U]; }
function px(v) { return n1(v * G.U / 24); }   /* a size in pixels that grows with the drawing */
function ptsS(ps) { return ps.map(function (p) { return n1(p[0]) + ',' + n1(p[1]); }).join(' '); }
function poly(ps, st) { return '<polygon points="' + ptsS(ps) + '" style="' + st + '"/>'; }
function pline(ps, st, dy) { return '<path d="M' + ps.map(function (p) { return n1(p[0]) + ' ' + n1(p[1] + (dy || 0)); }).join(' L') + '" style="' + st + '"/>'; }
function ellPts(o, c, r) { var rx = 1.2247 * r * G.U + 2, ry = 0.7071 * r * G.U + 2; o.pts.push([c[0] - rx, c[1] - ry], [c[0] + rx, c[1] - ry], [c[0] - rx, c[1] + ry], [c[0] + rx, c[1] + ry]); }   /* an ell()'s extent, in a drawing's outline: four corners, for hull() */
function ell(c, r, st, cls) { return '<ellipse cx="' + n1(c[0]) + '" cy="' + n1(c[1]) + '" rx="' + n1(1.2247 * r * G.U) + '" ry="' + n1(0.7071 * r * G.U) + '"' + (cls ? ' class="' + cls + '"' : '') + ' style="' + st + '"/>'; }
/* Four tones from one base colour: top, left (lit), right (shade), deep; plus edge and rim. Light comes from the upper left. */
function MAT(base, light) {
	var dark = '#0b1012';
	return { t: mix(base, light ? 0.34 : 0.2), l: base, r: mix(base, light ? 0.26 : 0.32, dark), d: mix(base, 0.6, dark), e: mix(base, light ? 0.5 : 0.74, dark),
		hi: 'rgba(255,255,255,' + (light ? '.85' : '.3') + ')', hi2: 'rgba(255,255,255,' + (light ? '.4' : '.12') + ')' };
}
var M_BODY = MAT('#48555b'), M_DARK = MAT('#2c363a'), M_BLACK = MAT('#1d2427'), M_WHITE = MAT('#d3dadc', true), M_ALU = MAT('#b4bdc1', true),
	M_METAL = MAT('#7d8b91'), M_WALL = MAT('#3b484e'), M_TABLE = MAT('#66757c'), M_PCB = MAT('#2f7a4c');

function Obj(id, cx, cy, top) { this.id = id; this.cx = cx; this.cy = cy; this.depth = cx + cy; this.svg = []; this.pts = []; this.anchor = P(cx, cy, top); this.shadow = []; this.target = P(cx, cy, top); }
Obj.prototype.box = function (X, Y, Z, dx, dy, dz, m, o) {
	o = o || {};
	var T = [P(X, Y, Z + dz), P(X + dx, Y, Z + dz), P(X + dx, Y + dy, Z + dz), P(X, Y + dy, Z + dz)];
	var L = [P(X, Y + dy, Z), P(X + dx, Y + dy, Z), P(X + dx, Y + dy, Z + dz), P(X, Y + dy, Z + dz)];
	var R = [P(X + dx, Y, Z), P(X + dx, Y + dy, Z), P(X + dx, Y + dy, Z + dz), P(X + dx, Y, Z + dz)];
	var st = ';stroke:' + m.e + ';stroke-width:.7;stroke-linejoin:round';
	this.svg.push(poly(L, 'fill:' + m.l + st), poly(R, 'fill:' + m.r + st), poly(T, 'fill:' + m.t + st));
	this.last = [X, Y, Z, dx, dy, dz];
	if (o.ao) { var a = Math.min(0.09, dz * 0.3) / dz; this.face('L', 0, 0, 1, a, 'fill:' + m.d + ';opacity:.55'); this.face('R', 0, 0, 1, a, 'fill:' + m.d + ';opacity:.55'); }
	if (o.rim !== false) {
		this.svg.push(pline([P(X, Y + dy, Z + dz), P(X + dx, Y + dy, Z + dz)], 'fill:none;stroke:' + m.hi + ';stroke-width:1;stroke-linecap:round'));
		this.svg.push(pline([P(X + dx, Y + dy, Z + dz), P(X + dx, Y, Z + dz)], 'fill:none;stroke:' + m.hi2 + ';stroke-width:1;stroke-linecap:round'));
		if (dz * G.U > 9) this.svg.push(pline([P(X + dx, Y + dy, Z + dz), P(X + dx, Y + dy, Z)], 'fill:none;stroke:' + m.hi2 + ';stroke-width:.8;stroke-linecap:round'));
	}
	if (o.track !== false) this.pts = this.pts.concat(T, L, R);
	if (o.shadow) { var h = Math.min(Z + dz, 1.7); this.shadow.push([X, Y, dx, dy, 0.45 * h + 0.1, -0.2 * h - 0.04]); }
	return this;
};
Obj.prototype.fp = function (w, u, v, b) {
	b = b || this.last;
	var X = b[0], Y = b[1], Z = b[2], dx = b[3], dy = b[4], dz = b[5];
	if (w === 'L') return P(X + u * dx, Y + dy, Z + v * dz);
	if (w === 'R') return P(X + dx, Y + u * dy, Z + v * dz);
	return P(X + u * dx, Y + v * dy, Z + dz);
};
Obj.prototype.face = function (w, u0, v0, u1, v1, st, b) { this.svg.push(poly([this.fp(w, u0, v0, b), this.fp(w, u1, v0, b), this.fp(w, u1, v1, b), this.fp(w, u0, v1, b)], st)); return this; };
Obj.prototype.line = function (w, u0, v0, u1, v1, c, sw, b) { this.svg.push(pline([this.fp(w, u0, v0, b), this.fp(w, u1, v1, b)], 'fill:none;stroke:' + c + ';stroke-width:' + (sw || 1.2) + ';stroke-linecap:round')); return this; };
Obj.prototype.led = function (w, u, v, c, dur, delay, r, b) {
	var p = this.fp(w, u, v, b); r = r || 1.5;
	this.svg.push('<circle cx="' + n1(p[0]) + '" cy="' + n1(p[1]) + '" r="' + n1(r * 2.1) + '" style="fill:' + c + ';opacity:.28"/>');
	this.svg.push('<circle cx="' + n1(p[0]) + '" cy="' + n1(p[1]) + '" r="' + n1(r) + '"' + (dur ? ' class="df-a df-led"' : '') + ' style="fill:' + c + (dur ? ';animation-duration:' + dur + 's;animation-delay:' + (delay || 0) + 's' : '') + '"/>');
	return this;
};
Obj.prototype.collar = function (X, Y, dx, dy) { this.box(X, Y, 0, dx, dy, 0.3, M_METAL, { track: false }); this.face('T', 0.2, 0.2, 0.8, 0.8, 'fill:#11181b'); return this; };
Obj.prototype.screen = function (w, grad, tiles) {
	this.face(w, 0.035, 0.07, 0.965, 0.93, 'fill:url(#' + grad + ')');
	if (tiles) {
		for (var i = 0; i < 4; i++) { var u = 0.09 + i * 0.21; this.face(w, u, 0.14, u + 0.17, 0.36, 'fill:#ffffff;opacity:.2'); }
		this.face(w, 0.09, 0.48, 0.52, 0.82, 'fill:#ffffff;opacity:.13');
	}
	var a = w === 'L' ? 0.035 : 0.4, b = w === 'L' ? 0.6 : 0.965;
	this.svg.push(poly([this.fp(w, a, 0.93), this.fp(w, b, 0.93), this.fp(w, w === 'L' ? a : b, 0.5)], 'fill:#ffffff;opacity:.09'));
	return this;
};
Obj.prototype.bbox = function () {
	var xs = this.pts.map(function (p) { return p[0]; }), ys = this.pts.map(function (p) { return p[1]; });
	return [Math.min.apply(null, xs), Math.min.apply(null, ys), Math.max.apply(null, xs), Math.max.apply(null, ys)];
};

/* A drawing's outline as a polygon around all its points (bbox() is the rectangle around them, mostly empty at its corners
   for anything drawn on the slant): what tells whether two drawings overlap. */
function hullOf(pts) {
	var p = pts.slice().sort(function (a, b) { return a[0] - b[0] || a[1] - b[1]; }), h = [], i, t;
	var turn = function (o, a, b) { return (a[0] - o[0]) * (b[1] - o[1]) - (a[1] - o[1]) * (b[0] - o[0]); };
	for (i = 0; i < p.length; i++) { while (h.length >= 2 && turn(h[h.length - 2], h[h.length - 1], p[i]) <= 0) h.pop(); h.push(p[i]); }
	for (i = p.length - 2, t = h.length + 1; i >= 0; i--) { while (h.length >= t && turn(h[h.length - 2], h[h.length - 1], p[i]) <= 0) h.pop(); h.push(p[i]); }
	h.pop();
	return h;
}
/* two outlines closer than gap pixels: there is no line between them with one wholly on each side, gap apart */
function hullsMeet(a, b, gap) {
	var apart = function (p, q) {
		for (var i = 0; i < p.length; i++) {
			var u = p[i], v = p[(i + 1) % p.length], nx = v[1] - u[1], ny = u[0] - v[0], n = Math.sqrt(nx * nx + ny * ny), far = -1e9, near = 1e9, j, d;
			if (!n) continue;
			for (j = 0; j < p.length; j++) { d = ((p[j][0] - u[0]) * nx + (p[j][1] - u[1]) * ny) / n; if (d > far) far = d; }
			for (j = 0; j < q.length; j++) { d = ((q[j][0] - u[0]) * nx + (q[j][1] - u[1]) * ny) / n; if (d < near) near = d; }
			if (near - far >= gap) return true;
		}
		return false;
	};
	return !apart(a, b) && !apart(b, a);
}
Obj.prototype.hull = function () { return hullOf(this.pts); };

/* The fixed parts: the internet terminal and the router. */
function objWan() {
	var wx = G.wx, wy = G.wy, o = new Obj('wan', wx, wy, 2.45);   /* in the floor's top corner */
	o.box(wx - 0.525, wy - 0.525, 0, 1.05, 1.05, 0.5, M_BODY, { ao: true, shadow: true });
	o.line('L', 0.15, 0.5, 0.85, 0.5, DN, 1.4);
	o.led('L', 0.5, 0.22, '#3ddc97', 1.9, 0, 1.3);
	o.box(wx - 0.345, wy - 0.345, 0.5, 0.69, 0.69, 0.16, M_DARK);
	var c0 = P(wx, wy, 0.66), g = P(wx, wy, 1.72);
	o.svg.push(ell(c0, 0.24, 'fill:' + DN), ell(c0, 0.24, 'fill:none;stroke:' + DN + ';stroke-width:1.4', 'df-a df-ripple'));
	o.svg.push(poly([[c0[0] - 6.5, c0[1]], [c0[0] + 6.5, c0[1]], [g[0] + 15, g[1] + 4], [g[0] - 15, g[1] + 4]], 'fill:url(#ar-beam)'));
	o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="25" style="fill:url(#ar-halo)"/>');
	o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="15" style="fill:url(#ar-globe);stroke:#bfe8ff;stroke-width:1.1"/>');
	o.svg.push('<path d="M' + n1(g[0] - 15) + ' ' + n1(g[1]) + ' h30 M' + n1(g[0] - 13) + ' ' + n1(g[1] - 7.5) + ' a15 6.5 0 0 0 26 0 M' + n1(g[0] - 13) + ' ' + n1(g[1] + 7.5) + ' a15 6.5 0 0 1 26 0" style="fill:none;stroke:rgba(225,245,255,.6);stroke-width:.9"/>');
	o.svg.push('<ellipse cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" rx="6.5" ry="15" style="fill:none;stroke:rgba(225,245,255,.6);stroke-width:.9"/>');
	o.pts.push([g[0] - 16, g[1] - 16], [g[0] + 16, g[1] - 16], [g[0] - 16, g[1] + 16], [g[0] + 16, g[1] + 16]);
	o.collar(wx + 0.525, wy - 0.175, 0.2, 0.35);   /* where its pipe leaves */
	return o;
}
function objRouter(model) {
	var f = formOf(model, 'router'), o;
	if (f.form !== 'router' && f.form !== 'gaming') {   /* a mesh unit as the main router: on the same base plate, so the cables still meet it */
		o = new Obj('router', 7.1, 7.1, HUB_TOP[f.form] + 0.1);
		o.box(5.42, 5.82, 0, 3.36, 2.56, 0.07, M_BLACK, { rim: false, shadow: true });
		hubBody(o, 'router', 7.1, f.form === 'plug' ? 6.6 : 7.1, f, ACC);
		routerCollars(o);
		return o;
	}
	o = new Obj('router', 7.1, 7.1, 2.0);
	o.box(5.42, 5.82, 0, 3.36, 2.56, 0.07, M_BLACK, { rim: false, shadow: true });
	o.box(5.5, 5.9, 0.07, 3.2, 2.4, 0.57, M_BODY, { ao: true, shadow: true });
	var body = o.last;
	o.face('T', 0.035, 0.05, 0.965, 0.95, 'fill:' + mix('#48555b', 0.27) + ';stroke:' + mix('#48555b', 0.05) + ';stroke-width:.7');
	[0.2, 0.31, 0.42, 0.53, 0.64].forEach(function (v) { o.line('T', 0.09, v, 0.5, v, '#2b3438', 1.5); o.line('T', 0.09, v + 0.035, 0.5, v + 0.035, 'rgba(255,255,255,.16)', 0.7); });
	o.face('T', 0.6, 0.22, 0.9, 0.62, 'fill:' + mix('#48555b', 0.12) + ';stroke:#2b3438;stroke-width:.6');
	o.line('T', 0.62, 0.9, 0.93, 0.9, ACC, 1.8);
	o.face('L', 0.5, 0.3, 0.95, 0.7, 'fill:#141b1e;stroke:#0d1214;stroke-width:.6');
	[['#3ddc97', 1.7], ['#3ddc97', 1.1], [DN, 0.7], [DN, 0.9], [ACC, 2.3]].forEach(function (c, i) { o.led('L', 0.56 + i * 0.082, 0.5, c[0], c[1], -0.3 * i, 1.3, body); });
	o.line('L', 0.06, 0.5, 0.4, 0.5, 'rgba(255,255,255,.14)', 0.8);
	for (var i = 0; i < 5; i++) { var u = 0.1 + i * 0.165; o.face('R', u, 0.26, u + 0.11, 0.68, 'fill:#11181b;stroke:' + (i === 0 ? DN : '#c9a400') + ';stroke-width:.9', body); }
	[5.62, 6.52, 7.42, 8.32].forEach(function (ax) {
		o.box(ax - 0.04, 5.92, 0.64, 0.24, 0.24, 0.14, M_BLACK, { rim: false, track: false });
		o.box(ax, 5.96, 0.78, 0.15, 0.15, 1.22, M_DARK);
		o.face('L', 0, 0.9, 1, 1, 'fill:' + ACC + ';opacity:.8');
	});
	if (f.form === 'gaming') [[5.56, 7.9], [8.5, 7.9], [8.5, 6.9]].forEach(function (a) {   /* a gaming router: three more antennas, front and side */
		o.box(a[0], a[1], 0.64, 0.15, 0.15, 1.22, M_DARK);
		o.face('L', 0, 0.9, 1, 1, 'fill:' + ACC + ';opacity:.8');
	});
	routerCollars(o);
	return o;
}
function routerCollars(o) {
	if (!G.big) { o.collar(6.12, 8.3, 0.36, 0.2); o.collar(7.82, 8.3, 0.36, 0.2); return; }
	o.collar(5.67, 8.3, 0.81, 0.2); o.collar(7.82, 8.3, 0.81, 0.2); o.collar(8.7, 7.07, 0.2, 0.36);
}
/* A cylinder: two ellipses and the band between them, lit from the left like the boxes. side = the id of its two-tone gradient. */
Obj.prototype.disc = function (cx, cy, z, r, h, m, side, o) {
	o = o || {};
	var c0 = P(cx, cy, z), c1 = P(cx, cy, z + h), rx = 1.2247 * r * G.U, ry = 0.7071 * r * G.U;
	this.svg.push('<path d="M' + n1(c1[0] - rx) + ' ' + n1(c1[1]) + ' L' + n1(c0[0] - rx) + ' ' + n1(c0[1]) + ' A' + n1(rx) + ' ' + n1(ry) + ' 0 0 0 ' + n1(c0[0] + rx) + ' ' + n1(c0[1]) + ' L' + n1(c1[0] + rx) + ' ' + n1(c1[1]) + ' Z" style="fill:url(#' + side + ');stroke:' + m.e + ';stroke-width:.7;stroke-linejoin:round"/>');
	this.svg.push(ell(c1, r, 'fill:' + m.t + ';stroke:' + m.e + ';stroke-width:.7'));
	if (o.track !== false) this.pts.push([c1[0] - rx, c1[1] - ry], [c1[0] + rx, c1[1] - ry], [c0[0] - rx, c0[1] + ry], [c0[0] + rx, c0[1] + ry]);
	if (o.shadow) this.shadow.push([cx - r * 0.75, cy - r * 0.75, r * 1.5, r * 1.5, 0.45 * (z + h) + 0.1, -0.2 * (z + h) - 0.04]);
	return this;
};
/* What an ASUS router or AiMesh node looks like, from its model name: first match wins. */
var FORMS = [
	['plug', /^(RP-|XP4|PL-)/, /^RP-AC(1900|87|66|53)/],          /* plug-in repeaters and powerline units (2nd: with antennas) */
	['tower', /^(XT\d|ET\d|CT\d|BT\d|BQ\d|GT6|RT-AXE?95Q|BLUECAVE|EBM)/],   /* ZenWiFi towers, ROG Rapture GT6 */
	['cube', /^(XD\d|XC\d|CD\d|BD\d|EBA|RT-AX57[ _-]?GO)/],        /* ZenWiFi compact units */
	['puck', /^(LYRA|MAP-AC)/],
	['gaming', /^(GT-|RT-AX89|RT-AC5300|RT-BE9[68])/],            /* ROG Rapture and the eight-antenna flagships */
	['router', /^(RT-?|TUF|DSL-|GS-|TX-|BRT-|4G-|RM-|EBR|EBG|ROG)/]
];
function formOf(model, fallback) {
	var m = String(model || '').toUpperCase().replace(/^(ASUS|ROG RAPTURE|TUF GAMING)[ _-]+/, '').replace(/^ZENWIFI[ _-]*(PRO[ _-]*)?(AX[ _-]|BE[ _-]|AC[ _-])?/, '');
	for (var i = 0; i < FORMS.length; i++) if (FORMS[i][1].test(m)) return { form: FORMS[i][0], ant: !!(FORMS[i][2] && FORMS[i][2].test(m)) };
	return { form: fallback, ant: false };
}
var FORM_ICON = { plug: 'repeater', tower: 'mesh', cube: 'cube', puck: 'puck', gaming: 'router', router: 'router' };
function ringSvg(id, c, r) {
	if (id === 'router') return ell(c, r, 'fill:' + ACC + ';stroke:#ffe9a3;stroke-width:.9');
	return '<g data-ring="' + esc(id) + ':lit">' + ell(c, r, 'fill:' + MESH + ';stroke:#d6cffc;stroke-width:.9') + '</g>' +
		'<g data-ring="' + esc(id) + ':dead" class="hide">' + ell(c, r, 'fill:#5a6569;stroke:' + BAD + ';stroke-width:1.2') + '</g>';
}
/* One body per form, built around (cx, cy). The accent is violet on a node and yellow on the main router.
   Each sets o.hub, where the Wi-Fi arcs meet above it. */
function hubBody(o, id, cx, cy, f, acc) {
	var b, c;
	if (f.form === 'plug') {
		o.box(cx - 0.9, cy - 0.46, 0, 1.8, 0.14, 1.72, M_WALL, { shadow: true });   /* a piece of wall */
		b = o.last;
		o.line('L', 0, 0.07, 1, 0.07, 'rgba(0,0,0,.3)', 1, b);
		o.face('L', 0.2, 0.2, 0.8, 0.9, 'fill:#c9d1d4;stroke:#6b777c;stroke-width:.7', b);   /* the socket plate */
		if (f.ant) [cx - 0.4, cx + 0.3].forEach(function (ax) { o.box(ax, cy - 0.3, 1.3, 0.1, 0.1, 0.75, M_WHITE); });
		o.box(cx - 0.42, cy - 0.32, 0.5, 0.84, 0.3, 0.92, M_WHITE, { ao: true, shadow: true });   /* the extender */
		[0.14, 0.21, 0.28, 0.35].forEach(function (v) { o.line('L', 0.2, v, 0.8, v, '#8f9a9e', 1.2); });
		[0.3, 0.45, 0.6].forEach(function (v) { o.line('R', 0.25, v, 0.75, v, '#7f8a8e', 1.1); });
		o.svg.push(ringSvg(id, o.fp('L', 0.5, 0.7), 0.14));
		o.hub = P(cx, cy - 0.17, f.ant ? 2.3 : 1.95);
	} else if (f.form === 'router' || f.form === 'gaming') {
		var g = f.form === 'gaming', m = g ? M_BLACK : M_BODY, base = g ? '#1d2427' : '#48555b';
		if (g) [cx - 0.78, cx - 0.2, cx + 0.38].forEach(function (ax) { o.box(ax, cy - 0.66, 0.2, 0.12, 0.12, 1.2, M_DARK); o.face('L', 0, 0.9, 1, 1, 'fill:' + acc + ';opacity:.85'); });
		o.box(cx - 0.82, cy - 0.62, 0, 1.64, 1.24, 0.06, M_BLACK, { rim: false, shadow: true });
		o.box(cx - 0.75, cy - 0.55, 0.06, 1.5, 1.1, 0.34, m, { ao: true, shadow: true });
		b = o.last;
		o.face('T', 0.04, 0.06, 0.96, 0.94, 'fill:' + mix(base, 0.27) + ';stroke:' + mix(base, 0.05) + ';stroke-width:.7', b);
		[0.24, 0.4, 0.56].forEach(function (v) { o.line('T', 0.1, v, 0.5, v, '#2b3438', 1.5, b); });
		o.line('T', 0.6, 0.88, 0.92, 0.88, acc, 1.8, b);
		o.face('L', 0.5, 0.26, 0.94, 0.72, 'fill:#141b1e;stroke:#0d1214;stroke-width:.6', b);
		[['#3ddc97', 1.7], [acc, 0], [acc, 2.3]].forEach(function (c2, i) { o.led('L', 0.6 + i * 0.12, 0.5, c2[0], c2[1], -0.3 * i, 1.2, b); });
		if (!g) [cx - 0.66, cx + 0.5].forEach(function (ax) { o.box(ax, cy - 0.53, 0.4, 0.13, 0.13, 0.95, M_DARK); o.face('L', 0, 0.9, 1, 1, 'fill:' + acc + ';opacity:.85'); });
		if (g) {
			o.face('T', 0.56, 0.2, 0.9, 0.62, 'fill:#141b1e;stroke:' + acc + ';stroke-width:.8', b);
			[[cx - 0.86, cy + 0.3], [cx + 0.7, cy + 0.3], [cx + 0.7, cy - 0.3]].forEach(function (a2) { o.box(a2[0], a2[1], 0.2, 0.12, 0.12, 1.2, M_DARK); o.face('L', 0, 0.9, 1, 1, 'fill:' + acc + ';opacity:.85'); });
		} else o.svg.push(ringSvg(id, P(cx + 0.3, cy + 0.02, 0.4), 0.18));
		o.hub = P(cx, cy, g ? 1.9 : 1.75);
	} else if (f.form === 'cube') {
		o.box(cx - 0.52, cy - 0.52, 0, 1.04, 1.04, 0.06, M_METAL, { rim: false, shadow: true });
		o.box(cx - 0.45, cy - 0.45, 0.06, 0.9, 0.9, 0.62, M_WHITE, { ao: true, shadow: true });
		[0.3, 0.42, 0.54].forEach(function (v) { o.line('L', 0.24, v, 0.76, v, '#8f9a9e', 1.2); o.line('R', 0.24, v, 0.76, v, '#7f8a8e', 1.1); });
		c = P(cx, cy, 0.68);
		o.svg.push(ell(c, 0.27, 'fill:#bcc5c8;stroke:#8f9a9e;stroke-width:.7'), ringSvg(id, c, 0.18));
		o.hub = P(cx, cy, 1.1);
	} else if (f.form === 'puck') {
		o.disc(cx, cy, 0.04, 0.62, 0.26, M_WHITE, 'ar-cw', { shadow: true });
		var c1 = P(cx, cy, 0.3);
		o.svg.push(ell(c1, 0.36, 'fill:#bcc5c8;stroke:#8f9a9e;stroke-width:.7'), ringSvg(id, c1, 0.25));
		o.hub = P(cx, cy, 0.8);
	} else {   /* tower */
		o.box(cx - 0.7, cy - 0.7, 0, 1.4, 1.4, 0.07, M_METAL, { rim: false, shadow: true });
		o.box(cx - 0.6, cy - 0.6, 0.07, 1.2, 1.2, 1.72, M_WHITE, { ao: true, shadow: true });
		[0.5, 0.57, 0.64, 0.71].forEach(function (v) { o.line('L', 0.24, v, 0.76, v, '#8f9a9e', 1.2); });
		o.face('L', 0.3, 0.16, 0.7, 0.3, 'fill:#aab4b8;stroke:#8f9a9e;stroke-width:.6');
		[0.5, 0.57, 0.64, 0.71].forEach(function (v) { o.line('R', 0.24, v, 0.76, v, '#7f8a8e', 1.1); });
		c = P(cx, cy, 1.79);
		o.svg.push(ell(c, 0.36, 'fill:#bcc5c8;stroke:#8f9a9e;stroke-width:.7'), ringSvg(id, c, 0.25));
		o.hub = P(cx, cy, 2.12);
	}
}
var HUB_TOP = { plug: 1.75, router: 1.4, gaming: 1.45, cube: 0.7, puck: 0.34, tower: 1.86 };
function objNode(id, cx, cy, model) {
	var f = formOf(model, 'tower'), o = new Obj(id, cx, cy, HUB_TOP[f.form] + (f.ant ? 0.35 : 0));
	hubBody(o, id, cx, cy, f, MESH);
	o.form = f.form;
	return o;
}
/* Clients: one drawing per kind, built around the stand's centre (cx, cy); objDevice below picks it. */
function drawTvSide(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 1.92);
	o.box(cx - 0.4, cy - 0.5, 0, 0.5, 1.0, 0.08, M_DARK, { shadow: true });
	o.box(cx - 0.18, cy - 0.08, 0.08, 0.12, 0.16, 0.36, M_BLACK, { rim: false });
	o.box(cx - 0.06, cy - 1.35, 0.42, 0.12, 2.7, 1.5, M_BLACK, { shadow: true });
	o.screen('R', 'ar-scr2', true);
	o.target = P(cx, cy, 1.96);
	return o;
}
function drawTv(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 1.97);
	o.box(cx - 0.5, cy - 0.25, 0, 1.0, 0.5, 0.08, M_DARK, { shadow: true });
	o.box(cx - 0.08, cy - 0.16, 0.08, 0.16, 0.12, 0.36, M_BLACK, { rim: false });
	o.box(cx - 1.4, cy - 0.06, 0.42, 2.8, 0.12, 1.55, M_BLACK, { shadow: true });
	o.screen('L', 'ar-scr1', true);
	o.led('L', 0.5, 0.035, BAD, 0, 0, 0.9);
	o.target = P(cx, cy, 1.99);
	return o;
}
function drawLaptop(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 1.07);
	o.box(cx - 0.8, cy - 0.52, 0.07, 1.6, 0.07, 1.0, M_BLACK, { shadow: true });
	o.screen('L', 'ar-scr3', false);
	o.face('L', 0.1, 0.5, 0.6, 0.84, 'fill:#ffffff;opacity:.16');
	o.face('L', 0.66, 0.3, 0.9, 0.84, 'fill:#ffffff;opacity:.1');
	o.box(cx - 0.8, cy - 0.45, 0, 1.6, 1.05, 0.07, M_ALU, { shadow: true });
	o.face('T', 0.07, 0.1, 0.93, 0.58, 'fill:#59646a');
	[0.22, 0.34, 0.46].forEach(function (v) { o.line('T', 0.09, v, 0.91, v, '#8b969b', 0.7); });
	o.face('T', 0.36, 0.66, 0.64, 0.93, 'fill:#c9d0d3;stroke:#8f999e;stroke-width:.5');
	o.target = P(cx, cy - 0.49, 1.14);
	return o;
}
function drawPhone(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 1.0);
	o.box(cx - 0.35, cy - 0.18, 0, 0.7, 0.42, 0.07, M_DARK, { shadow: true });
	o.box(cx - 0.25, cy - 0.05, 0.07, 0.5, 0.1, 0.95, M_BLACK);
	o.face('L', 0.09, 0.04, 0.91, 0.96, 'fill:url(#ar-scr4)');
	o.face('L', 0.36, 0.9, 0.64, 0.93, 'fill:#0d1214');
	o.face('L', 0.18, 0.5, 0.82, 0.62, 'fill:#ffffff;opacity:.2');
	o.target = P(cx, cy, 1.07);
	return o;
}
/* A tablet standing on a slim foot, upright: wider and with a thinner frame than the phone, its camera at the top. Not on
   a table: lying on one, it read as a table. */
function drawTablet(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 1.12);
	o.box(cx - 0.32, cy - 0.16, 0, 0.64, 0.4, 0.05, M_DARK, { shadow: true });   /* the foot */
	o.box(cx - 0.4, cy - 0.04, 0.05, 0.8, 0.07, 1.04, M_BLACK, { shadow: true });   /* the tablet */
	o.face('L', 0.05, 0.04, 0.95, 0.93, 'fill:url(#ar-scr5)');
	o.face('L', 0.47, 0.955, 0.53, 0.975, 'fill:#3a464b');   /* its camera */
	o.face('L', 0.12, 0.5, 0.88, 0.6, 'fill:#ffffff;opacity:.16');
	o.target = P(cx, cy, 1.12);
	return o;
}
function drawNas(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 2.0);
	o.box(cx - 0.9, cy - 0.8, 0, 1.8, 1.6, 0.07, M_BLACK, { rim: false, shadow: true });
	o.box(cx - 0.85, cy - 0.75, 0.07, 1.7, 1.5, 1.93, M_BODY, { ao: true, shadow: true });
	[[0.08, 0.47], [0.53, 0.92]].forEach(function (u) {
		o.face('L', u[0], 0.1, u[1], 0.76, 'fill:#20282b;stroke:#141a1d;stroke-width:.8');
		o.line('L', u[0] + 0.06, 0.68, u[1] - 0.06, 0.68, '#5f6d73', 1.6);
		o.line('L', u[0] + 0.06, 0.2, u[1] - 0.06, 0.2, 'rgba(255,255,255,.1)', 0.8);
	});
	o.led('L', 0.16, 0.87, '#3ddc97', 0.42, 0);
	o.led('L', 0.28, 0.87, '#3ddc97', 0.31, -0.1);
	o.led('L', 0.88, 0.87, DN, 0, 0, 1.3);
	[0.3, 0.38, 0.46, 0.54, 0.62].forEach(function (v) { o.line('R', 0.2, v, 0.8, v, '#1f2629', 1.3); });
	o.target = P(cx, cy, 2.05);
	return o;
}
function drawDesktop(id, kind, cx, cy, face) {   /* a tower PC with its monitor and keyboard */
	var o, b;
	o = new Obj(id, cx, cy, 1.22);
	o.box(cx - 0.95, cy - 0.5, 0, 0.5, 1.0, 1.15, M_DARK, { ao: true, shadow: true });
	b = o.last;
	o.face('L', 0.16, 0.72, 0.84, 0.9, 'fill:#141b1e;stroke:#0d1214;stroke-width:.6', b);
	o.line('L', 0.16, 0.62, 0.84, 0.62, 'rgba(255,255,255,.14)', 0.8, b);
	o.led('L', 0.28, 0.5, '#3ddc97', 0, 0, 1.1, b);
	o.line('L', 0.46, 0.5, 0.84, 0.5, DN, 1.2, b);
	[0.3, 0.38, 0.46, 0.54, 0.62].forEach(function (v) { o.line('R', 0.2, v, 0.8, v, '#1f2629', 1.3, b); });
	o.box(cx + 0.1, cy - 0.5, 0, 0.5, 0.3, 0.05, M_DARK, { shadow: true });
	o.box(cx + 0.3, cy - 0.38, 0.05, 0.1, 0.07, 0.3, M_BLACK, { rim: false });
	o.box(cx - 0.25, cy - 0.34, 0.3, 1.2, 0.07, 0.8, M_BLACK, { shadow: true });
	o.screen('L', 'ar-scr3', false);
	o.face('L', 0.1, 0.5, 0.6, 0.84, 'fill:#ffffff;opacity:.16');
	o.face('L', 0.66, 0.3, 0.9, 0.84, 'fill:#ffffff;opacity:.1');
	o.box(cx - 0.1, cy + 0.2, 0, 0.9, 0.3, 0.04, M_ALU);
	o.face('T', 0.05, 0.14, 0.95, 0.86, 'fill:#59646a');
	o.target = P(cx + 0.35, cy - 0.3, 1.12);
	return o;
}
function drawMac(id, kind, cx, cy, face) {   /* a compact aluminium desktop (Mac Studio, Mac mini) with its display */
	var o;
	o = new Obj(id, cx, cy, 1.24);
	o.box(cx - 0.55, cy - 0.52, 0, 0.6, 0.34, 0.04, M_ALU, { shadow: true });
	o.box(cx - 0.31, cy - 0.4, 0.04, 0.12, 0.06, 0.3, M_ALU, { rim: false });
	o.box(cx - 0.95, cy - 0.36, 0.3, 1.4, 0.06, 0.92, M_ALU, { shadow: true });
	o.face('L', 0, 0, 1, 1, 'fill:#11181b');
	o.screen('L', 'ar-scr2', false);
	o.face('L', 0.1, 0.5, 0.6, 0.84, 'fill:#ffffff;opacity:.16');
	o.box(cx + 0.02, cy + 0.02, 0, 0.74, 0.74, 0.36, M_ALU, { ao: true, shadow: true });
	o.face('L', 0.12, 0.34, 0.2, 0.54, 'fill:#59646a');
	o.face('L', 0.26, 0.34, 0.34, 0.54, 'fill:#59646a');
	o.face('L', 0.46, 0.38, 0.74, 0.5, 'fill:#59646a');
	o.led('L', 0.88, 0.44, '#f0efec', 0, 0, 0.8);
	o.face('T', 0.3, 0.3, 0.7, 0.7, 'fill:#c9d0d3;stroke:#8f999e;stroke-width:.5');
	o.target = P(cx - 0.25, cy - 0.33, 1.24);
	return o;
}
function drawLight(id, kind, cx, cy, face) {   /* a lit bulb on a small lamp foot */
	var o, g;
	o = new Obj(id, cx, cy, 0.95);
	o.box(cx - 0.2, cy - 0.2, 0, 0.4, 0.4, 0.08, M_DARK, { shadow: true });
	o.box(cx - 0.09, cy - 0.09, 0.08, 0.18, 0.18, 0.28, M_METAL, { rim: false });
	o.line('L', 0.05, 0.4, 0.95, 0.4, '#48555b', 0.9);
	o.line('L', 0.05, 0.72, 0.95, 0.72, '#48555b', 0.9);
	g = P(cx, cy, 0.62);
	o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="15" style="fill:url(#ar-glow)"/>');
	o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="7.5" style="fill:url(#ar-bulb);stroke:#ffe9a3;stroke-width:.9"/>');
	o.pts.push([g[0] - 15, g[1] - 15], [g[0] + 15, g[1] - 15], [g[0] - 15, g[1] + 15], [g[0] + 15, g[1] + 15]);   /* its glow */
	o.target = P(cx, cy, 1.0);
	return o;
}
var M_WOOD = MAT('#7c6450'), M_COPPER = MAT('#b87333');
/* An LED strip under a shelf on a piece of wall: its LEDs run through the colours one after another and wash the wall below. */
function drawStrip(id, kind, cx, cy, face) {
	var o, w, i, n = 9, d = 3.2, k = G.U / 24, col = ['#ff5e7a', '#ffb03d', '#ffe45c', '#3ddc97', '#59c3ff', '#a99cf5'];
	var anim = function (j) { return 'animation-duration:' + d + 's;animation-delay:' + (-d * j / n).toFixed(2) + 's'; };
	o = new Obj(id, cx, cy, 1.3);
	o.box(cx - 0.6, cy - 0.2, 0, 1.2, 0.14, 1.25, M_WALL, { shadow: true });
	w = o.last;
	o.line('L', 0, 0.08, 1, 0.08, 'rgba(0,0,0,.3)', 1);
	[[0.15, 0.1], [0.4, 0.15]].forEach(function (a) {
		o.svg.push('<polygon class="df-a df-rgb" points="' + ptsS([o.fp('L', 0.1, 0.65, w), o.fp('L', 0.9, 0.65, w), o.fp('L', 0.98, a[0], w), o.fp('L', 0.02, a[0], w)]) +
			'" style="fill:' + col[4] + ';opacity:' + a[1] + ';' + anim(4) + '"/>');
	});
	o.box(cx - 0.5, cy - 0.06, 0.82, 1.0, 0.3, 0.07, M_WOOD, { shadow: true });
	o.box(cx - 0.36, cy + 0.02, 0.89, 0.08, 0.18, 0.28, MAT('#5f7f9a'), { rim: false });
	o.box(cx - 0.27, cy + 0.02, 0.89, 0.07, 0.18, 0.24, MAT('#a0574f'), { rim: false });
	o.box(cx + 0.14, cy + 0.04, 0.89, 0.16, 0.14, 0.14, M_WHITE);
	for (i = 0; i < n; i++) {
		var p = P(cx - 0.44 + 0.88 * i / (n - 1), cy + 0.22, 0.8);
		o.svg.push('<circle class="df-a df-rgb" cx="' + n1(p[0]) + '" cy="' + n1(p[1]) + '" r="' + n1(2.7 * k) + '" style="fill:' + col[i % 6] + ';opacity:.35;' + anim(i) + '"/>',
			'<circle class="df-a df-rgb" cx="' + n1(p[0]) + '" cy="' + n1(p[1]) + '" r="' + n1(1.2 * k) + '" style="fill:' + col[i % 6] + ';' + anim(i) + '"/>');
	}
	o.target = P(cx, cy, 1.3);
	return o;
}
/* A wall-hung boiler: its white case on a piece of wall, the display, the flame flickering in its window, the pipes below. */
function drawBoiler(id, kind, cx, cy, face) {
	var o, g, k = G.U / 24, f = function (x, y) { return n1(g[0] + x * k) + ' ' + n1(g[1] + y * k); };
	o = new Obj(id, cx, cy, 1.5);
	o.box(cx - 0.45, cy - 0.2, 0, 0.9, 0.14, 1.5, M_WALL, { shadow: true });
	o.line('L', 0, 0.08, 1, 0.08, 'rgba(0,0,0,.3)', 1);
	[[-0.22, M_METAL], [-0.08, M_COPPER], [0.06, M_COPPER], [0.2, M_METAL]].forEach(function (q) { o.box(cx + q[0], cy - 0.02, 0.12, 0.05, 0.05, 0.46, q[1], { rim: false }); });
	o.box(cx - 0.32, cy - 0.06, 0.56, 0.64, 0.34, 0.84, M_WHITE, { ao: true, shadow: true });
	o.face('L', 0.18, 0.7, 0.82, 0.88, 'fill:#11181b');
	o.face('L', 0.25, 0.74, 0.52, 0.84, 'fill:' + DN + ';opacity:.85');
	o.led('L', 0.7, 0.79, '#3ddc97', 0, 0, 0.7);
	o.face('L', 0.3, 0.14, 0.7, 0.52, 'fill:#1b2225;stroke:#9aa5a9;stroke-width:.6');
	g = o.fp('L', 0.5, 0.31);
	o.svg.push('<g class="df-a df-flame" style="animation-duration:1.9s"><circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="' + n1(4.6 * k) + '" style="fill:' + UP + ';opacity:.35"/>' +
		'<path d="M' + f(0, -5.5) + ' C' + f(2.6, -2.4) + ' ' + f(3.4, 0.2) + ' ' + f(0, 3.2) + ' C' + f(-3.4, 0.2) + ' ' + f(-2.6, -2.4) + ' ' + f(0, -5.5) + 'Z" style="fill:' + UP + '"/>' +
		'<path d="M' + f(0, -1.6) + ' C' + f(1.3, 0) + ' ' + f(1.6, 1.4) + ' ' + f(0, 2.6) + ' C' + f(-1.6, 1.4) + ' ' + f(-1.3, 0) + ' ' + f(0, -1.6) + 'Z" style="fill:#ffe45c"/></g>');
	o.target = P(cx, cy, 1.5);
	return o;
}
function drawAir(id, kind, cx, cy, face) {   /* a split air conditioner on a piece of wall */
	var o, g;
	o = new Obj(id, cx, cy, 1.6);
	o.box(cx - 0.9, cy - 0.3, 0, 1.8, 0.14, 1.55, M_WALL, { shadow: true });
	o.line('L', 0, 0.08, 1, 0.08, 'rgba(0,0,0,.3)', 1);
	o.box(cx - 0.75, cy - 0.16, 0.92, 1.5, 0.32, 0.44, M_WHITE, { shadow: true });
	o.face('L', 0.04, 0.08, 0.96, 0.32, 'fill:#aab4b8;stroke:#8f9a9e;stroke-width:.6');
	o.line('L', 0.07, 0.2, 0.93, 0.2, '#7f8a8e', 1);
	o.led('L', 0.9, 0.66, '#3ddc97', 0, 0, 1);
	[0.24, 0.5, 0.76].forEach(function (u) { g = o.fp('L', u, 0); o.svg.push(pline([[g[0], g[1] + 4], [g[0], g[1] + 11]], 'fill:none;stroke:' + DN + ';stroke-opacity:.7;stroke-width:1.4;stroke-linecap:round')); });
	o.target = P(cx, cy, 1.62);
	return o;
}
function drawPi(id, kind, cx, cy, face) {   /* a single-board computer (Raspberry Pi): a green board, its chip, pins and ports */
	var o, b, g;
	o = new Obj(id, cx, cy, 0.42);
	[[cx - 0.6, cy - 0.4], [cx + 0.48, cy - 0.4], [cx - 0.6, cy + 0.3], [cx + 0.48, cy + 0.3]].forEach(function (f) { o.box(f[0], f[1], 0, 0.1, 0.1, 0.08, M_METAL, { rim: false }); });
	o.box(cx - 0.68, cy - 0.46, 0.08, 1.36, 0.92, 0.05, M_PCB, { shadow: true });
	b = o.last;
	for (var i = 0; i < 10; i++) { g = o.fp('T', 0.1 + i * 0.062, 0.1, b); o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="' + px(0.9) + '" style="fill:#d9b23a"/>'); }
	o.box(cx - 0.62, cy - 0.42, 0.13, 0.66, 0.1, 0.1, M_BLACK, { rim: false });   /* the pin header */
	o.box(cx - 0.3, cy - 0.12, 0.13, 0.34, 0.34, 0.05, M_METAL);                   /* the processor */
	o.face('T', 0.15, 0.15, 0.85, 0.85, 'fill:#a9b4b8');
	o.box(cx + 0.12, cy - 0.06, 0.13, 0.16, 0.24, 0.04, M_BLACK, { rim: false });   /* memory */
	o.box(cx + 0.34, cy - 0.42, 0.13, 0.34, 0.26, 0.24, M_ALU);                    /* two USB ports and the network port */
	o.box(cx + 0.34, cy - 0.12, 0.13, 0.34, 0.26, 0.24, M_ALU);
	o.box(cx + 0.34, cy + 0.18, 0.13, 0.34, 0.26, 0.26, M_ALU);
	o.face('R', 0.2, 0.25, 0.8, 0.75, 'fill:#141b1e');
	o.led('L', 0.08, 0.5, '#ff5c5c', 0, 0, 0.8, b);
	o.led('L', 0.14, 0.5, '#3ddc97', 1.3, 0, 0.8, b);
	o.target = P(cx, cy, 0.46);
	return o;
}
function drawStick(id, kind, cx, cy, face) {   /* a streaming stick (Fire TV Stick, Chromecast, Roku Stick) and its remote */
	var o;
	o = new Obj(id, cx, cy, 0.24);
	o.box(cx - 0.08, cy + 0.12, 0, 0.2, 0.78, 0.06, M_DARK, { shadow: true });   /* the remote */
	o.svg.push(ell(o.fp('T', 0.5, 0.25), 0.07, 'fill:#141b1e;stroke:#56646a;stroke-width:.8'));
	[0.45, 0.6, 0.75].forEach(function (v) { var g = o.fp('T', 0.5, v); o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="' + px(0.9) + '" style="fill:#56646a"/>'); });
	o.box(cx - 0.58, cy - 0.5, 0, 0.92, 0.3, 0.14, M_BLACK, { shadow: true });   /* the stick */
	o.face('T', 0.08, 0.2, 0.55, 0.8, 'fill:none;stroke:rgba(255,255,255,.12);stroke-width:.8');
	o.led('L', 0.12, 0.5, DN, 2.4, 0, 0.9);
	o.box(cx + 0.34, cy - 0.44, 0.02, 0.2, 0.18, 0.1, M_METAL);                   /* its HDMI plug */
	o.target = P(cx, cy - 0.2, 0.26);
	return o;
}
function drawSmartSpeaker(id, kind, cx, cy, face) {   /* a cylinder smart speaker (Echo Studio, HomePod, Nest Audio): fabric, a light ring on top */
	var o, c;
	o = new Obj(id, cx, cy, 1.0);
	o.disc(cx, cy, 0, 0.42, 0.92, M_DARK, 'ar-cd', { shadow: true });
	[0.25, 0.45, 0.65].forEach(function (z) { var a = P(cx, cy, z), rx = 1.2247 * 0.42 * G.U, ry = 0.7071 * 0.42 * G.U;
		o.svg.push('<path d="M' + n1(a[0] - rx) + ' ' + n1(a[1]) + ' A' + n1(rx) + ' ' + n1(ry) + ' 0 0 0 ' + n1(a[0] + rx) + ' ' + n1(a[1]) + '" style="fill:none;stroke:#1f2629;stroke-width:1.1"/>'); });
	c = P(cx, cy, 0.92);
	o.svg.push(ell(c, 0.36, 'fill:none;stroke:' + DN + ';stroke-width:1.6'), ell(c, 0.2, 'fill:#141b1e'));
	[-0.11, 0.11].forEach(function (d) { var g = P(cx + d, cy - d, 0.92); o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="' + px(1) + '" style="fill:#56646a"/>'); });
	o.target = P(cx, cy, 1.0);
	return o;
}
function drawSpeaker(id, kind, cx, cy, face) {   /* a smart speaker: fabric sides, a light ring on top */
	var o;
	o = new Obj(id, cx, cy, 0.9);
	o.box(cx - 0.3, cy - 0.3, 0, 0.6, 0.6, 0.85, M_DARK, { ao: true, shadow: true });
	[0.2, 0.32, 0.44, 0.56, 0.68, 0.8].forEach(function (v) { o.line('L', 0.14, v, 0.86, v, '#1f2629', 1.3); o.line('R', 0.14, v, 0.86, v, '#1a2023', 1.2); });
	o.svg.push(ell(P(cx, cy, 0.85), 0.17, 'fill:#141b1e;stroke:' + DN + ';stroke-width:1.2'));
	o.target = P(cx, cy, 0.92);
	return o;
}
function drawPrinter(id, kind, cx, cy, face) {
	var o, b;
	o = new Obj(id, cx, cy, 0.85);
	o.box(cx - 0.6, cy - 0.4, 0, 1.2, 0.8, 0.45, M_BODY, { ao: true, shadow: true });
	b = o.last;
	o.face('T', 0.07, 0.3, 0.93, 0.9, 'fill:none;stroke:rgba(255,255,255,.14);stroke-width:.8');
	o.face('L', 0.12, 0.22, 0.88, 0.46, 'fill:#141b1e;stroke:#0d1214;stroke-width:.6');
	o.led('L', 0.86, 0.74, '#3ddc97', 0, 0, 1);
	o.line('L', 0.12, 0.74, 0.5, 0.74, 'rgba(255,255,255,.18)', 1.2);
	o.box(cx - 0.4, cy - 0.36, 0.45, 0.8, 0.04, 0.4, M_WHITE, { rim: false });
	o.box(cx - 0.42, cy + 0.4, 0.1, 0.84, 0.3, 0.03, M_WHITE, { rim: false });
	o.target = P(cx, cy - 0.3, 0.88);
	return o;
}
function drawWatch(id, kind, cx, cy, face) {   /* a watch on its charging puck */
	var o;
	o = new Obj(id, cx, cy, 0.72);
	o.box(cx - 0.26, cy - 0.26, 0, 0.52, 0.52, 0.08, M_WHITE, { shadow: true });
	o.box(cx - 0.12, cy - 0.03, 0.08, 0.24, 0.08, 0.12, M_DARK, { rim: false });
	o.box(cx - 0.2, cy - 0.05, 0.2, 0.4, 0.12, 0.4, M_BLACK);
	o.face('L', 0.1, 0.08, 0.9, 0.92, 'fill:url(#ar-scr4)');
	o.face('L', 0.24, 0.46, 0.76, 0.6, 'fill:#ffffff;opacity:.2');
	o.box(cx - 0.12, cy - 0.03, 0.6, 0.24, 0.08, 0.1, M_DARK, { rim: false });
	o.target = P(cx, cy, 0.74);
	return o;
}
function drawCamera(id, kind, cx, cy, face) {   /* a camera head on a short post */
	var o;
	o = new Obj(id, cx, cy, 0.92);
	o.box(cx - 0.2, cy - 0.2, 0, 0.4, 0.4, 0.06, M_DARK, { shadow: true });
	o.box(cx - 0.05, cy - 0.05, 0.06, 0.1, 0.1, 0.48, M_DARK, { rim: false });
	o.box(cx - 0.2, cy - 0.3, 0.54, 0.4, 0.6, 0.34, M_WHITE, { shadow: true });
	o.face('L', 0.12, 0.12, 0.88, 0.88, 'fill:#141b1e');
	o.led('L', 0.5, 0.5, DN, 0, 0, 1.7);
	o.target = P(cx, cy, 0.94);
	return o;
}
function drawStreamer(id, kind, cx, cy, face) {   /* a streaming box or stick: Apple TV, Chromecast, Fire TV, Shield, Roku */
	var o;
	o = new Obj(id, cx, cy, 0.24);
	o.box(cx - 0.36, cy - 0.36, 0, 0.72, 0.72, 0.2, M_BLACK, { shadow: true });
	o.line('L', 0.1, 0.5, 0.7, 0.5, 'rgba(255,255,255,.14)', 0.8);
	o.led('L', 0.86, 0.5, DN, 0, 0, 1);
	o.face('T', 0.14, 0.14, 0.86, 0.86, 'fill:none;stroke:rgba(255,255,255,.14);stroke-width:.8');
	o.box(cx - 0.62, cy + 0.42, 0, 0.18, 0.5, 0.05, M_ALU, { rim: false });
	o.target = P(cx, cy, 0.26);
	return o;
}
function drawSoundbar(id, kind, cx, cy, face) {   /* a soundbar or AV receiver */
	var o;
	o = new Obj(id, cx, cy, 0.32);
	o.box(cx - 1.1, cy - 0.17, 0, 2.2, 0.34, 0.26, M_BLACK, { shadow: true });
	[0.3, 0.5, 0.7].forEach(function (v) { o.line('L', 0.04, v, 0.8, v, '#2c363a', 1.2); });
	o.led('L', 0.9, 0.5, DN, 0, 0, 1);
	o.target = P(cx, cy, 0.3);
	return o;
}
function drawDoorbellLock(id, kind, cx, cy, face) {   /* on a piece of door frame: a video doorbell, or a keypad lock */
	var o, g;
	o = new Obj(id, cx, cy, 1.3);
	o.box(cx - 0.4, cy - 0.2, 0, 0.8, 0.14, 1.25, M_WALL, { shadow: true });
	o.line('L', 0, 0.08, 1, 0.08, 'rgba(0,0,0,.3)', 1);
	o.box(cx - 0.15, cy - 0.06, 0.4, 0.3, 0.08, 0.7, kind === 'lock' ? M_METAL : M_BLACK);
	if (kind === 'lock') {
		[0.78, 0.62, 0.46].forEach(function (v) { [0.28, 0.5, 0.72].forEach(function (u) { g = o.fp('L', u, v); o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r=".9" style="fill:#20282b"/>'); }); });
		o.face('L', 0.4, 0.1, 0.6, 0.3, 'fill:#20282b');
	} else {
		o.led('L', 0.5, 0.76, DN, 0, 0, 1.5);
		g = o.fp('L', 0.5, 0.26);
		o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="2.6" style="fill:#11181b;stroke:' + ACC + ';stroke-width:1"/>');
	}
	o.target = P(cx, cy, 1.3);
	return o;
}
function drawSensorThermostat(id, kind, cx, cy, face) {   /* a small puck: motion, door, temperature, leak, smoke; with a dial, a thermostat */
	var o, g;
	o = new Obj(id, cx, cy, 0.24);
	o.disc(cx, cy, 0, 0.3, 0.16, M_WHITE, 'ar-cw', { shadow: true });
	if (kind === 'thermostat') { o.svg.push(ell(P(cx, cy, 0.16), 0.2, 'fill:#141b1e;stroke:' + ACC + ';stroke-width:1.3')); o.svg.push(ell(P(cx, cy, 0.16), 0.07, 'fill:' + UPT)); }
	else { o.svg.push(ell(P(cx, cy, 0.16), 0.12, 'fill:#aeb8bb')); g = P(cx, cy, 0.16); o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="1.2" class="df-a df-led" style="fill:#3ddc97;animation-duration:' + (3 + (hash(id) % 10) / 4) + 's"/>'); }
	o.target = P(cx, cy, 0.3);
	return o;
}
function drawPlug(id, kind, cx, cy, face) {   /* a smart plug: a round white plug in a wall socket, its own socket and a green light on its face */
	var o, r = 0.2, z = 0.31, y0 = cy - 0.1, y1 = cy + 0.15, c, g;
	var arc = function (y, rad, a0, a1, dx) {   /* points of a circle that stands upright across the plug's axis, a0 to a1 in degrees (0 = right, 90 = up) */
		var ps = [], n = Math.max(2, Math.round(Math.abs(a1 - a0) / 15)), i, a;
		for (i = 0; i <= n; i++) { a = (a0 + (a1 - a0) * i / n) * Math.PI / 180; ps.push(P(cx + (dx || 0) + rad * Math.cos(a), y, z + rad * Math.sin(a))); }
		return ps;
	};
	o = new Obj(id, cx, cy, 0.6);
	o.box(cx - 0.37, cy - 0.27, 0, 0.74, 0.12, 0.6, M_WALL, { shadow: true });        /* a piece of wall */
	o.line('L', 0, 0.1, 1, 0.1, 'rgba(0,0,0,.3)', 1);
	o.box(cx - 0.28, cy - 0.15, 0.04, 0.56, 0.04, 0.52, M_WHITE);                    /* the socket's plate */
	o.shadow.push([cx - 0.16, y0, 0.32, y1 - y0, 0.24, -0.1]);
	/* the plug's body: a short cylinder lying on its side, lit on top and shaded on the right */
	[135, 105, 75, 45, 15, -15].forEach(function (a) {
		var col = mix(M_WHITE.t, Math.min(1, Math.max(0, (90 - a) / 90)), M_WHITE.r);
		o.svg.push(poly(arc(y0, r, a, a - 30).concat(arc(y1, r, a - 30, a)), 'fill:' + col + ';stroke:' + col + ';stroke-width:.5;stroke-linejoin:round'));
	});
	o.svg.push(pline(arc(y1, r, 135, 135).slice(0, 1).concat(arc(y0, r, 135, -45), arc(y1, r, -45, -45).slice(0, 1)), 'fill:none;stroke:' + M_WHITE.e + ';stroke-width:.7;stroke-linejoin:round'));
	o.svg.push(poly(arc(y1, r, 0, 360), 'fill:' + M_WHITE.l + ';stroke:' + M_WHITE.e + ';stroke-width:.7;stroke-linejoin:round'));   /* its round face */
	o.svg.push(pline(arc(y1, r, 60, 200), 'fill:none;stroke:' + M_WHITE.hi + ';stroke-width:1;stroke-linecap:round'));
	o.svg.push(poly(arc(y1, 0.135, 0, 360), 'fill:#aeb8bb;stroke:#8f9a9e;stroke-width:.6'));                                   /* the socket in it */
	o.svg.push(pline(arc(y1, 0.135, 20, 200), 'fill:none;stroke:#7f8a8e;stroke-width:.9;stroke-linecap:round'));
	[-0.058, 0.058].forEach(function (dx) { o.svg.push(poly(arc(y1, 0.026, 0, 360, dx), 'fill:#20282b')); });                    /* its two holes */
	c = P(cx, y1, z - 0.165); g = px(0.9);
	o.svg.push('<circle cx="' + n1(c[0]) + '" cy="' + n1(c[1]) + '" r="' + n1(g * 2.1) + '" style="fill:#3ddc97;opacity:.28"/>', '<circle cx="' + n1(c[0]) + '" cy="' + n1(c[1]) + '" r="' + g + '" style="fill:#3ddc97"/>');
	o.pts = o.pts.concat(arc(y0, r, 0, 360), arc(y1, r, 0, 360));
	o.target = P(cx, cy, 0.62);
	return o;
}
function drawHub(id, kind, cx, cy, face) {   /* a smart-home hub or bridge */
	var o, g;
	o = new Obj(id, cx, cy, 0.22);
	o.box(cx - 0.36, cy - 0.36, 0, 0.72, 0.72, 0.16, M_WHITE, { shadow: true });
	[0.3, 0.5, 0.7].forEach(function (u, i) { g = o.fp('T', u, 0.72); o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="1.3"' + (i === 1 ? ' class="df-a df-led"' : '') + ' style="fill:' + DN + (i === 1 ? ';animation-duration:' + (2.6 + (hash(id) % 10) / 4) + 's' : '') + '"/>'); });
	o.svg.push(ell(P(cx, cy - 0.06, 0.16), 0.13, 'fill:none;stroke:#8f9a9e;stroke-width:.8'));
	o.target = P(cx, cy, 0.24);
	return o;
}
function drawVacuum(id, kind, cx, cy, face) {   /* a robot vacuum */
	var o, g;
	o = new Obj(id, cx, cy, 0.3);
	o.disc(cx, cy, 0.03, 0.5, 0.15, M_DARK, 'ar-cd', { shadow: true });
	o.disc(cx - 0.1, cy - 0.1, 0.18, 0.15, 0.06, M_BLACK, 'ar-cd', { track: false });
	g = P(cx + 0.2, cy + 0.2, 0.18);
	o.svg.push('<circle cx="' + n1(g[0]) + '" cy="' + n1(g[1]) + '" r="1.3" style="fill:#3ddc97"/>');
	o.target = P(cx, cy, 0.3);
	return o;
}
function drawAppliance(id, kind, cx, cy, face) {   /* white goods: a washing machine, a dryer, a dishwasher, or another appliance */
	var o, ring;
	o = new Obj(id, cx, cy, 1.2);
	o.box(cx - 0.5, cy - 0.5, 0, 1.0, 1.0, 1.15, M_WHITE, { ao: true, shadow: true });
	[0.3, 0.45, 0.6].forEach(function (v) { o.line('R', 0.2, v, 0.8, v, '#7f8a8e', 1.1); });
	if (kind === 'dishwasher') {   /* a plain door: the control strip along its top, a handle under it */
		o.face('L', 0.04, 0.84, 0.96, 0.96, 'fill:#20282b;stroke:#8f9a9e;stroke-width:.6');
		o.led('L', 0.84, 0.9, '#3ddc97', 0, 0, 0.9);
		o.face('L', 0.14, 0.88, 0.5, 0.92, 'fill:url(#ar-scr4);opacity:.7');
		o.face('L', 0.3, 0.7, 0.7, 0.75, 'fill:#8f9a9e');
		o.line('L', 0.04, 0.06, 0.96, 0.06, '#aab4b8', 1);
	} else if (kind === 'washer' || kind === 'dryer') {   /* a round porthole door under the control strip */
		ring = function (r, a0, a1, u, v) {   /* a circle on the front, r in floor squares, a0 to a1 in degrees (0 = right, 90 = up) */
			var ps = [], n = Math.max(2, Math.round(Math.abs(a1 - a0) / 15)), i, a;
			for (i = 0; i <= n; i++) { a = (a0 + (a1 - a0) * i / n) * Math.PI / 180; ps.push(o.fp('L', (u || 0.5) + r * Math.cos(a), (v || 0.42) + r * Math.sin(a) / 1.15)); }
			return ps;
		};
		o.face('L', 0.08, 0.82, 0.92, 0.94, 'fill:#aab4b8;stroke:#8f9a9e;stroke-width:.6');
		o.svg.push(poly(ring(0.04, 0, 360, 0.2, 0.88), 'fill:#dfe4e6;stroke:#7f8a8e;stroke-width:.6'));           /* the programme dial */
		o.face('L', 0.34, 0.855, 0.62, 0.905, 'fill:#20282b');
		o.led('L', 0.82, 0.88, '#3ddc97', 0, 0, 0.9);
		o.svg.push(poly(ring(0.33, 0, 360), 'fill:#c3cbce;stroke:#8f9a9e;stroke-width:.8'));                       /* the door's ring */
		o.svg.push(pline(ring(0.33, 70, 200), 'fill:none;stroke:rgba(255,255,255,.8);stroke-width:.9;stroke-linecap:round'));
		o.svg.push(poly(ring(0.255, 0, 360), 'fill:#20282b;stroke:#7f8a8e;stroke-width:.8'));                      /* its glass */
		if (kind === 'dryer') {   /* an empty drum: its back wall and three paddles, a lint filter under the door */
			o.svg.push(poly(ring(0.225, 0, 360), 'fill:#3a4448'));
			o.svg.push(poly(ring(0.11, 0, 360), 'fill:#2c363a;stroke:#56646a;stroke-width:.7'));
			[90, 210, 330].forEach(function (a) { o.svg.push(pline([ring(0.11, a, a)[0], ring(0.225, a, a)[0]], 'fill:none;stroke:#56646a;stroke-width:1.1;stroke-linecap:round')); });
			o.face('L', 0.36, 0.035, 0.64, 0.075, 'fill:#8f9a9e');
		} else {                  /* water behind the glass, to a little under halfway */
			o.svg.push(poly(ring(0.225, 192, 348), 'fill:url(#ar-scr4);opacity:.8'));
			o.svg.push(pline(ring(0.225, 192, 192).slice(0, 1).concat(ring(0.225, 348, 348).slice(0, 1)), 'fill:none;stroke:#9fd6ff;stroke-width:.8;opacity:.7'));
		}
		o.svg.push(pline(ring(0.19, 105, 165), 'fill:none;stroke:rgba(255,255,255,.4);stroke-width:1;stroke-linecap:round'));   /* a glint on the glass */
		o.svg.push(pline([ring(0.3, 0, 0)[0], ring(0.36, 0, 0)[0]], 'fill:none;stroke:#7f8a8e;stroke-width:1.6;stroke-linecap:round'));   /* the door's catch */
	} else {
		o.face('L', 0.08, 0.82, 0.92, 0.94, 'fill:#aab4b8;stroke:#8f9a9e;stroke-width:.6');
		o.led('L', 0.82, 0.88, '#3ddc97', 0, 0, 0.9);
		o.face('L', 0.22, 0.14, 0.78, 0.7, 'fill:#20282b;stroke:#8f9a9e;stroke-width:1');
		o.face('L', 0.3, 0.2, 0.7, 0.64, 'fill:url(#ar-scr4);opacity:.55');
	}
	o.target = P(cx, cy, 1.2);
	return o;
}
function drawPurifier(id, kind, cx, cy, face) {   /* an air purifier or humidifier: a white tower, its water tank, side grilles, an air ring on top */
	var o, c;
	o = new Obj(id, cx, cy, 1.25);
	o.box(cx - 0.32, cy - 0.32, 0, 0.64, 0.64, 1.2, M_WHITE, { ao: true, shadow: true });
	o.face('L', 0.1, 0.06, 0.9, 0.34, 'fill:#8fc3e3;fill-opacity:.55;stroke:#8f9a9e;stroke-width:.6');   /* the water tank */
	o.line('L', 0.1, 0.12, 0.9, 0.12, 'rgba(255,255,255,.5)', 0.8);
	[0.22, 0.36, 0.5, 0.64, 0.78].forEach(function (u) { o.line('L', u, 0.44, u, 0.9, '#9aa5a9', 1.1); o.line('R', u, 0.44, u, 0.9, '#8a9599', 1); });
	c = P(cx, cy, 1.2);
	o.svg.push(ell(c, 0.24, 'fill:#20282b;stroke:#8f9a9e;stroke-width:.8'), ell(c, 0.15, 'fill:none;stroke:' + DN + ';stroke-width:1.3'));
	o.led('L', 0.5, 0.96, '#3ddc97', 0, 0, 0.9);
	o.target = P(cx, cy, 1.26);
	return o;
}
function drawWallSwitch(id, kind, cx, cy, face) {   /* a smart light switch on a piece of wall */
	var o;
	o = new Obj(id, cx, cy, 1.3);
	o.box(cx - 0.4, cy - 0.2, 0, 0.8, 0.14, 1.25, M_WALL, { shadow: true });
	o.line('L', 0, 0.08, 1, 0.08, 'rgba(0,0,0,.3)', 1);
	o.box(cx - 0.21, cy - 0.06, 0.52, 0.42, 0.05, 0.42, M_WHITE);
	o.face('L', 0.26, 0.16, 0.74, 0.84, 'fill:#dfe4e6;stroke:#8f9a9e;stroke-width:.7');   /* the rocker */
	o.line('L', 0.3, 0.5, 0.7, 0.5, '#aab4b8', 0.8);
	o.led('L', 0.5, 0.72, '#3ddc97', 0, 0, 0.8);
	o.target = P(cx, cy, 1.3);
	return o;
}
function drawContact(id, kind, cx, cy, face) {   /* a door or window sensor: the sensor and its magnet, either side of a door's edge */
	var o;
	o = new Obj(id, cx, cy, 1.3);
	o.box(cx - 0.4, cy - 0.2, 0, 0.8, 0.14, 1.25, M_WALL, { shadow: true });
	o.line('L', 0, 0.08, 1, 0.08, 'rgba(0,0,0,.3)', 1);
	o.line('L', 0.56, 0.0, 0.56, 1, 'rgba(0,0,0,.45)', 1.4);                     /* the door's edge */
	o.box(cx - 0.3, cy - 0.06, 0.6, 0.16, 0.06, 0.42, M_WHITE);                 /* the sensor */
	o.led('L', 0.5, 0.82, DN, 2.8 + (hash(id) % 10) / 4, 0, 0.8);
	o.box(cx + 0.02, cy - 0.06, 0.66, 0.12, 0.06, 0.3, M_WHITE);                /* its magnet */
	o.target = P(cx, cy, 1.3);
	return o;
}
/* ---- the newer kinds: an EV charger, a car, solar, a robot mower, a VR headset, a projector, a garage door, a 3D printer,
   a smart display, smart blinds, a sprinkler, a pet feeder, a treadmill ---- */
var M_CAR = MAT('#3d9fdd'), M_GRASS = MAT('#4f8a3c'), M_PRINT = MAT('#e0a33a'), M_RED = MAT('#c0392b');
function curve(a, c1, c2, b, st) { return '<path d="M' + n1(a[0]) + ' ' + n1(a[1]) + ' C' + [c1, c2, b].map(function (p) { return n1(p[0]) + ' ' + n1(p[1]); }).join(' ') + '" style="' + st + '"/>'; }
function drawCharger(id, kind, cx, cy, face) {   /* an EV charger: a wallbox with its light strip, its cable looped down to the holster */
	var o;
	o = new Obj(id, cx, cy, 1.35);
	o.box(cx - 0.45, cy - 0.2, 0, 0.9, 0.14, 1.3, M_WALL, { shadow: true });
	o.line('L', 0, 0.08, 1, 0.08, 'rgba(0,0,0,.3)', 1);
	o.box(cx - 0.32, cy - 0.06, 0.55, 0.5, 0.12, 0.62, M_DARK, { shadow: true });
	o.face('L', 0.14, 0.64, 0.86, 0.86, 'fill:#141b1e;stroke:#56646a;stroke-width:.6');
	o.line('L', 0.24, 0.36, 0.76, 0.36, '#3ddc97', 1.8);
	o.led('L', 0.5, 0.75, DN, 2.2 + (hash(id) % 10) / 4, 0, 0.9);
	o.box(cx + 0.24, cy - 0.06, 0.62, 0.12, 0.1, 0.2, M_DARK);                     /* the holster */
	o.svg.push(curve(P(cx - 0.12, cy + 0.06, 0.55), P(cx - 0.14, cy + 0.12, -0.05), P(cx + 0.32, cy + 0.12, -0.05), P(cx + 0.3, cy + 0.04, 0.62),
		'fill:none;stroke:#1d2427;stroke-width:2.4;stroke-linecap:round'));
	o.target = P(cx, cy, 1.35);
	return o;
}
function drawCar(id, kind, cx, cy, face) {   /* an electric saloon: a low, rounded blue body with a fastback roof of glass, thin headlights and no grille, flat wheel covers, the charge light */
	var o, m = M_CAR, W = 0.36, RD = 0.055, ZS = 0.14, i, j, k, a, b, nx, nz, len, col, c, g, pr = [], q;
	/* its side view, tail to nose, as [along, height]: a smooth curve through these points */
	var ctl = [[-0.735, 0.14], [-0.78, 0.2], [-0.79, 0.3], [-0.765, 0.385], [-0.69, 0.425], [-0.57, 0.447], [-0.38, 0.532], [-0.2, 0.585], [-0.02, 0.6], [0.13, 0.582],
		[0.29, 0.512], [0.43, 0.432], [0.6, 0.392], [0.715, 0.35], [0.775, 0.29], [0.795, 0.215], [0.765, 0.14]];
	var XW = [-0.47, 0.48], ZW = 0.14, GX0 = -0.57, GX1 = 0.43;
	for (i = 0; i < ctl.length - 1; i++) for (j = 0; j < 4; j++) {   /* Catmull-Rom, four steps between each pair */
		var p0 = ctl[Math.max(0, i - 1)], p1 = ctl[i], p2 = ctl[i + 1], p3 = ctl[Math.min(ctl.length - 1, i + 2)], t = j / 4;
		pr.push([0, 1].map(function (d) { return 0.5 * (2 * p1[d] + (p2[d] - p0[d]) * t + (2 * p0[d] - 5 * p1[d] + 4 * p2[d] - p3[d]) * t * t + (3 * p1[d] - p0[d] - 3 * p2[d] + p3[d]) * t * t * t); }));
	}
	pr.push(ctl[ctl.length - 1]);
	var wy = function (x) { var f = Math.max(0, (x - 0.52) / 0.275), r = Math.max(0, (-0.56 - x) / 0.23); return W - 0.085 * f * f - 0.06 * r * r; };   /* seen from above, it narrows to a round nose and tail */
	var rd = function (p) { return Math.max(0, Math.min(RD, (p[1] - ZS) * 0.5)); };                                                                     /* how far its top edge is rounded off */
	var S = function (p, s, dy, dz) { return P(cx + p[0], cy + s * (wy(p[0]) - (dy || 0)), p[1] - (dz || 0)); };   /* s: -1 the far side, 1 the near side; dy in from the side */
	var ring = function (x, r, a0, a1) { var ps = [], n = Math.max(2, Math.round(Math.abs(a1 - a0) / 15)), t, k; for (k = 0; k <= n; k++) { t = (a0 + (a1 - a0) * k / n) * Math.PI / 180; ps.push(P(cx + x + r * Math.cos(t), cy + W + 0.005, ZW + r * Math.sin(t))); } return ps; };
	var tone = function (nx) { return nx <= 0.08 ? m.t : nx < 0.5 ? mix(m.t, (nx - 0.08) / 0.42, m.l) : mix(m.l, (nx - 0.5) / 0.5, m.r); };
	var fill = function (c, sw) { return 'fill:' + c + ';stroke:' + c + ';stroke-width:' + (sw || 0.6) + ';stroke-linejoin:round'; };
	o = new Obj(id, cx, cy, 0.66);
	o.shadow.push([cx - 0.76, cy - W, 1.53, 2 * W, 0.3, -0.13]);
	XW.forEach(function (x) { o.box(cx + x - 0.13, cy - W - 0.03, 0, 0.26, 0.08, 0.27, M_BLACK, { rim: false, track: false }); });   /* the far wheels, mostly hidden */
	for (i = 0; i < pr.length - 1; i++) {   /* the body's skin, tail to nose: each strip takes its tone from the way it faces, and its near edge is rounded over into the side */
		a = pr[i]; b = pr[i + 1]; len = Math.sqrt((b[0] - a[0]) * (b[0] - a[0]) + (b[1] - a[1]) * (b[1] - a[1])); nx = (a[1] - b[1]) / len; nz = (b[0] - a[0]) / len;
		if (nx + nz <= 0) continue;
		col = tone(nx);
		o.svg.push(poly([S(a, -1), S(b, -1), S(b, 1, rd(b)), S(a, 1, rd(a))], fill(col)));
		o.svg.push(poly([S(a, 1, rd(a)), S(b, 1, rd(b)), S(b, 1, 0, rd(b)), S(a, 1, 0, rd(a))], fill(mix(col, 0.55, m.l))));
	}
	q = pr.filter(function (p) { return p[0] >= GX0 - 0.001 && p[0] <= GX1 + 0.001 && p[1] > 0.42; });
	for (i = 0; i < q.length - 1; i++) {   /* one sweep of glass: the rear window, the roof, the windscreen */
		a = q[i]; b = q[i + 1]; nx = (a[1] - b[1]) / Math.sqrt((b[0] - a[0]) * (b[0] - a[0]) + (b[1] - a[1]) * (b[1] - a[1]));
		col = nx < -0.08 ? mix('#2a3d48', Math.min(1, (-nx - 0.08) / 0.3), '#3d5769') : mix('#2a3d48', Math.min(1, Math.max(0, nx - 0.08) / 0.4), '#1c2c36');
		o.svg.push(poly([S(a, -1, 0.085), S(b, -1, 0.085), S(b, 1, 0.095), S(a, 1, 0.095)], fill(col, 0.5)));
	}
	o.svg.push(pline(q.map(function (p) { return S(p, -1, 0.085); }).concat(q.slice().reverse().map(function (p) { return S(p, 1, 0.095); }), [S(q[0], -1, 0.085)]), 'fill:none;stroke:#0d1214;stroke-width:.6;stroke-linejoin:round'));
	[-0.38, 0.13].forEach(function (x) { c = q.filter(function (p) { return Math.abs(p[0] - x) < 0.001; })[0]; if (c) o.svg.push(pline([S(c, -1, 0.085), S(c, 1, 0.095)], 'fill:none;stroke:' + m.l + ';stroke-width:' + px(0.9))); });   /* the roof's two cross bars */
	c = q.filter(function (p) { return p[0] >= 0.13 - 0.001; });
	o.svg.push(poly([S(c[0], -1, 0.14), S(c[0], -1, 0.34), S(c[c.length - 1], -1, 0.2), S(c[c.length - 1], -1, 0.1)], 'fill:#ffffff;opacity:.1'));   /* a glint on the windscreen */
	o.svg.push(pline(pr.filter(function (p, k) { return k >= 12; }).map(function (p) { return S(p, -1); }), 'fill:none;stroke:' + m.e + ';stroke-width:.7;stroke-linejoin:round'));
	/* the nose: two thin lights that wrap round its corners, a slim air slot low down */
	c = pr.filter(function (p) { return p[0] > 0.7 && p[1] <= 0.34 && p[1] >= 0.3; });
	[-1, 1].forEach(function (s) { o.svg.push(poly(c.map(function (p) { return S(p, s, 0.035); }).concat(c.slice().reverse().map(function (p) { return S(p, s, 0.25); })), fill('#fff3cf', 0.4))); });
	c = pr.filter(function (p) { return p[0] > 0.7 && p[1] <= 0.215 && p[1] >= 0.165; });
	o.svg.push(poly(c.map(function (p) { return S(p, -1, 0.14); }).concat(c.slice().reverse().map(function (p) { return S(p, 1, 0.14); })), 'fill:' + m.d));
	/* the near side: one shape under the rounded edge, with its two wheel arches cut out */
	g = pr.map(function (p) { return S(p, 1, 0, rd(p)); }).concat([P(cx + XW[1] + 0.175, cy + W, ZW)], ring(XW[1], 0.175, 0, 180), ring(XW[0], 0.175, 0, 180), [P(cx + XW[0] - 0.175, cy + W, ZW)]);
	XW.forEach(function (x) { o.svg.push(poly(ring(x, 0.18, 0, 180), 'fill:#11181b')); });
	o.svg.push(poly(g, 'fill:' + m.l + ';stroke:' + m.e + ';stroke-width:.7;stroke-linejoin:round'));
	[0.66, 0.71, 0.75].forEach(function (x) {   /* the side turns into the nose: darker, step by step */
		c = pr.filter(function (p) { return p[0] >= x; });
		o.svg.push(poly(c.map(function (p) { return S(p, 1, 0, rd(p)); }).concat([P(cx + x, cy + wy(x), ZS)]), 'fill:' + m.r + ';opacity:.3'));
	});
	o.svg.push(poly([P(cx + XW[0] + 0.175, cy + W, 0.14), P(cx + XW[1] - 0.175, cy + W, 0.14), P(cx + XW[1] - 0.19, cy + W, 0.185), P(cx + XW[0] + 0.19, cy + W, 0.185)], 'fill:' + m.d + ';opacity:.55'));   /* the sill, in shade */
	XW.forEach(function (x) { o.svg.push(pline(ring(x, 0.185, 35, 150), 'fill:none;stroke:' + m.hi2 + ';stroke-width:.8;stroke-linecap:round')); });                                                  /* the arches' lips */
	o.svg.push(pline(pr.filter(function (p) { return p[0] > -0.74 && p[0] < 0.74 && p[1] > 0.36; }).map(function (p) { return S(p, 1, rd(p) * 0.5, rd(p) * 0.3); }), 'fill:none;stroke:' + m.hi + ';stroke-width:1;stroke-linecap:round;stroke-linejoin:round'));
	o.svg.push(pline([P(cx - 0.7, cy + W, 0.335), P(cx + 0.66, cy + W, 0.325)], 'fill:none;stroke:' + m.hi2 + ';stroke-width:.8;stroke-linecap:round'));   /* the crease along its shoulder */
	c = pr.filter(function (p) { return p[0] >= -0.47 && p[0] <= 0.365 && p[1] > 0.44; }).map(function (p) { return P(cx + p[0] * 0.985, cy + W, p[1] - RD - 0.012); });
	c = c.concat([P(cx + 0.345, cy + W, 0.412), P(cx - 0.4, cy + W, 0.412), P(cx - 0.46, cy + W, 0.425)]);
	o.svg.push(poly(c, 'fill:#1b2a33;stroke:#0d1214;stroke-width:.5;stroke-linejoin:round'));   /* the side windows */
	o.svg.push(poly([P(cx - 0.3, cy + W, 0.5), P(cx - 0.17, cy + W, 0.53), P(cx - 0.3, cy + W, 0.418), P(cx - 0.39, cy + W, 0.418)], 'fill:#ffffff;opacity:.09'));
	o.svg.push(pline([P(cx - 0.03, cy + W, 0.535), P(cx - 0.03, cy + W, 0.412)], 'fill:none;stroke:' + m.l + ';stroke-width:' + px(0.9)));               /* the pillar between them */
	o.svg.push(pline([P(cx - 0.03, cy + W, 0.405), P(cx - 0.04, cy + W, 0.2)], 'fill:none;stroke:' + m.e + ';stroke-width:.5;opacity:.6'));
	[-0.12, 0.25].forEach(function (x) { o.svg.push(pline([P(cx + x, cy + W, 0.372), P(cx + x + 0.07, cy + W, 0.372)], 'fill:none;stroke:' + m.d + ';stroke-width:.9;stroke-linecap:round')); });   /* flush door handles */
	XW.forEach(function (x) {   /* the near wheels: a tyre, a flat cover with its slots */
		o.svg.push(poly(ring(x, 0.14, 0, 360), 'fill:#1d2427;stroke:#0b1012;stroke-width:.7'), poly(ring(x, 0.098, 0, 360), 'fill:#9aa5a9;stroke:#56646a;stroke-width:.5'));
		[18, 90, 162, 234, 306].forEach(function (t) { o.svg.push(pline([ring(x, 0.04, t, t)[0], ring(x, 0.08, t + 22, t + 22)[0]], 'fill:none;stroke:#3b484e;stroke-width:' + px(0.6) + ';stroke-linecap:round')); });
		o.svg.push(poly(ring(x, 0.028, 0, 360), 'fill:#2c363a'));
	});
	c = P(cx - 0.65, cy + W, 0.37); g = px(0.9);   /* charging: a green light by the charge port */
	o.svg.push('<circle cx="' + n1(c[0]) + '" cy="' + n1(c[1]) + '" r="' + n1(g * 2.1) + '" style="fill:#3ddc97;opacity:.28"/>',
		'<circle cx="' + n1(c[0]) + '" cy="' + n1(c[1]) + '" r="' + g + '" class="df-a df-led" style="fill:#3ddc97;animation-duration:1.6s"/>');
	pr.forEach(function (p) { o.pts.push(S(p, -1), S(p, 1)); });
	o.pts = o.pts.concat(ring(XW[0], 0.14, 180, 360), ring(XW[1], 0.14, 180, 360));
	o.target = P(cx, cy, 0.66);
	return o;
}
function drawSolar(id, kind, cx, cy, face) {   /* solar and a home battery: a battery tower with its charge level, a panel tilted to the sun */
	var o, a, b, c, d, i, f;
	o = new Obj(id, cx, cy, 1.2);
	o.box(cx + 0.05, cy - 0.32, 0, 0.6, 0.42, 1.15, M_WHITE, { ao: true, shadow: true });
	for (i = 0; i < 4; i++) o.face('L', 0.32, 0.34 + i * 0.12, 0.68, 0.42 + i * 0.12, 'fill:' + (i < 3 ? '#3ddc97' : '#56646a'));
	o.led('L', 0.5, 0.9, DN, 0, 0, 0.8);
	o.svg.push(pline([P(cx - 0.45, cy + 0.05, 0), P(cx - 0.45, cy + 0.05, 0.42)], 'fill:none;stroke:#56646a;stroke-width:1.6'));   /* its leg */
	a = P(cx - 0.85, cy + 0.42, 0.1); b = P(cx - 0.05, cy + 0.42, 0.1); c = P(cx - 0.05, cy - 0.16, 0.66); d = P(cx - 0.85, cy - 0.16, 0.66);
	o.svg.push(poly([a, b, c, d], 'fill:#1d3a5c;stroke:#8f9a9e;stroke-width:.8'));
	f = function (p, q, t) { return [p[0] + (q[0] - p[0]) * t, p[1] + (q[1] - p[1]) * t]; };
	[0.25, 0.5, 0.75].forEach(function (t) { o.svg.push(pline([f(a, b, t), f(d, c, t)], 'fill:none;stroke:rgba(159,214,255,.45);stroke-width:.7')); });
	[0.5].forEach(function (t) { o.svg.push(pline([f(a, d, t), f(b, c, t)], 'fill:none;stroke:rgba(159,214,255,.45);stroke-width:.7')); });
	o.svg.push(poly([f(d, c, 0.08), f(d, c, 0.4), f(f(a, d, 0.62), f(b, c, 0.62), 0.3)], 'fill:#ffffff;opacity:.1'));
	o.pts.push(a, b, c, d);
	o.target = P(cx + 0.2, cy, 1.2);
	return o;
}
function drawMower(id, kind, cx, cy, face) {   /* a robot lawn mower: a low body, its green shell and red stop button, a few blades of grass */
	var o;
	o = new Obj(id, cx, cy, 0.45);
	[[cx - 0.62, cy + 0.42], [cx + 0.66, cy - 0.1], [cx + 0.1, cy + 0.5], [cx - 0.2, cy + 0.55]].forEach(function (g) {
		o.svg.push(pline([P(g[0], g[1], 0), P(g[0] - 0.03, g[1], 0.13)], 'fill:none;stroke:#5fa04a;stroke-width:1.3;stroke-linecap:round'), pline([P(g[0] + 0.05, g[1], 0), P(g[0] + 0.09, g[1], 0.1)], 'fill:none;stroke:#5fa04a;stroke-width:1.3;stroke-linecap:round')); });
	[cx - 0.48, cx + 0.22].forEach(function (x) { o.box(x, cy - 0.44, 0, 0.26, 0.08, 0.24, M_BLACK, { rim: false }); });
	o.box(cx - 0.6, cy - 0.38, 0.06, 1.2, 0.76, 0.18, M_BODY, { ao: true, shadow: true });
	o.face('R', 0.1, 0.3, 0.9, 0.6, 'fill:#20282b');                              /* its bumper */
	o.box(cx - 0.46, cy - 0.3, 0.24, 0.86, 0.6, 0.1, M_GRASS);
	o.disc(cx + 0.06, cy - 0.02, 0.34, 0.1, 0.05, M_RED, 'ar-cd', { track: false });
	[cx - 0.48, cx + 0.22].forEach(function (x) { o.box(x, cy + 0.36, 0, 0.26, 0.08, 0.24, M_BLACK, { rim: false }); o.face('L', 0.3, 0.3, 0.7, 0.7, 'fill:#56646a'); });
	o.led('L', 0.88, 0.5, '#3ddc97', 2.4, 0, 0.8, [cx - 0.6, cy - 0.38, 0.06, 1.2, 0.76, 0.18]);
	o.target = P(cx, cy, 0.45);
	return o;
}
function drawVr(id, kind, cx, cy, face) {   /* a headset for mixed reality: a curved visor of dark glass in a thin aluminium frame, a soft knitted band behind */
	var o, FI = 22 * Math.PI / 180, RO = 0.57, RI = 0.47, RB = 0.45, TM = 68, ZB = 0.05, ZT = 0.47, ZM = 0.27, C = [cx - 0.08 * Math.sin(FI), cy - 0.08 * Math.cos(FI)];
	var T0 = -43 - 22, i, t, q = [], c, g, front, glass;
	var at = function (r, t, z) { var a = FI + t * Math.PI / 180; return P(C[0] + r * Math.sin(a), C[1] + r * Math.cos(a), z); };   /* t: degrees round the head, 0 = straight ahead */
	var depth = function (t) { var a = FI + t * Math.PI / 180; return Math.sin(a) + Math.cos(a); };                                /* > 0: that side faces us */
	var top = function (t) { var s = (Math.abs(t) / TM - 0.72) / 0.28; return ZT - (s > 0 ? 0.11 * (1 - Math.sqrt(1 - s * s)) : 0); };
	var bot = function (t) { var s = (Math.abs(t) / TM - 0.72) / 0.28; return ZB + (s > 0 ? 0.11 * (1 - Math.sqrt(1 - s * s)) : 0) + 0.085 * Math.exp(-t * t / 160); };   /* a notch for the nose */
	var edge = function (r, f, t0, t1, inset) { var ps = [], k, n = Math.round(Math.abs(t1 - t0) / 6), tt; for (k = 0; k <= n; k++) { tt = t0 + (t1 - t0) * k / n; ps.push(at(r, tt, f(tt) + (inset || 0))); } return ps; };
	var half = function (t) { var s = Math.min(1, Math.max(0, (Math.abs(t) - 78) / 50)); return 0.04 + 0.085 * s * s * (3 - 2 * s); };   /* the band: a slim arm at the visor, wide at the back of the head */
	o = new Obj(id, cx, cy, 0.5);
	o.shadow.push([C[0] - 0.45, C[1] - 0.42, 0.95, 0.9, 0.28, -0.12]);
	for (t = TM; t < 360 - TM; t += 8) q.push(t);
	q.sort(function (a, b) { return depth(a + 4) - depth(b + 4); });
	q.forEach(function (t) {   /* the band, far side first: we see its inside there, its knitted outside nearer to us */
		var out = depth(t + 4) > 0, col = out ? mix('#dfe4e6', 0.5 - 0.5 * Math.cos((FI * 180 / Math.PI + t + 4 - 45) * Math.PI / 180), '#aab4b8') : '#8a959a';
		var ps = [at(RB, t, ZM - half(t)), at(RB, t + 8, ZM - half(t + 8)), at(RB, t + 8, ZM + half(t + 8)), at(RB, t, ZM + half(t))];
		o.svg.push(poly(ps, 'fill:' + col + ';stroke:' + (out ? '#b4bdc1' : '#7b878c') + ';stroke-width:.5;stroke-linejoin:round'));
		o.pts = o.pts.concat(ps);
	});
	o.svg.push(poly(edge(RI, top, -TM, TM, -0.05).concat(edge(RI - 0.07, top, TM, -TM, -0.05)), 'fill:#56646a;stroke:#3b484e;stroke-width:.5;stroke-linejoin:round'));   /* the cushion against the face */
	o.svg.push(poly(edge(RO, top, -TM, TM).concat(edge(RI, top, TM, -TM)), 'fill:' + M_ALU.t + ';stroke:' + M_ALU.e + ';stroke-width:.7;stroke-linejoin:round'));   /* the frame's top */
	front = edge(RO, top, T0, TM).concat(edge(RO, bot, TM, T0));
	o.svg.push(poly(front, 'fill:' + M_ALU.l + ';stroke:' + M_ALU.e + ';stroke-width:.7;stroke-linejoin:round'));                                                    /* the frame, round the glass */
	glass = edge(RO, top, T0 + 2, TM - 5, -0.03).concat(edge(RO, bot, TM - 5, T0 + 2, 0.03));
	o.svg.push(poly(glass, 'fill:#0e1519;stroke:#05080a;stroke-width:.5;stroke-linejoin:round'));                                                                    /* the glass */
	o.svg.push(poly(edge(RO, top, T0 + 2, TM - 5, -0.03).concat(edge(RO, function (t) { return 0.5 * (top(t) + bot(t)) + 0.03; }, TM - 5, T0 + 2)), 'fill:#5aa9d6;opacity:.2'));   /* the sky in it, brighter to the top */
	o.svg.push(poly(edge(RO, top, T0 + 2, TM - 5, -0.03).concat(edge(RO, top, TM - 5, T0 + 2, -0.115)), 'fill:#9fd6ff;opacity:.16'));
	o.svg.push(poly(edge(RO, top, -40, -22, -0.05).concat(edge(RO, bot, -30, -48, 0.05)), 'fill:#ffffff;opacity:.13'));                                              /* a glint across it */
	o.svg.push(pline(edge(RO, top, T0 + 8, 10, -0.066), 'fill:none;stroke:rgba(255,255,255,.6);stroke-width:' + px(0.8) + ';stroke-linecap:round'));
	o.svg.push(pline(edge(RO, bot, 30, TM - 12, 0.06), 'fill:none;stroke:rgba(255,255,255,.22);stroke-width:' + px(0.7) + ';stroke-linecap:round'));
	o.svg.push(pline(edge(RO, top, T0 + 1, TM), 'fill:none;stroke:' + M_ALU.hi + ';stroke-width:1;stroke-linecap:round;stroke-linejoin:round'));
	c = at(0.52, 40, ZT + 0.012); o.svg.push(ell(c, 0.034, 'fill:' + M_ALU.l + ';stroke:' + M_ALU.e + ';stroke-width:.6'));                                           /* a dial and a button on top */
	o.svg.push(pline([at(0.52, -32, ZT + 0.008), at(0.52, -22, ZT + 0.008)], 'fill:none;stroke:' + M_ALU.r + ';stroke-width:' + px(1.2) + ';stroke-linecap:round'));
	c = at(RO, 46, bot(46) + 0.075); g = px(0.7);
	o.svg.push('<circle cx="' + n1(c[0]) + '" cy="' + n1(c[1]) + '" r="' + n1(g * 2.1) + '" style="fill:' + DN + ';opacity:.28"/>',
		'<circle cx="' + n1(c[0]) + '" cy="' + n1(c[1]) + '" r="' + g + '" class="df-a df-led" style="fill:' + DN + ';animation-duration:2.6s"/>');
	o.pts = o.pts.concat(front, edge(RI, top, T0, TM));
	o.target = P(cx, cy, 0.5);
	return o;
}
function drawProjector(id, kind, cx, cy, face) {   /* a projector: a white box, its lens and a soft beam forward */
	var o, l, r;
	o = new Obj(id, cx, cy, 0.42);
	o.box(cx - 0.42, cy - 0.32, 0, 0.84, 0.64, 0.32, M_WHITE, { ao: true, shadow: true });
	[0.25, 0.4, 0.55, 0.7].forEach(function (u) { o.line('R', u, 0.3, u, 0.75, '#9aa5a9', 1); });
	o.face('L', 0.08, 0.35, 0.4, 0.65, 'fill:#aab4b8');
	l = o.fp('L', 0.7, 0.5); r = px(5.5);
	o.svg.push(poly([l, P(cx - 0.12, cy + 1.05, 0.5), P(cx + 0.46, cy + 1.05, -0.02)], 'fill:' + DNT + ';opacity:.13'));
	o.pts.push(P(cx - 0.12, cy + 1.05, 0.5), P(cx + 0.46, cy + 1.05, -0.02));   /* its beam */
	o.svg.push('<circle cx="' + n1(l[0]) + '" cy="' + n1(l[1]) + '" r="' + r + '" style="fill:#141b1e;stroke:#56646a;stroke-width:1.2"/>',
		'<circle cx="' + n1(l[0]) + '" cy="' + n1(l[1]) + '" r="' + px(2.6) + '" style="fill:' + DN + ';opacity:.85"/>');
	o.led('T', 0.85, 0.2, '#3ddc97', 0, 0, 0.8);
	o.target = P(cx, cy, 0.42);
	return o;
}
function drawGarage(id, kind, cx, cy, face) {   /* a garage door: a sectional door in a piece of wall, the opener's box above it */
	var o;
	o = new Obj(id, cx, cy, 1.3);
	o.box(cx - 0.6, cy - 0.2, 0, 1.2, 0.14, 1.25, M_WALL, { shadow: true });
	o.face('L', 0.1, 0, 0.9, 0.76, 'fill:#aab4b8;stroke:#7f8a8e;stroke-width:.8');
	[0.19, 0.38, 0.57].forEach(function (v) { o.line('L', 0.1, v, 0.9, v, '#7f8a8e', 1); });
	o.line('L', 0.44, 0.1, 0.56, 0.1, '#56646a', 1.4);
	o.box(cx - 0.12, cy - 0.06, 1.0, 0.24, 0.08, 0.14, M_DARK);
	o.led('L', 0.5, 0.5, '#3ddc97', 2.8, 0, 0.8);
	o.target = P(cx, cy, 1.3);
	return o;
}
function drawPrinter3d(id, kind, cx, cy, face) {   /* a 3D printer: an open frame, the bed with a print on it, the head on its gantry */
	var o;
	o = new Obj(id, cx, cy, 1.15);
	o.box(cx - 0.45, cy - 0.45, 0, 0.9, 0.9, 0.14, M_DARK, { ao: true, shadow: true });
	o.box(cx - 0.36, cy - 0.36, 0.14, 0.72, 0.72, 0.03, M_METAL, { rim: false });
	[cx - 0.45, cx + 0.39].forEach(function (x) { o.box(x, cy - 0.36, 0.14, 0.06, 0.06, 0.96, M_BODY, { rim: false }); });
	o.box(cx - 0.45, cy - 0.36, 1.06, 0.9, 0.06, 0.06, M_BODY);
	o.box(cx - 0.45, cy - 0.33, 0.62, 0.9, 0.04, 0.04, M_METAL, { rim: false });
	o.box(cx - 0.11, cy - 0.06, 0.17, 0.22, 0.22, 0.22, M_PRINT);
	o.box(cx - 0.08, cy - 0.29, 0.5, 0.16, 0.18, 0.2, M_BLACK);
	o.led('L', 0.5, 0.7, ACC, 1.4, 0, 0.8);
	o.svg.push(pline([P(cx, cy - 0.2, 0.5), P(cx, cy - 0.2, 0.42)], 'fill:none;stroke:#c9a400;stroke-width:1.4'));
	o.target = P(cx, cy, 1.15);
	return o;
}
function drawDisplay(id, kind, cx, cy, face) {   /* a smart display (Echo Show, Nest Hub): a screen on a fabric speaker base */
	var o;
	o = new Obj(id, cx, cy, 0.8);
	o.box(cx - 0.42, cy - 0.2, 0, 0.84, 0.38, 0.22, M_DARK, { shadow: true });
	[0.3, 0.6].forEach(function (v) { o.line('L', 0.05, v, 0.95, v, '#1f2629', 1.1); });
	o.box(cx - 0.42, cy - 0.16, 0.22, 0.84, 0.07, 0.54, M_BLACK, { shadow: true });
	o.screen('L', 'ar-scr3', true);
	o.target = P(cx, cy, 0.8);
	return o;
}
function drawBlinds(id, kind, cx, cy, face) {   /* smart blinds: a window in a piece of wall, the blind half down, its motor rail on top */
	var o;
	o = new Obj(id, cx, cy, 1.45);
	o.box(cx - 0.5, cy - 0.2, 0, 1.0, 0.14, 1.4, M_WALL, { shadow: true });
	o.face('L', 0.15, 0.2, 0.85, 0.86, 'fill:#355a70;stroke:#8f9a9e;stroke-width:.8');
	o.line('L', 0.5, 0.2, 0.5, 0.48, '#8f9a9e', 0.8);
	o.face('L', 0.15, 0.48, 0.85, 0.86, 'fill:#d3dadc');
	[0.56, 0.64, 0.72, 0.8].forEach(function (v) { o.line('L', 0.15, v, 0.85, v, '#9aa5a9', 0.9); });
	o.line('L', 0.15, 0.48, 0.85, 0.48, '#7f8a8e', 1.5);
	o.box(cx - 0.38, cy - 0.06, 1.22, 0.76, 0.07, 0.08, M_WHITE);
	o.led('L', 0.92, 0.5, '#3ddc97', 0, 0, 0.7);
	o.target = P(cx, cy, 1.45);
	return o;
}
function drawSprinkler(id, kind, cx, cy, face) {   /* a sprinkler: a patch of lawn, the pop-up head spraying both ways, its controller */
	var o, t, w = 'fill:none;stroke:' + DN + ';stroke-opacity:.8;stroke-width:1.5;stroke-dasharray:2 3;stroke-linecap:round';
	o = new Obj(id, cx, cy, 0.62);
	o.disc(cx, cy, 0, 0.58, 0.03, M_GRASS, 'ar-cd', { shadow: true });
	o.box(cx - 0.44, cy - 0.44, 0.03, 0.22, 0.12, 0.38, M_WHITE, { shadow: true });   /* its controller */
	o.led('L', 0.5, 0.75, '#3ddc97', 2.4, 0, 0.8);
	o.disc(cx, cy, 0.03, 0.09, 0.05, M_DARK, 'ar-cd', { track: false });
	o.box(cx - 0.03, cy - 0.03, 0.08, 0.06, 0.06, 0.22, M_METAL, { rim: false });
	t = P(cx, cy, 0.32);
	o.svg.push(curve(t, P(cx - 0.05, cy + 0.15, 0.85), P(cx - 0.1, cy + 0.42, 0.5), P(cx - 0.1, cy + 0.55, 0.06), w),
		curve(t, P(cx + 0.15, cy - 0.05, 0.85), P(cx + 0.42, cy - 0.1, 0.5), P(cx + 0.55, cy - 0.1, 0.06), w));
	o.pts.push(P(cx, cy, 0.62));
	o.target = P(cx, cy, 0.62);
	return o;
}
function drawPet(id, kind, cx, cy, face) {   /* a pet feeder: a white hopper with food behind its window, a bowl in front */
	var o;
	o = new Obj(id, cx, cy, 0.85);
	o.box(cx - 0.3, cy - 0.42, 0, 0.6, 0.45, 0.8, M_WHITE, { ao: true, shadow: true });
	o.face('L', 0.2, 0.46, 0.8, 0.86, 'fill:#b5793d;fill-opacity:.75;stroke:#8f9a9e;stroke-width:.6');
	o.led('L', 0.5, 0.3, '#3ddc97', 0, 0, 0.8);
	o.disc(cx, cy + 0.32, 0, 0.22, 0.09, M_WHITE, 'ar-cw', { shadow: true });
	o.svg.push(ell(P(cx, cy + 0.32, 0.09), 0.15, 'fill:#8a5a2b'));
	o.target = P(cx, cy - 0.1, 0.85);
	return o;
}
function drawFitness(id, kind, cx, cy, face) {   /* fitness equipment: a treadmill, its belt, two uprights and the console with a screen */
	var o;
	o = new Obj(id, cx, cy, 1.05);
	o.box(cx - 0.75, cy - 0.3, 0.02, 1.3, 0.6, 0.14, M_DARK, { ao: true, shadow: true });
	o.face('T', 0.03, 0.14, 0.97, 0.86, 'fill:#141b1e');
	[cx + 0.42].forEach(function (x) { o.box(x, cy - 0.3, 0.16, 0.06, 0.06, 0.78, M_METAL, { rim: false }); o.box(x, cy + 0.24, 0.16, 0.06, 0.06, 0.78, M_METAL, { rim: false }); });
	o.box(cx + 0.38, cy - 0.32, 0.94, 0.16, 0.64, 0.1, M_BLACK, { shadow: true });
	o.face('T', 0.15, 0.2, 0.85, 0.8, 'fill:url(#ar-scr2)');
	o.led('L', 0.5, 0.5, '#3ddc97', 0, 0, 0.7, [cx - 0.75, cy - 0.3, 0.02, 1.3, 0.6, 0.14]);
	o.target = P(cx, cy, 1.05);
	return o;
}
function drawIot(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 0.42);
	o.box(cx - 0.21, cy - 0.21, 0, 0.42, 0.42, 0.42, M_WHITE, { shadow: true });
	o.face('T', 0.3, 0.3, 0.7, 0.7, 'fill:#aeb8bb');
	o.led('L', 0.5, 0.55, ACC, 2.6 + (hash(id) % 10) / 4, -(hash(id) % 7) / 3, 1.2);
	o.target = P(cx, cy, 0.5);
	return o;
}
function drawSwitch(id, kind, cx, cy, face) {
	var o, b;
	o = new Obj(id, cx, cy, 0.3);
	o.box(cx - 0.8, cy - 0.4, 0, 1.6, 0.8, 0.24, M_BODY, { shadow: true });
	b = o.last;
	for (var i = 0; i < 5; i++) { var u = 0.1 + i * 0.165; o.face('L', u, 0.22, u + 0.11, 0.7, 'fill:#11181b;stroke:#c9a400;stroke-width:.7', b); o.led('L', u + 0.055, 0.86, '#3ddc97', i % 2 ? 0.8 : 0, -i * 0.2, 0.8, b); }
	o.target = P(cx, cy, 0.3);
	return o;
}
function drawConsole(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 0.3);
	o.box(cx - 0.6, cy - 0.42, 0, 1.2, 0.84, 0.24, M_BLACK, { shadow: true });
	o.line('L', 0.08, 0.5, 0.92, 0.5, DN, 1.2);
	o.face('T', 0.1, 0.12, 0.9, 0.88, 'fill:none;stroke:rgba(255,255,255,.14);stroke-width:.8');
	o.target = P(cx, cy, 0.32);
	return o;
}
function drawGeneric(id, kind, cx, cy, face) {
	var o;
	o = new Obj(id, cx, cy, 0.45);
	o.box(cx - 0.45, cy - 0.35, 0, 0.9, 0.7, 0.4, M_DARK, { ao: true, shadow: true });
	o.face('T', 0.15, 0.18, 0.85, 0.82, 'fill:none;stroke:rgba(255,255,255,.14);stroke-width:.8');
	o.led('L', 0.24, 0.6, '#3ddc97', 1.9 + (hash(id) % 10) / 5, 0, 1.1);
	o.line('L', 0.4, 0.6, 0.85, 0.6, 'rgba(255,255,255,.18)', 1.2);
	o.target = P(cx, cy, 0.46);
	return o;
}
var DRAW = {
	tv: drawTv, laptop: drawLaptop, phone: drawPhone, tablet: drawTablet, nas: drawNas, desktop: drawDesktop, mac: drawMac, light: drawLight, strip: drawStrip, boiler: drawBoiler,
	air: drawAir, speaker: drawSpeaker, printer: drawPrinter, watch: drawWatch, camera: drawCamera, streamer: drawStreamer, soundbar: drawSoundbar,
	doorbell: drawDoorbellLock, lock: drawDoorbellLock, sensor: drawSensorThermostat, thermostat: drawSensorThermostat, plug: drawPlug, hub: drawHub,
	vacuum: drawVacuum, appliance: drawAppliance, washer: drawAppliance, dryer: drawAppliance, dishwasher: drawAppliance, iot: drawIot, switch: drawSwitch, console: drawConsole, generic: drawGeneric,
	pi: drawPi, stick: drawStick, smartspeaker: drawSmartSpeaker, purifier: drawPurifier, wallswitch: drawWallSwitch, contact: drawContact,
	charger: drawCharger, car: drawCar, solar: drawSolar, mower: drawMower, vr: drawVr, projector: drawProjector, garage: drawGarage, printer3d: drawPrinter3d,
	display: drawDisplay, blinds: drawBlinds, sprinkler: drawSprinkler, pet: drawPet, fitness: drawFitness
};
/* Devices on the map: one drawing per kind, at (cx, cy) on the floor, facing left (the default) or right.
   Kinds without a drawing of their own get the generic box. */
function objDevice(id, kind, cx, cy, face) {
	var draw = kind === 'tv' && face === 'R' ? drawTvSide : (DRAW[kind] || drawGeneric);
	return draw(id, kind, cx, cy, face);
}
function objTray(cx, cy) {
	var o = new Obj('more', cx, cy, 0.36);
	o.box(cx - 0.9, cy - 0.7, 0, 1.8, 1.4, 0.1, M_DARK, { shadow: true });
	var toks = [];
	for (var i = 0; i < 3; i++) for (var j = 0; j < 2; j++) toks.push([cx - 0.72 + i * 0.5, cy - 0.52 + j * 0.56, (i + j) % 2]);
	toks.sort(function (a, b) { return a[0] + a[1] - b[0] - b[1]; });
	toks.forEach(function (t) { o.box(t[0], t[1], 0.1, 0.34, 0.34, 0.2, t[2] ? M_WHITE : M_METAL); });
	o.target = P(cx, cy, 0.38);
	return o;
}

/* Where things go. The router sits in the middle; up to two AiMesh nodes (three in the expanded view) get a zone of their
   own, each with stands for its busiest clients (with more nodes, the busiest get the zones: pickNodes); the router's busiest Wi-Fi and wired clients get stands
   around it; everything else goes on the "+N more" tray. Stands are sticky, so devices don't jump. A stand is only used
   where the device's drawing overlaps no other and its label fits next to it (fitStands), so a crowded zone shows fewer. */
var NODE_SLOTS = [
	{ cx: 11.55, cy: 0.95, zone: [10.4, 0, 18, 6.4], text: [10.7, 6.05], dev: [{ cx: 16.98, cy: 1.9, face: 'R' }, { cx: 16.4, cy: 4.45 }, { cx: 13.9, cy: 4.75 }] },
	{ cx: 1.3, cy: 9.6, zone: [0, 8.3, 5.3, 14], text: [0.35, 13.6], dev: [{ cx: 3.55, cy: 12.55 }, { cx: 1.35, cy: 12.55 }, { cx: 3.9, cy: 9.8 }] }
];
var WIFI_SLOTS = [{ cx: 14.4, cy: 10.6 }, { cx: 16.6, cy: 7.4 }, { cx: 12.4, cy: 12.75 }, { cx: 10.9, cy: 9.9 }];
var WIRED_SLOTS = [
	{ cx: 8.25, cy: 13.18, route: [[8.0, 8.35], [8.0, 13.1]] },
	{ cx: 3.17, cy: 11.83, route: [[6.3, 8.35], [6.3, 11.83], [4.1, 11.83]], needsNoNodeB: true }
];
var TRAY = { cx: 1.7, cy: 5.3 };

/* ---------------------------------------------------------------- geometry
   The small view's numbers are the hand-placed ones above, so it does not move by a pixel. The expanded
   view grows the floor around the same core (internet terminal, router, WAN pipe keep their world
   coordinates; only the origin moves) and generates its stands from the floor size, nearest first. */
function geomSmall() {
	return { key: 's', big: false, U: 24, OX: 322, OY: 96, x0: 0, y0: 0, x1: 18, y1: 14, wx: 1.675, wy: 1.675, SW: 728, SH: 518, hit: 44,
		nodeSlots: NODE_SLOTS, wifiSlots: WIFI_SLOTS, wiredSlots: WIRED_SLOTS, tray: TRAY,
		flow: { x: { src: 80, rt: 190, link: 298, mesh: 434, dev: 516 }, rowLeft: 530, rowW: 190, rows: 8, rowMin: 44, target: 230, top: 88, limit: 508 } };
}
/* Five pipes, one per LAN port, so wired devices never land on the tray in the big view. Two lanes leave
   each collar on the router's front (the collars are wider there), one leaves its side. */
var BIG_WIRED = [
	{ cx: 8.25, cy: 13.18, route: [[8.0, 8.35], [8.0, 13.1]] },
	{ cx: 3.17, cy: 11.83, route: [[5.85, 8.35], [5.85, 11.83], [4.1, 11.83]] },
	{ cx: 12.4, cy: 10.6, route: [[8.45, 8.35], [8.45, 10.6], [11.4, 10.6]] },
	{ cx: 6.55, cy: 15.75, route: [[6.3, 8.35], [6.3, 15.65]] },
	{ cx: 12.6, cy: 7.25, route: [[8.75, 7.25], [11.6, 7.25]] }
];
/* w, h: the stage's size in pixels; nodes: how many AiMesh nodes get a zone (up to three) */
function geomBig(w, h, nodes) {
	var U = Math.max(24, Math.min(30, Math.round(h / 28))), cu = CC * U;
	var n = Math.min(Math.floor((w - 64) / cu), Math.floor((h - 134) * 2 / U));   /* floor cells across both axes that fit */
	n = Math.max(32, Math.min(n, 72));   /* as big as the stage takes: room between the devices */
	var fx = Math.round(n * 9 / 16), fy = n - fx;                                     /* the small floor is 18 × 14 */
	var x0 = -Math.round((fx - 18) * 0.4) || 0, y0 = -Math.round((fy - 14) * 0.4) || 0;
	var g = { big: true, U: U, x0: x0, y0: y0, x1: x0 + fx, y1: y0 + fy, wx: x0 + 1.675, wy: y0 + 1.675, SW: w, SH: h, hit: 56, nodes: Math.min(nodes || 0, 3), tray: TRAY };
	g.OX = Math.round((w - n * cu) / 2 + (g.y1 - x0) * cu);   /* the floor centred across the stage */
	g.OY = 96 - Math.round((x0 + y0) * U / 2);
	g.key = 'b' + U + 'x' + fx + 'x' + fy + 'n' + g.nodes + 'w' + w + 'h' + h;
	var keep = G;
	G = g;   /* genSlots projects points to test them against the overlays */
	try { genSlots(g); } finally { G = keep; }
	g.flow = flowGeom(w, h);
	return g;
}
/* the internet terminal and its pipe to the router, on the floor (stands keep off them) */
function wanArea(g) { return [[g.wx - 1.275, g.wy - 1.075, g.wx + 1.525, g.wy + 1.225], [g.wx + 1.525, g.wy - 0.775, 7.9, g.wy + 0.825], [6.3, g.wy + 0.825, 7.9, 4.8]]; }
function wanRoute() { return [[G.wx + 0.625, G.wy], [7.1, G.wy], [7.1, 6.0]]; }
function box2(a, b, pad) { return [Math.min(a[0], b[0]) - pad, Math.min(a[1], b[1]) - pad, Math.max(a[0], b[0]) + pad, Math.max(a[1], b[1]) + pad]; }
var HUB_HOLD = { busy: 1, wait: 1, down: 1, crash: 1 };   /* a node's states that don't end a switch drawn in front of it (see buildNet) */
var RT_AREA = [3.9, 4.3, 10.3, 9.9];   /* the router and its base plate, with half a cell of room */
var RT_PLATE = [5.3, 5.7, 8.9, 8.5];   /* its plate */
/* Where a switch that nodes are on stands: by a corner of the router's plate, in the room kept round it, clear of the router's
   own pipes (the internet's from the back, its ports' from the front and the right side); a short cable from the router */
var HUB_SPOTS = [   /* not behind it: the router hides what stands there */
	{ cx: 9.4, cy: 9.15, route: [[8.6, 7.7], [9.4, 7.7], [9.4, 9.15]] },
	{ cx: 9.4, cy: 5.0, route: [[8.6, 6.4], [9.4, 6.4], [9.4, 5.0]] },
	{ cx: 4.45, cy: 9.2, route: [[5.6, 7.7], [4.45, 7.7], [4.45, 9.2]] }
];
function genSlots(g) {
	var cells = [], pitchX = 1.5, pitchY = 1.3;   /* places a stand may be: far more than are used, and closer than drawings can stand (see fitStands) */
	var inR = function (x, y, r) { return x > r[0] && x < r[2] && y > r[1] && y < r[3]; };
	/* node zones: back right and front left as in the small view, a third front right. On a small floor (a
	   short or narrow window) they shrink, so none reaches under the router or into another zone. */
	var RT = RT_AREA;
	var z0 = [Math.max(g.x1 - 10.5, RT[2] + 0.4), g.y0, g.x1, g.y0 + 9];
	var z1 = [g.x0, Math.max(g.y1 - 8.4, RT[3] + 0.3), g.x0 + 9, g.y1];
	/* With one node or two, nothing is in front of the first one's zone: it runs to the front wall, right of the router's
	   pipes, where the floor is wide enough. A node often has more devices than the router, and they stay in its zone. */
	if (g.nodes < 3 && g.x1 - 14.2 >= 6.5) z0 = [14.2, g.y0, g.x1, g.y1];
	var z2 = [Math.max(g.x1 - 9.5, z1[2] + 0.3), Math.max(g.y1 - 8, z0[3] + 0.3), g.x1, g.y1];
	if (z2[0] < RT[2] + 0.4) z2[1] = Math.max(z2[1], RT[3] + 0.3);
	g.nodeSlots = [
		{ zone: z0, cx: z0[0] + 1.15, cy: g.y0 + 0.95 },
		{ zone: z1, cx: g.x0 + 1.3, cy: z1[1] + 1.3 },
		{ zone: z2, cx: Math.max(z2[0] + 1.2, RT[2] + 2.2), cy: z2[1] + 1.2 }   /* clear of the router's front corner, where a switch may stand */
	].slice(0, g.nodes);
	var keep = [RT].concat(wanArea(g), [[g.wx - 0.675, g.y0, g.wx + 0.725, g.wy - 0.475], [g.x0, 3.9, 3.2, 6.9]]);   /* router, internet and its pipe, the fibre from the wall, the tray */
	var inFloor = function (s) { return s.cx - 1.4 > g.x0 && s.cx + 1.4 < g.x1 && s.cy - 1.3 > g.y0 && s.cy + 1.3 < g.y1; };
	var inZone = function (s) { return g.nodeSlots.some(function (ns) { return inR(s.cx, s.cy, ns.zone) || s.route.some(function (p) { return inR(p[0], p[1], ns.zone); }); }); };
	g.wiredSlots = BIG_WIRED.filter(function (s) { return inFloor(s) && !inZone(s); });
	g.wiredSlots.forEach(function (s) {
		keep.push([s.cx - 1.6, s.cy - 1.4, s.cx + 1.6, s.cy + 1.4]);
		s.route.forEach(function (p, i) { if (i) keep.push(box2(s.route[i - 1], p, 0.6)); });
	});
	var overlay = function (x, y) {   /* the map's text, legend and notice */
		var p = P(x, y, 0.8);
		return (p[0] < 250 && p[1] < 84) || (p[0] > g.SW - 270 && p[1] < 70) || (p[0] < 450 && p[1] > g.SH - 46);
	};
	for (var x = g.x0 + 1.6; x <= g.x1 - 1.4; x += pitchX) for (var y = g.y0 + 1.5; y <= g.y1 - 1.3; y += pitchY) {
		if (keep.some(function (r) { return inR(x, y, r); }) || overlay(x, y)) continue;
		cells.push({ cx: +x.toFixed(2), cy: +y.toFixed(2) });
	}
	g.nodeSlots.forEach(function (ns) {
		ns.text = [ns.zone[0] + 0.3, ns.zone[3] - 0.35];
		ns.dev = [];
		cells.forEach(function (c) {
			if (c.taken || !inR(c.cx, c.cy, ns.zone)) return;
			c.taken = 1;   /* a zone's cells are its node's, even the ones too close to the node to use */
			if (Math.abs(c.cx - ns.cx) + Math.abs(c.cy - ns.cy) <= 1.8 || c.cy > ns.zone[3] - 1.2) return;
			ns.dev.push({ cx: c.cx, cy: c.cy, face: c.cx > ns.zone[2] - 1.7 ? 'R' : undefined });
		});
		ns.dev.sort(function (a, b) { return Math.abs(a.cx - ns.cx) + Math.abs(a.cy - ns.cy) - Math.abs(b.cx - ns.cx) - Math.abs(b.cy - ns.cy); });
	});
	/* the router's own: the rest of the floor, nearest first. How many are used is up to the room for drawings and labels. */
	var d = function (c) { return Math.abs(c.cx - 7.1) + Math.abs(c.cy - 7.1); };
	g.wifiSlots = cells.filter(function (c) { return !c.taken; }).sort(function (a, b) { return d(a) - d(b) || a.cx - b.cx; }).map(function (c) { return { cx: c.cx, cy: c.cy }; });
	g.wifiMax = 40;   /* at most, however big the floor */
}
G = geomSmall();

function pickStands(list, n, prevKey) {   /* the n busiest, keeping devices that already have a stand unless something is 3x busier */
	var cur = list.filter(function (dv) { return A.slot[dv.id] && A.slot[dv.id].g === prevKey; });
	var score = function (dv) { return busy(dv) * (A.slot[dv.id] && A.slot[dv.id].g === prevKey ? 3 : 1) + (dv.st === 'ok' ? 1e-6 : 0); };
	var ranked = list.slice().sort(function (a, b) { return score(b) - score(a) || byName(a, b); });
	var keep = ranked.slice(0, n);
	if (cur.length && Date.now() - A.slotAt < 20000) {   /* hold the stands for 20 s unless devices joined or left */
		if (cur.length >= Math.min(n, list.length)) keep = cur.slice(0, n);
	}
	return keep;
}
/* More nodes than the map has zones: the busiest get one, and the others are named on the tray, where their devices wait. A
   node keeps its zone, in the same place, unless one without a zone is 3x busier (and over 1 Mb/s), or it is offline and one
   without a zone isn't: at most one swap every
   20 s, so nodes don't trade places. Picked again once the first rates are known (before them every node looks idle). */
function pickNodes(nodes, n) {
	if (nodes.length <= n) { A.nodeZones = null; return nodes.slice(); }
	var nb = function (x) { return x.online ? busy(x.bh) : -1; };
	var nd = function (x) { return (x.devs || []).filter(function (dv) { return dv.st !== 'off'; }).length; };   /* devices it has now */
	/* a's claim to a zone beats b's: traffic first, when one is much busier (3x, and over 1 Mb/s); else devices, when one has
	   many more (over twice as many, and one more); else, for an order, the busier, then the one with more devices. A node with
	   one camera that uploads now and then doesn't keep a zone from one with 18 quiet devices, and a download still wins. */
	var muchT = function (a, b) { return nb(a) > 3 * Math.max(nb(b), 0) + 1; };
	var muchD = function (a, b) { return nd(a) > 2 * nd(b) + 1; };
	var beats = function (a, b) {
		if ((nb(a) < 0) !== (nb(b) < 0)) return nb(a) >= 0;   /* an offline node gives way to any node that's online */
		if (muchT(a, b) || muchT(b, a)) return muchT(a, b);
		return muchD(a, b);
	};
	var before = function (a, b) { return beats(a, b) || (!beats(b, a) && (nb(a) > nb(b) || (nb(a) === nb(b) && nd(a) > nd(b)))); };
	var z = (A.nodeZones || []).slice(0, n).map(function (mac) { return nodes.filter(function (x) { return x.mac === mac; })[0] || null; });
	while (z.length < n) z.push(null);
	var rest = nodes.filter(function (x) { return z.indexOf(x) < 0; }).sort(function (a, b) { return before(a, b) ? -1 : (before(b, a) ? 1 : 0); });
	for (var i = 0; i < n; i++) if (!z[i]) z[i] = rest.shift();
	/* a node keeps its zone (and its place) until one without beats the weakest that has one, at most once every 20 s */
	if (rest.length && Date.now() - (A.nodeSwapAt || 0) > 20000) {
		var w = 0;
		for (i = 1; i < n; i++) if (before(z[w], z[i])) w = i;
		if (beats(rest[0], z[w])) { z[w] = rest[0]; A.nodeSwapAt = Date.now(); }
	}
	A.nodeZones = A.gotAny ? z.map(function (x) { return x.mac; }) : null;
	return z;
}
function trayName(devs, nodes) {
	var p = [];
	if (devs.length) p.push('+' + devs.length + ' more');
	if (nodes.length) p.push('+' + nodes.length + (nodes.length > 1 ? ' nodes' : ' node'));
	return p.join(' · ');
}
/* Devices of a kind in one cluster of stands. Each group starts at the free stand furthest from the middle of the free ones
   (an outer one, so what's left stays in one piece) and takes the free stands nearest to it; inside a group, names run back
   to front. With room (see fitStands), a group takes only stands where its drawing and its label have room, the kinds with
   the biggest drawings first (they are the hardest to find room for), and a device left without one gets none. Without
   it, the biggest group goes first. -> [stand for each device, in list order] */
function standGroups(list, slots, room) {
	var free = slots.slice(), at = [], groups = {}, kinds;
	list.forEach(function (dv, i) { var k = dv.kind || ''; (groups[k] = groups[k] || []).push(i); });
	/* with room to check: a kind with a device on a cable first (there are few, and their cable is on the map anyway), then the biggest drawings */
	var cable = function (k) { return groups[k].some(function (i) { return list[i].link === 'wired'; }) ? 1 : 0; };
	kinds = Object.keys(groups).sort(function (a, b) { return (room ? cable(b) - cable(a) || room.size(b) - room.size(a) : 0) || groups[b].length - groups[a].length || (a < b ? -1 : a > b ? 1 : 0); });
	var d = function (a, b) { return Math.sqrt((a.cx - b.cx) * (a.cx - b.cx) + (a.cy - b.cy) * (a.cy - b.cy)); };
	kinds.forEach(function (k) {
		if (!free.length) return;
		var mid = { cx: 0, cy: 0 };
		free.forEach(function (s) { mid.cx += s.cx / free.length; mid.cy += s.cy / free.length; });
		var seed = free.reduce(function (a, b) { return d(b, mid) > d(a, mid) + 1e-9 || (Math.abs(d(b, mid) - d(a, mid)) < 1e-9 && b.cx + b.cy < a.cx + a.cy) ? b : a; });
		var near = free.slice().sort(function (a, b) { return d(a, seed) - d(b, seed) || (a.cx + a.cy) - (b.cx + b.cy); }), mine = [];
		for (var j = 0; j < near.length && mine.length < groups[k].length; j++) if (!room || room.take(k, near[j], groups[k])) mine.push(near[j]);
		mine.sort(function (a, b) { return (a.cx + a.cy) - (b.cx + b.cy) || a.cx - b.cx; });
		groups[k].forEach(function (i, j) { at[i] = mine[j]; });
		free = free.filter(function (s) { return mine.indexOf(s) < 0; });
	});
	return at;
}

/* ---------------------------------------------------------------- room for every drawing and its label
   A stand is only used when the device's drawing overlaps no other drawing there and its label has a spot right next to
   it. So mapLayout asks fitStands which of a zone's devices get a stand, and each comes back with its label's spot; the
   others wait on the tray. A crowded zone shows fewer devices rather than drawings on top of one another, or labels far
   from their devices at the end of long lines. */
var SHAPE = {};
/* a kind's drawing standing at (0, 0): its outline and where its label's line meets it. Drawings are the same wherever they stand. */
function shapeOf(kind, face) {
	var k = G.U + '|' + kind + '|' + (face || ''), sh = SHAPE[k];
	if (!sh) {
		var o = objDevice('', kind, 0, 0, face), bb = o.bbox(), p = P(0, 0);
		sh = SHAPE[k] = { bb: [bb[0] - p[0], bb[1] - p[1], bb[2] - p[0], bb[3] - p[1]], ax: o.anchor[0] - p[0], tg: [o.target[0] - p[0], o.target[1] - p[1]], hull: o.hull().map(function (q) { return [q[0] - p[0], q[1] - p[1]]; }) };
	}
	return sh;
}
function shapeAt(kind, s, face) {
	var sh = shapeOf(kind, face), p = P(s.cx, s.cy);
	return { bb: [sh.bb[0] + p[0], sh.bb[1] + p[1], sh.bb[2] + p[0], sh.bb[3] + p[1]], ax: sh.ax + p[0], tg: [sh.tg[0] + p[0], sh.tg[1] + p[1]], hull: sh.hull.map(function (q) { return [q[0] + p[0], q[1] + p[1]]; }) };
}
/* A label's width: its name, or the widest rates its second line can show ("↓ 99.9M ↑ 99.9M"), so a busy device's numbers
   never spill out. A node's second line can grow a " · weak" tag, so it gets room for that up front. */
function labelName(name) { return name.length > 24 ? name.slice(0, 23) + '…' : name; }
function labelW(id, name, x3) {
	return Math.round(Math.max(textW(labelName(name), true), x3 ? textW(x3) * 0.96 + 8 : 0, id === 'router' ? 0 : textW('↓ 99.9M↑ 99.9M', false, 10.5) + 8,
		id.indexOf('node:') === 0 ? 112 : 76) + 22);
}
/* The spots a label may take, the shortest line first: against its drawing (above, below, beside), shifted along it, then
   a step or three out. Nothing further: the longest line is about 70 px. bb: the drawing's outline, ax: where its top is. */
/* They are the same round any drawing of a size, wherever it stands: worked out once, at (0, 0), and moved there. */
var SPOTS = {}, SPOTN = 0;
function spotsRel(bb, ax, w) {
	var k = [G.hit, G.big ? 1 : 0, w, (bb[2] - bb[0]).toFixed(2), (bb[3] - bb[1]).toFixed(2), (ax - bb[0]).toFixed(2)].join('|');
	if (!SPOTS[k]) {
		if (++SPOTN > 3000) { SPOTS = {}; SPOTN = 1; }
		SPOTS[k] = spotsAt([0, 0, bb[2] - bb[0], bb[3] - bb[1]], ax - bb[0], w);
	}
	return SPOTS[k];
}
function spotMoved(c, X, Y) { return { x: c.x + X, y: c.y + Y, px: c.px + X, py: c.py + Y, ax: c.ax + X, ay: c.ay + Y, just: c.just, d: c.d }; }
function labelSpots(bb, ax, w) { return spotsRel(bb, ax, w).map(function (c) { return spotMoved(c, bb[0], bb[1]); }); }
function spotsAt(bb, ax, w) {
	var HIT = G.hit, mid = (bb[1] + bb[3]) / 2, out = [];
	var add = function (c) { c.d = Math.sqrt((c.px - c.ax) * (c.px - c.ax) + (c.py - c.ay) * (c.py - c.ay)) + out.length * 0.01; out.push(c); };
	var clamp = function (v, a, b) { return Math.min(Math.max(v, a), b); };
	(G.big ? [0, 16, 32, 48] : [0, 16, 32, 48, 64]).forEach(function (g) {
		[0, -17, 17, -34, 34, -51, 51, -68, 68, -85, 85].forEach(function (dx) {
			var x = ax - w / 2 + dx;
			add({ x: x, y: bb[1] - 7 - HIT - g, px: clamp(ax, x + 12, x + w - 12), py: bb[1] - 12 - g, ax: ax, ay: bb[1] - 2, just: 'center' });
			add({ x: x, y: bb[3] + 7 + g, px: clamp(ax, x + 12, x + w - 12), py: bb[3] + 12 + g, ax: ax, ay: bb[3] + 2, just: 'center' });
		});
		[0, -12, 12, -24, 24, -36, 36].forEach(function (dy) {
			var y = mid - HIT / 2 + dy;
			add({ x: bb[2] + 11 + g, y: y, px: bb[2] + 15 + g, py: clamp(mid, y + 12, y + HIT - 12), ax: bb[2] + 1, ay: mid, just: 'flex-start' });
			add({ x: bb[0] - 11 - g - w, y: y, px: bb[0] - 15 - g, py: clamp(mid, y + 12, y + HIT - 12), ax: bb[0] - 1, ay: mid, just: 'flex-end' });
		});
	});
	return out.sort(function (a, b) { return a.d - b.d; });
}
function linesCross(a, b) {
	var s = function (p, q, r, t, x, y) { return (r - p) * (y - q) - (t - q) * (x - p); };
	var d1 = s(b[0], b[1], b[2], b[3], a[0], a[1]), d2 = s(b[0], b[1], b[2], b[3], a[2], a[3]), d3 = s(a[0], a[1], a[2], a[3], b[0], b[1]), d4 = s(a[0], a[1], a[2], a[3], b[2], b[3]);
	return ((d1 > 0 && d2 < 0) || (d1 < 0 && d2 > 0)) && ((d3 > 0 && d4 < 0) || (d3 < 0 && d4 > 0));
}
function rectsMeet(a, b) { return !(a[2] <= b[0] || b[2] <= a[0] || a[3] <= b[1] || b[3] <= a[1]); }
function lineMeets(l, r) {   /* does a label's line (short: a point every 3 px will do) pass through a rectangle */
	if (Math.max(l[0], l[2]) <= r[0] || Math.min(l[0], l[2]) >= r[2] || Math.max(l[1], l[3]) <= r[1] || Math.min(l[1], l[3]) >= r[3]) return false;
	var n = Math.max(1, Math.ceil((Math.abs(l[2] - l[0]) + Math.abs(l[3] - l[1])) / 3));
	for (var i = 0; i <= n; i++) { var x = l[0] + (l[2] - l[0]) * i / n, y = l[1] + (l[3] - l[1]) * i / n; if (x > r[0] && x < r[2] && y > r[1] && y < r[3]) return true; }
	return false;
}
function stageText() {   /* the map's text, legend and notice, and the expanded view's zoom buttons: no label goes there */
	var z = [[0, 0, 244, 78], [G.SW - 266, 0, G.SW, 62], [0, G.SH - 40, 440, G.SH]];
	if (G.big) z.push([G.SW - 156, G.SH - 52, G.SW, G.SH]);
	return z;
}
/* What the map holds, and where a label may still go: drawings (objs: { bb, hull }), labels, and labels' lines. */
/* paths: the traffic lines that are on the map whatever stands where (the internet's pipe, a node's backhaul, the tray's
   arc); each standing drawing carries its own (sh.path): labels keep off them all, so no traffic hides under one.
   cables: a wired node's pipe, as points on the floor: stands keep off it as the pipe keeps off stands (see floorRoute) */
function Room() { this.objs = []; this.labs = []; this.lines = []; this.paths = []; this.cables = []; this.text = stageText(); }
/* How snug the map is (see mapLayout): 0, room round everything, more in the expanded view; 1, less room; 2, as close as
   things may stand, and a traffic line may pass under a label where the label has no other spot. The roomiest that stands
   as many devices as the snuggest is the one used: room never costs a device its stand. */
var SNUG = 0;
/* room between two drawings; between a label and a drawing not its own; between two labels */
function gapD() { return SNUG ? 6 : G.big ? 14 : 9; }
function gapL() { return [G.big ? 8 : 5, 3, 0][SNUG]; }
function gapLL() { return SNUG > 1 ? 1 : 3; }
/* A traffic line, as points along it a few pixels apart; from, to: the labels at its two ends, which may cover its first or
   last part (a hub's label sits by the lines leaving it, a device's by the line coming in) */
function pathOf(pts, from, to) {
	var out = [];
	pts.forEach(function (p, i) {
		if (!i) { out.push(p); return; }
		var q = pts[i - 1], n = Math.max(1, Math.ceil(Math.hypot(p[0] - q[0], p[1] - q[1]) / 6));
		for (var k = 1; k <= n; k++) out.push([q[0] + (p[0] - q[0]) * k / n, q[1] + (p[1] - q[1]) * k / n]);
	});
	var bb = [Infinity, Infinity, -Infinity, -Infinity];
	out.forEach(function (p) { bb[0] = Math.min(bb[0], p[0]); bb[1] = Math.min(bb[1], p[1]); bb[2] = Math.max(bb[2], p[0]); bb[3] = Math.max(bb[3], p[1]); });
	return { pts: out, from: from, to: to, bb: bb };
}
/* A Wi-Fi arc as arc() draws it: points evenly along it, 6 px apart or less, so the 30% at each end is 30% of its length, as the
   eye sees it, not of the curve's parameter (on a big floor that was up to 40% of an arc under the router's label) */
function arcPath(p0, p1, bulge, from, to) {
	var c = arcCtrl(p0, p1, bulge), fx = [], fy = [], cl = [0], pts = [], bb = [Infinity, Infinity, -Infinity, -Infinity], i;
	var n = Math.max(4, Math.ceil((Math.hypot(c[0] - p0[0], c[1] - p0[1]) + Math.hypot(p1[0] - c[0], p1[1] - c[1])) / 3));
	for (i = 0; i <= n; i++) {
		var t = i / n;
		fx.push((1 - t) * (1 - t) * p0[0] + 2 * t * (1 - t) * c[0] + t * t * p1[0]); fy.push((1 - t) * (1 - t) * p0[1] + 2 * t * (1 - t) * c[1] + t * t * p1[1]);
		if (i) cl.push(cl[i - 1] + Math.hypot(fx[i] - fx[i - 1], fy[i] - fy[i - 1]));
	}
	var len = cl[n], m = Math.max(2, Math.ceil(len / 6)), j = 1;
	for (i = 0; i <= m; i++) {
		var d = len * i / m;
		while (j < n && cl[j] < d) j++;
		var a = cl[j] - cl[j - 1], f = a > 0 ? Math.min(1, Math.max(0, (d - cl[j - 1]) / a)) : 0, x = fx[j - 1] + (fx[j] - fx[j - 1]) * f, y = fy[j - 1] + (fy[j] - fy[j - 1]) * f;
		pts.push([x, y]);
		if (x < bb[0]) bb[0] = x; if (y < bb[1]) bb[1] = y; if (x > bb[2]) bb[2] = x; if (y > bb[3]) bb[3] = y;
	}
	return { pts: pts, from: from, to: to, bb: bb };
}
/* Does a traffic line pass under label r (whose id is lid): its first and last 30% are left to the labels at its ends */
function pathUnder(pa, r, lid) {
	if (pa.bb[2] <= r[0] + 1 || pa.bb[0] >= r[2] - 1 || pa.bb[3] <= r[1] + 1 || pa.bb[1] >= r[3] - 1) return false;
	/* the hub's label may cover the first 30% of a line leaving it; of a node's cable, 28% here, so the cable as drawn (its lanes,
	   its corners) still isn't under it past 30% */
	var n = pa.pts.length, lo = lid && lid === pa.from ? Math.ceil(n * (pa.nodeCable ? 0.28 : 0.3)) : 0, hi = lid && lid === pa.to ? Math.floor(n * 0.7) : n;
	for (var i = lo; i < hi; i++) { var p = pa.pts[i]; if (p[0] > r[0] + 1 && p[0] < r[2] - 1 && p[1] > r[1] + 1 && p[1] < r[3] - 1) return true; }
	return false;
}
/* Can a drawing stand here: gapD() px or more from every other drawing's outline, gapL() from every label, under no label's
   line, and its traffic line under no label. The router isn't asked: the stands keep off it by where they are, and a device
   in front of it may cover a corner of its plate. */
Room.prototype.clearFor = function (sh) {
	var bb = sh.bb, d = gapD(), l = gapL(), pad = [bb[0] - l, bb[1] - l, bb[2] + l, bb[3] + l], far = [bb[0] - d, bb[1] - d, bb[2] + d, bb[3] + d];
	if (this.objs.some(function (o) { return !o.wide && rectsMeet(far, o.bb) && hullsMeet(sh.hull, o.hull, d); }) || this.labs.some(function (r) { return rectsMeet(pad, r); }) ||
		this.lines.some(function (q) { return lineMeets(q, pad); })) return false;
	var s = sh.slot;
	if (s && this.cables.length) {   /* the boxes the map's pipes keep out of (see buildMap): a stand's, and a router's cable's */
		var e = sh.wired ? 1.0 : 0.9, boxes = [[s.cx - e, s.cy - e, s.cx + e, s.cy + e]];
		if (sh.wired && s.route) s.route.forEach(function (p, i) { if (i) boxes.push(box2(s.route[i - 1], p, 0.4)); });
		if (this.cables.some(function (pts) { return pts.some(function (q) { return boxes.some(function (b) { return q[0] > b[0] && q[0] < b[2] && q[1] > b[1] && q[1] < b[3]; }); }); })) return false;
	}
	var labs = this.labs, free = function (pa) { return !labs.some(function (r) { return pathUnder(pa, r, r.id); }); };
	if (!sh.bends) return !sh.path || SNUG > 1 || free(sh.path);
	/* a Wi-Fi arc bends as it must to pass no label: its usual curve first, then flatter or rounder (the map draws it so) */
	for (var i = 0; i < sh.bends.length; i++) { var pa = sh.arcAt(sh.bends[i]); if (free(pa)) { sh.path = pa; sh.bend = sh.bends[i]; return true; } }
	if (SNUG < 2) return false;
	/* the snuggest map: the curve under the fewest labels */
	var best = null;
	sh.bends.forEach(function (b) { var pa = sh.arcAt(b), n = labs.filter(function (r) { return pathUnder(pa, r, r.id); }).length; if (!best || n < best.n) best = { n: n, b: b, pa: pa }; });
	sh.bend = best.b; sh.path = best.pa;
	return true;
};
/* Can a label go on spot c, for the drawing me (an entry of objs, or null for one not standing yet): inside the stage, off
   the map's text, on no drawing, label or line, and its own line over none either: lines never cross. The router's outline is mostly empty
   floor (its plate is a diamond), so a line may cross its corners; a label keeps off it all the same. */
Room.prototype.spotFree = function (c, w, me, but, lid, loose) {
	var r = [c.x, c.y + 5, c.x + w, c.y + G.hit - 5], l = [c.px, c.py, c.ax, c.ay], g = gapL(), k = gapLL(), rg = [r[0] - g, r[1] - g, r[2] + g, r[3] + g], rl = [r[0] - k, r[1] - k, r[2] + k, r[3] + k];
	if (r[0] < 4 || r[1] < 4 || r[2] > G.SW - 4 || r[3] > G.SH - 4) return false;
	if (this.text.some(function (z) { return rectsMeet(r, z); })) return false;
	if (this.objs.some(function (o) { return o !== me && rectsMeet(o.wide ? r : rg, o.bb); }) || this.labs.some(function (q, i) { return i !== but && rectsMeet(rl, q); })) return false;
	if (!loose && (this.paths.some(function (pa) { return pathUnder(pa, r, lid); }) || this.objs.some(function (o) { return o !== me && o.path && pathUnder(o.path, r, lid); }))) return false;
	if (this.objs.some(function (o) { return o !== me && !o.wide && lineMeets(l, o.bb); }) || this.labs.some(function (q, i) { return i !== but && lineMeets(l, q); })) return false;
	return !this.lines.some(function (q, i) { return i !== but && (lineMeets(q, r) || linesCross(q, l)); });
};
/* The nearest free spot for a label, or null. The page's view has few stands, each placed by hand: there a label takes a
   spot over no other stand while it has one (own: its own stand), so the stand stays free for a device. */
Room.prototype.spot = function (bb, ax, w, me, own, lid) {
	var cs = spotsRel(bb, ax, w), any = null, i, c, r, st = this.stands || [];
	var on = function (q) { return q.s !== own && rectsMeet(r, q.r); };
	for (i = 0; i < cs.length; i++) {
		c = spotMoved(cs[i], bb[0], bb[1]);
		if (!this.spotFree(c, w, me, undefined, lid)) continue;
		r = [c.x, c.y + 5, c.x + w, c.y + G.hit - 5];
		if (!st.some(on)) return c;
		any = any || c;
	}
	if (any || SNUG < 2) return any;
	/* the snuggest map, with no spot off the traffic lines: the one over the fewest (off the other stands, if it can) */
	var R = this, best = null;
	for (i = 0; i < cs.length; i++) {
		c = spotMoved(cs[i], bb[0], bb[1]);
		if (!this.spotFree(c, w, me, undefined, lid, true)) continue;
		r = [c.x, c.y + 5, c.x + w, c.y + G.hit - 5];
		var n = R.paths.filter(function (pa) { return pathUnder(pa, r, lid); }).length + R.objs.filter(function (o) { return o !== me && o.path && pathUnder(o.path, r, lid); }).length;
		n = n * 2 + (st.some(on) ? 1 : 0);
		if (!best || n < best.n) best = { n: n, c: c };
		if (!n) break;
	}
	return best && best.c;
};
Room.prototype.hold = function (c, w, id) {   /* a label takes its spot; id: whose (a traffic line may run under its own end of it) */
	var r = [c.x, c.y + 5, c.x + w, c.y + G.hit - 5];
	r.id = id;
	this.labs.push(r);
	this.lines.push([c.px, c.py, c.ax, c.ay]);
	return { x: Math.round(c.x), y: Math.round(c.y), w: w, px: c.px, py: c.py, ax: c.ax, ay: c.ay, just: c.just };
};
/* zones: [{ list: devices picked for the zone, rest: its other devices, n: how many stands it may use, slots, g }], the
   router's ports first, its Wi-Fi stands last (it has the most to choose from). tray: is the tray on the map (then it and its label need room too).
   prev: the last fit, when the same devices are there and traffic only changed which of them are picked: then the ones that
   stay keep their stands and labels as they were, and only the ones new to the map look for one, so nothing else moves.
   -> { at: { device id: { slot, lab, g } }, labs: { 'router' | 'wan' | node id | 'more': lab } } */
function fitStands(net, nodes, zones, tray, hidden, prev, hubs0) {
	var R = new Room(), out = { at: {}, labs: {} }, fixed = [];
	if (!G.big) {
		R.stands = [];
		zones.forEach(function (z) { z.slots.forEach(function (s) { var p = P(s.cx, s.cy); R.stands.push({ s: s, r: [p[0] - 14, p[1] - 30, p[0] + 14, p[1] + 8] }); }); });
	}
	var x3 = function (x) { return G.big ? thirdLine(x) : ''; };
	var thing = function (id, o, name, third, wide) { var e = { id: id, bb: o.bbox(), hull: o.hull(), ax: o.anchor[0], wide: wide, w: labelW(id, name, third), hub: o.hub, tg: o.target }; R.objs.push(e); fixed.push(e); return e; };
	var rt = thing('router', objRouter(net.router.model), rtName(net), '', true), HR = rt.hub || P(7.1, 7.1, 2.2);
	thing('wan', objWan(), 'Internet', '');
	var hubs = { r: { pt: HR, id: 'router' } };
	var slotOf = function (node) { for (var i = 0; i < nodes.length; i++) if (nodes[i].node === node) return nodes[i].slot; return null; };
	/* a switch the nodes are on: on its stand, with its cable from the router (see mapLayout) */
	(hubs0 || []).forEach(function (h) {
		thing(h.dev.id, objDevice(h.dev.id, 'switch', h.slot.cx, h.slot.cy, 'L'), h.dev.name, x3(h.dev));
		R.paths.push(pathOf(h.slot.route.map(function (w) { return P(w[0], w[1], 0.1); }), 'router', h.dev.id));
	});
	var hubSlot = function (nd) { var h = (hubs0 || []).filter(function (h) { return h.dev.hub.nodes.indexOf(nd) >= 0; })[0]; return h || null; };
	nodes.forEach(function (x, i) {
		var nd = x.node, e = thing(nd.id, objNode(nd.id, x.slot.cx, x.slot.cy, nd.model), nd.name, x3(nd));
		hubs['n' + i] = { pt: e.hub, id: nd.id };
		if (!(nd.online && (nd.wiredPort || nd.viaWired))) { R.paths.push(arcPath(HR, e.hub, 0.2, 'router', nd.id)); return; }   /* its Wi-Fi backhaul */
		/* its pipe, the way buildMap will lay it: round what is on the floor already; the stands then keep off it */
		var vs = nd.viaWired && nd.via && slotOf(nd.via), hb = !vs && hubSlot(nd), avoid = wanArea(G).concat(tray ? [[G.tray.cx - 1.2, G.tray.cy - 1.0, G.tray.cx + 1.2, G.tray.cy + 1.0]] : [],
			nodes.filter(function (y) { return y !== x && (!vs || y.slot !== vs); }).map(function (y) { return y.slot.zone; }));
		var r = floorRoute(hb ? [[hb.slot.cx, hb.slot.cy]] : nodeStarts(vs), [x.slot.cx, x.slot.cy], hb ? avoid.concat([RT_PLATE]) : avoid);   /* from a switch: round the router too */
		R.cables.push(floorPts(r));
		var np = pathOf(r.map(function (w) { return P(w[0], w[1], 0.1); }), vs ? nd.via.id : hb ? hb.dev.id : 'router', nd.id);
		np.nodeCable = true;
		R.paths.push(np);
	});
	R.paths.push(pathOf(wanRoute().map(function (w) { return P(w[0], w[1], 0.1); }), 'wan', 'router'));   /* the internet's pipe */
	/* the tray's label is as wide as its longest text: its count changes without the map being drawn again */
	if (tray) { var tr = thing('more', objTray(G.tray.cx, G.tray.cy), trayName({ length: 88 }, hidden), ''); R.paths.push(arcPath(HR, tr.tg, 0.2, 'router', 'more')); }
	fixed.forEach(function (e) {   /* these are always on the map: a label with no free spot takes the nearest one anyway */
		out.labs[e.id] = R.hold(R.spot(e.bb, e.ax, e.w, e, undefined, e.id) || labelSpots(e.bb, e.ax, e.w)[0], e.w, e.id);
	});
	/* a drawing on a stand of zone z, with the traffic line it will have: a pipe from the router's port, or an arc from its hub */
	/* bend: the one its arc had (a device that stays keeps it); else its usual one, or another if that passes under a label */
	var shapeIn = function (z, k, s, face, bend) {
		var sh = shapeAt(k, s, face), h = hubs[z.g], b0 = z.g === 'r' ? 0.22 : 0.3;
		sh.slot = s; sh.wired = z.g === 'w';
		if (z.g === 'w' && s.route) sh.path = pathOf(s.route.map(function (w) { return P(w[0], w[1], 0.1); }), 'router', null);
		else if (h) {
			sh.arcAt = function (b) { return arcPath(h.pt, sh.tg, b, h.id, null); };
			sh.bends = bend != null ? [bend] : [b0, b0 - 0.12, b0 + 0.15, b0 - 0.24, b0 + 0.32];   /* its path: once it has room (see clearFor) */
		}
		return sh;
	};
	var order = function (z) { return z.list.slice().sort(function (a, b) { return byName(a, b) || (a.id < b.id ? -1 : 1); }); };
	/* With the last fit (the same devices; traffic only changed which are picked), nothing on the map moves:
	   1. every zone's picked devices that stood go back where they stood, with their labels (still free, unless a node's
	      label moved), before anything else, in any zone;
	   2. then the zones' other devices that stood (in a stand a picked one had no room for), for now;
	   3. then each picked newcomer takes a free stand, near its kind, or else one of those others' (that one goes to the tray). */
	var kept = {}, gone = {};   /* gone: an other that gave up its stand to a newcomer waits on the tray, not on another stand */
	if (prev) {
		var faceOf = function (z, sl) { return z.g === 'w' ? 'L' : sl.face; };
		var back = function (z, dv) {
			var p = prev.at[dv.id], sh;
			if (!p || p.g !== z.g || z.slots.indexOf(p.slot) < 0) return null;
			sh = shapeIn(z, dv.kind || '', p.slot, faceOf(z, p.slot), p.bend);
			/* its drawing against the other drawings and the fixed labels only: the labels of the others that stay were checked
			   against it when they took their spots, as close as a label may come (nearer than a drawing to a label) */
			var labs = R.labs, lines = R.lines, ok;
			R.labs = labs.slice(0, fixed.length); R.lines = lines.slice(0, fixed.length);
			ok = R.clearFor(sh);
			R.labs = labs; R.lines = lines;
			if (!ok || !R.spotFree(p.lab, p.lab.w, null, undefined, undefined, SNUG > 1)) return null;   /* (the snuggest map's may be over a line) */
			R.objs.push(sh);
			var lab = R.hold(p.lab, p.lab.w);
			return { dv: dv, slot: p.slot, lab: lab, sh: sh, r: R.labs[R.labs.length - 1], l: R.lines[R.lines.length - 1] };
		};
		var pull = function (e) { R.objs.splice(R.objs.indexOf(e.sh), 1); R.labs.splice(R.labs.indexOf(e.r), 1); R.lines.splice(R.lines.indexOf(e.l), 1); };
		var put = function (e) { R.objs.push(e.sh); R.labs.push(e.r); R.lines.push(e.l); };
		zones.forEach(function (z) {
			var k = kept[z.g] = { n: 0, at: [], labAt: [], extra: [] };
			order(z).forEach(function (dv, i) { var e = back(z, dv); if (e) { k.at[i] = e.slot; k.labAt.push([e.slot, e.lab]); k.n++; } });
		});
		zones.forEach(function (z) {
			var k = kept[z.g];
			(z.rest || []).slice().sort(function (a, b) { return byName(a, b) || (a.id < b.id ? -1 : 1); }).forEach(function (dv) {
				var e = k.n < z.n && back(z, dv);
				if (e) { k.extra.push(e); k.n++; }
			});
		});
		zones.forEach(function (z) {
			var k = kept[z.g], devs = order(z);
			var taken = function () { return k.at.filter(function (x) { return x; }).concat(k.extra.map(function (e) { return e.slot; })); };
			var place = function (dv, i) {   /* the free stand nearest one of its kind (or the zone's first free one) with room for it */
				var kd = dv.kind || '', lw = labelW(dv.id, dv.name, G.big ? thirdLine(dv) : ''), used = taken(), mine = [];
				devs.forEach(function (o, j) { if (k.at[j] && (o.kind || '') === kd) mine.push(k.at[j]); });
				k.extra.forEach(function (e) { if ((e.dv.kind || '') === kd) mine.push(e.slot); });
				var near = function (sl) { return mine.length ? Math.min.apply(null, mine.map(function (t) { return Math.abs(t.cx - sl.cx) + Math.abs(t.cy - sl.cy); })) : 0; };
				var cand = z.slots.map(function (sl, j) { return [near(sl), j, sl]; }).sort(function (a, b) { return a[0] - b[0] || a[1] - b[1]; });
				for (var q = 0; q < cand.length; q++) {
					var sl = cand[q][2], sh, c;
					if (used.indexOf(sl) >= 0) continue;
					sh = shapeIn(z, kd, sl, faceOf(z, sl));
					if (!R.clearFor(sh) || !(c = R.spot(sh.bb, sh.ax, lw, null, sl))) continue;
					R.objs.push(sh); k.at[i] = sl; k.labAt.push([sl, R.hold(c, lw)]); k.n++;
					return true;
				}
				return false;
			};
			/* newcomers in the full fit's order: one on a cable first, then the biggest drawings */
			var sz = function (dv) { var b = shapeOf(dv.kind || '', z.g === 'w' ? 'L' : undefined).bb; return (b[2] - b[0]) * (b[3] - b[1]); };
			devs.map(function (dv, i) { return i; }).sort(function (a, b) {
				var x = devs[a], y = devs[b];
				return (y.link === 'wired') - (x.link === 'wired') || sz(y) - sz(x) || a - b;
			}).forEach(function (i) {
				var dv = devs[i];
				if (k.at[i]) return;
				if (k.n < z.n && place(dv, i)) return;
				for (var x = k.extra.length - 1; x >= 0; x--) {   /* one of the others gives up its stand */
					var e = k.extra[x];
					pull(e); k.extra.splice(x, 1); k.n--;
					if (place(dv, i)) { gone[e.dv.id] = 1; return; }
					put(e); k.extra.splice(x, 0, e); k.n++;
				}
			});
		});
	}
	zones.forEach(function (z) {
		var devs = order(z);
		if (!devs.length) return;
		var w = {}, labAt, added;
		devs.forEach(function (dv) { var k = dv.kind || ''; w[k] = Math.max(w[k] || 0, labelW(dv.id, dv.name, x3(dv))); });   /* a group's labels: all as wide as its widest, so its devices can stand in any order */
		var face = function (s) { return z.g === 'w' ? 'L' : s.face; };
		var size = function (k) { var b = shapeOf(k, z.g === 'w' ? 'L' : undefined).bb; return Math.round((b[2] - b[0]) * (b[3] - b[1]) / 400); };
		var room = {
			size: size,
			take: function (k, s) {
				var sh = shapeIn(z, k, s, face(s)), c;
				if (!R.clearFor(sh) || !(c = R.spot(sh.bb, sh.ax, w[k], null, s))) return false;
				R.objs.push(sh);
				labAt.push([s, R.hold(c, w[k])]);
				added++;
				return true;
			}
		};
		/* The zone's nearest stands first, as many as it has devices; while some don't fit, try again with more of its
		   stands, and keep the try that stood the most. So a zone with room stays close to its hub, and a crowded one spreads. */
		var mark = [R.objs.length, R.labs.length], best = null, m = devs.length, at, n, kin = {};
		var cut = function (t) { return [R.objs.splice(t[0]), R.labs.splice(t[1]), R.lines.splice(t[1])]; };
		if (prev) best = kept[z.g];   /* the ones that stay, put back above */
		else {
			for (;;) {
				labAt = []; added = 0;
				at = standGroups(devs, z.slots.slice(0, m), room);
				n = added;
				var took = cut(mark);
				if (!best || n > best.n) best = { n: n, at: at, labAt: labAt, took: took };
				if (n === devs.length || m >= z.slots.length) break;
				m = Math.min(z.slots.length, m + Math.max(2, Math.ceil(m / 2)));
			}
			R.objs = R.objs.concat(best.took[0]); R.labs = R.labs.concat(best.took[1]); R.lines = R.lines.concat(best.took[2]);
		}
		devs.forEach(function (dv, i) {
			var s = best.at[i];
			if (s) { out.at[dv.id] = { slot: s, lab: best.labAt.filter(function (e) { return e[0] === s; })[0][1], g: z.g }; (kin[dv.kind || ''] = kin[dv.kind || ''] || []).push(s); }
		});
		(best.extra || []).forEach(function (e) { out.at[e.dv.id] = { slot: e.slot, lab: e.lab, g: z.g }; (kin[e.dv.kind || ''] = kin[e.dv.kind || ''] || []).push(e.slot); });
		/* The ones left out get one more look, each over all the zone's stands (the try that stood the most may not have
		   had them all). Then a picked device with no room for its drawing leaves a stand unused, and another of the zone's
		   devices may fit: the ones on a cable first, then the biggest drawings, then by name, never by traffic, so they
		   don't come and go. Each goes as near its own kind as it can. One with no room says another of its kind with a label
		   as wide has none either (each that stands only takes room), and at most twice as many as the zone has stands get
		   a look: a crowd of devices that keeps changing doesn't make every fit try every one of them on every stand. */
		var used = best.at.filter(function (s) { return s; }).concat((best.extra || []).map(function (e) { return e.slot; })), left = z.n - best.n, none = {}, looks = 0;
		var bySize = function (a, b) { return (b.link === 'wired') - (a.link === 'wired') || size(b.kind || '') - size(a.kind || '') || byName(a, b) || (a.id < b.id ? -1 : 1); };
		devs.filter(function (dv, i) { return !best.at[i]; }).sort(bySize).concat((z.rest || []).slice().sort(bySize)).forEach(function (dv) {
			if (left <= 0 || out.at[dv.id] || gone[dv.id]) return;
			var k = dv.kind || '', lw = labelW(dv.id, dv.name, x3(dv)), order = z.slots;
			if (none[k + '|' + lw] || looks++ >= Math.max(8, 2 * z.n)) return;
			var away = function (s) { return Math.min.apply(null, kin[k].map(function (t) { return Math.abs(t.cx - s.cx) + Math.abs(t.cy - s.cy); })); };
			if (kin[k]) order = z.slots.map(function (s, i) { return [away(s), i, s]; }).sort(function (a, b) { return a[0] - b[0] || a[1] - b[1]; }).map(function (e) { return e[2]; });
			for (var q = 0; q < order.length; q++) {
				var s = order[q], sh, c;
				if (used.indexOf(s) >= 0) continue;
				sh = shapeIn(z, k, s, face(s));
				if (!R.clearFor(sh) || !(c = R.spot(sh.bb, sh.ax, lw, null, s))) continue;
				R.objs.push(sh);
				out.at[dv.id] = { slot: s, lab: R.hold(c, lw), g: z.g };
				used.push(s); left--;
				(kin[k] = kin[k] || []).push(s);
				return;
			}
			none[k + '|' + lw] = 1;
		});
	});
	/* each standing device's arc, bent as its drawing took its stand */
	Object.keys(out.at).forEach(function (id) { var a = out.at[id]; R.objs.some(function (o) { return o.slot === a.slot && (a.bend = o.bend, true); }); });
	return out;
}
function mapLayout(net) {
	var L = { nodes: [], devs: [], tray: [], wired: [], hidden: [], labs: {} };
	var shownNodes = pickNodes(net.nodes, G.nodeSlots.length);
	shownNodes.forEach(function (n, i) { L.nodes.push({ node: n, slot: G.nodeSlots[i] }); });
	L.hidden = net.nodes.filter(function (n) { return shownNodes.indexOf(n) < 0; });
	var visible = net.devs.filter(function (dv) { return dv.st !== 'off'; });
	var nodeB = shownNodes.length > 1;
	var ids = function (l) { return l.map(function (dv) { return [dv.id, dv.kind, dv.name]; }).sort(); };
	/* The zones and who may stand in them, with or without the switches nodes are on between the router and them. A switch with
	   nodes on it (see buildNet) stands by a corner of the router's plate, where no stand is, and their cables leave from it.
	   Only with a node of its on the map. */
	var near = function (mine) { return function (sl) { return mine.reduce(function (a, x) { return a + Math.abs(sl.cx - x.slot.cx) + Math.abs(sl.cy - x.slot.cy); }, 0); }; };
	/* a corner where a switch's drawing is clear of the nodes' zones and drawings (the floor of a node's zone is its own), and
	   of the router where it would be behind it */
	var fixedObjs = null, rtDepth = 14.2;
	var spotClear = function (sl) {
		var b = [sl.cx - 0.8, sl.cy - 0.4, sl.cx + 0.8, sl.cy + 0.4];
		if (L.nodes.some(function (x) { return rectsMeet(b, x.slot.zone); })) return false;
		if (!fixedObjs) fixedObjs = [objRouter(net.router.model)].concat(L.nodes.map(function (x) { return objNode(x.node.id, x.slot.cx, x.slot.cy, x.node.model); }));
		var o = objDevice('hub', 'switch', sl.cx, sl.cy, 'L'), h = o.hull(), d = gapD();
		return !fixedObjs.some(function (f) { return (f.id !== 'router' || o.depth < rtDepth) && hullsMeet(h, f.hull(), d); });
	};
	var hubsFor = function (first) {   /* which switches stand where; first: the spot for the first one (else the nearest) */
		var p = { hubs: [], hubOf: {} };
		(net.hubs || []).forEach(function (sw) {
			var mine = L.nodes.filter(function (x) { return sw.hub.nodes.indexOf(x.node) >= 0; });
			var free = HUB_SPOTS.filter(function (sl) { return spotClear(sl) && !p.hubs.some(function (h) { return h.slot === sl; }); }), far = near(mine);
			if (!mine.length || !free.length) return;
			var at = !p.hubs.length && first && free.indexOf(first) >= 0 ? first : free.reduce(function (a, sl) { return far(sl) < far(a) - 1e-9 ? sl : a; });
			p.hubs.push({ dev: sw, slot: at });
			mine.forEach(function (x) { p.hubOf[x.node.id] = sw.id; });
		});
		return p;
	};
	var plan = function (hs, cut) {   /* hs: the switches, from hubsFor, or none; cut: stands a zone gives up to them ({ n1: 1 }) */
		var p = { hubs: hs ? hs.hubs : [], hubOf: hs ? hs.hubOf : {} }, less = function (g, n) { return Math.max(0, n - ((cut && cut[g]) || 0)); };
		/* wired */
		var wslots = G.wiredSlots.filter(function (s) { return !(s.needsNoNodeB && nodeB); });
		var wired = visible.filter(function (dv) { return dv.link === 'wired' && !dv.node; });   /* the router's ports; a node's are in its zone */
		if (p.hubs.length) wired = wired.filter(function (dv) { return !p.hubs.some(function (h) { return h.dev === dv; }); });
		var wn = less('w', wslots.length), wk = pickStands(wired, wn, 'w');
		p.needed = visible.length - p.hubs.filter(function (h) { return !h.dev.hubOnly; }).length;   /* the devices that need a stand of the fit's */
		/* the router's Wi-Fi clients */
		var direct = visible.filter(function (dv) { return dv.link === 'wifi' && !dv.node; });
		var dn = less('r', Math.min(G.wifiSlots.length, G.wifiMax || G.wifiSlots.length)), dk = pickStands(direct, dn, 'r');
		/* each node's clients */
		var zones = [{ list: wk, all: wired, n: wn, g: 'w', slots: wslots }];
		shownNodes.forEach(function (n, i) {
			var mine = visible.filter(function (dv) { return dv.node === n; }), sl = G.nodeSlots[i].dev, cap = less('n' + i, Math.min(sl.length, G.nodeMax || sl.length));
			zones.push({ list: pickStands(mine, cap, 'n' + i), all: mine, n: cap, g: 'n' + i, slots: sl });
		});
		zones.push({ list: dk, all: direct, n: dn, g: 'r', slots: G.wifiSlots });
		zones.forEach(function (z) { z.rest = z.all.filter(function (dv) { return z.list.indexOf(dv) < 0; }); });
		p.zones = zones;
		/* (once the first rates are in, the picks are made anew, and so is the fit: the first one had no traffic to go by) */
		p.hsig = p.hubs.map(function (h) { return [h.dev.id, h.dev.name, HUB_SPOTS.indexOf(h.slot), L.nodes.filter(function (x) { return p.hubOf[x.node.id] === h.dev.id; }).map(function (x) { return x.node.id; })]; });
		p.base = JSON.stringify([G.key, !!A.gotAny, net.router.model, rtName(net), L.nodes.map(function (x) { return [x.node.id, x.node.name, x.node.model]; }), L.hidden.length,
			zones.map(function (z) { return ids(z.all); }), p.hsig]);
		p.key = JSON.stringify([p.base, zones.map(function (z) { return ids(z.list); })]);
		return p;
	};
	/* Where each stands: devices of a kind together (bulbs by bulbs, laptops by laptops), on the zone's nearest stands that
	   have room for their drawings and labels (see standGroups, fitStands). Only which devices are there decides it, never
	   their traffic: nothing moves until a device joins or leaves (and which ones are picked is held for 20 s, see
	   pickStands). So it is worked out once for a set of devices, and kept until the set changes.
	   Without the tray first: it is there only when a device has no stand, or a node no zone. The roomiest map first; a
	   snugger one only while it stands more devices (see SNUG) */
	var fitAt = function (p, t) {
		SNUG = t;
		var g = fitStands(net, L.nodes, p.zones, false, L.hidden, null, p.hubs); g.tray = false;
		if (L.hidden.length || Object.keys(g.at).length < p.needed) { g = fitStands(net, L.nodes, p.zones, true, L.hidden, null, p.hubs); g.tray = true; }
		g.snug = t; g.n = Object.keys(g.at).length;
		return g;
	};
	var fresh = function (p) {
		var tries = [fitAt(p, 0)];
		while (tries[tries.length - 1].tray && tries.length < 3) tries.push(fitAt(p, tries.length));
		var most = Math.max.apply(null, tries.map(function (g) { return g.n; }));
		return tries.filter(function (g) { return g.n === most; })[0];
	};
	/* The map with the switches at a spot. Their cables to the nodes can take stands from a node's zone (or the router's), and
	   then whoever stood there went to the tray, busy or not: the zone gives those stands up instead, and keeps its busiest */
	var hubPlan = function (spot, cut) {
		var p = plan(hubsFor(spot), cut), g = fresh(p);
		if (!cut && p.needed - g.n > 0) {
			var c = null;
			p.zones.forEach(function (z) { var k = z.list.filter(function (dv) { return !g.at[dv.id]; }).length; if (k) (c = c || {})[z.g] = k; });
			if (c) { var p2 = plan(hubsFor(spot), c), g2 = fresh(p2); if (g2.n >= g.n) { p = p2; g = g2; cut = c; } }
		}
		return { p: p, g: g, cut: cut || null };
	};
	/* The switches nodes are on are drawn only where they cost no device its stand: every device that stands without them
	   stands with them, the busy ones as much as the quiet (on a map that already groups its quieter devices, at most two more
	   of those, see covers). Decided once for the switches and their nodes: the first one by
	   each corner of the router's plate in turn, nearest to its nodes first; the map without them is laid out only when one
	   leaves a device on the tray, to see whether it costs that device its stand. Kept while the devices change,
	   with one fit each time (and the one without them only when a device is left on the tray); after a "no", tried again (the
	   two nearest corners) only once the devices have changed and 20 s have passed. So a crowded, changing network lays its
	   map out at most twice for a change, as before once. */
	var hs0 = (net.hubs || []).length ? hubsFor(null) : null, pl = null, done = null;
	if (!hs0 || !hs0.hubs.length) pl = plan(null);
	else {
		var hk = JSON.stringify([G.key, hs0.hubs.map(function (h) { return [h.dev.id, h.dev.name, L.nodes.filter(function (x) { return hs0.hubOf[x.node.id] === h.dev.id; }).map(function (x) { return x.node.id; })]; })]);
		var hc = A.hubFit && A.hubFit.key === hk ? A.hubFit : null, now = Date.now(), p0, g0, retry = false;
		/* every device that stands without the switches stands with them. Unless the map already groups its quieter devices
		   (+N more): then the switches may move up to two more there, the quietest of their zones (see hubPlan), and none of
		   the four busiest on the map. A crowded map with three nodes (a small expanded view) has no corner that costs nothing,
		   and the switch says more about the network than a quiet device does */
		var covers = function (g, g0) {
			var lost = Object.keys(g0.at).filter(function (id) { return !g.at[id]; });
			if (!lost.length) return true;
			if (!g0.tray || lost.length > 2) return false;
			var b = function (id) { return busy(net.byId[id] || {}); }, top = Object.keys(g0.at).sort(function (x, y) { return b(y) - b(x); }).slice(0, 4);
			return lost.every(function (id) { return top.indexOf(id) < 0; });
		};
		if (hc) {
			pl = hc.spot ? plan(hubsFor(hc.spot), hc.cut) : plan(null);
			if (hc.devs !== pl.base) {   /* other devices */
				if (hc.spot) {
					var h1 = hubPlan(hc.spot), g1 = h1.g, lost = h1.p.needed - g1.n;
					pl = h1.p; done = g1; hc.cut = h1.cut;
					if (lost > 0) { p0 = plan(null); g0 = fresh(p0); if (!covers(g1, g0)) { pl = p0; done = g0; hc.spot = null; hc.cut = null; hc.at = now; } }
				} else if (now - hc.at >= 20000) { hc = null; retry = true; }
				if (hc) hc.devs = pl.base;
			}
		}
		if (!hc) {   /* every corner for new switches or nodes; on a retry, the two nearest */
			var far = near(L.nodes.filter(function (x) { return hs0.hubs[0].dev.hub.nodes.indexOf(x.node) >= 0; }));
			var spots = HUB_SPOTS.filter(spotClear).sort(function (a, b) { return far(a) - far(b) || HUB_SPOTS.indexOf(a) - HUB_SPOTS.indexOf(b); }).slice(0, retry ? 2 : 3);
			hc = A.hubFit = { key: hk, spot: null, cut: null, at: now };
			p0 = null; g0 = null;
			for (var i = 0; i < spots.length; i++) {
				var hi = hubPlan(spots[i]), pi = hi.p, gi = hi.g, li = pi.needed - gi.n;
				if (li > 0 && !p0) { p0 = plan(null); g0 = fresh(p0); }
				if (li <= 0 || covers(gi, g0)) { hc.spot = spots[i]; hc.cut = hi.cut; pl = pi; done = gi; break; }
			}
			if (!hc.spot) { pl = p0 || plan(null); done = g0; }
			hc.devs = pl.base;
		}
	}
	L.hubs = pl.hubs; L.hubOf = pl.hubOf;
	var zones = pl.zones, base = pl.base, key = pl.key;
	if (!A.stands || A.stands.key !== key) {
		var f = null, old = A.stands;
		var picked = function (g) { return zones.reduce(function (n, z) { return n + z.list.filter(function (dv) { return g.at[dv.id]; }).length; }, 0); };
		/* the same devices, and traffic swapped which are picked (a busy one off the tray): the ones on the map don't move */
		if (old && old.base === base) {
			SNUG = old.snug;
			f = fitStands(net, L.nodes, zones, old.tray, L.hidden, old, L.hubs); f.tray = old.tray; f.snug = old.snug;
			var all = !L.hidden.length && Object.keys(f.at).length >= pl.needed;
			if (f.tray ? all : !all) f = null;   /* the tray comes or goes: a fit of its own */
			/* unless the busy one has no room where the others leave it (a TV where a phone stood): then the map is laid out
			   afresh, as on a reload, if that stands it and as many of the picked ones. The others may move then: only when a
			   device comes off the tray, which happens at most once every 20 s (see pickStands) */
			else {
				var waits = [];
				zones.forEach(function (z) { z.list.forEach(function (dv) { if (!f.at[dv.id] && !old.at[dv.id]) waits.push(dv.id); }); });
				if (waits.length) {
					var g = fresh(pl);
					if (picked(g) >= picked(f) && waits.some(function (id) { return g.at[id]; })) { f = g; f.refit = true; } else SNUG = f.snug;
				}
			}
		}
		if (!f) f = done || fresh(pl);
		f.key = key; f.base = base;
		A.stands = f;
	}
	var next = {}, stood = {}, fit = A.stands;
	L.labs = fit.labs; L.snug = SNUG = fit.snug; L.refit = !!fit.refit;
	zones.forEach(function (z) {
		z.all.slice().sort(function (a, b) { return byName(a, b) || (a.id < b.id ? -1 : 1); }).forEach(function (dv) {
			var at = fit.at[dv.id];
			/* a picked device keeps its claim even with no room for it (i: -1), so the same ones stay picked: see pickStands.
			   One that stands in its place has none: it is there until the picked ones change. */
			if (z.list.indexOf(dv) >= 0) next[dv.id] = { g: z.g, i: at ? z.slots.indexOf(at.slot) : -1 };
			if (!at) return;
			stood[dv.id] = 1;
			(z.g === 'w' ? L.wired : L.devs).push({ dev: dv, slot: at.slot, group: z.g, lab: at.lab, bend: at.bend });
		});
	});
	/* the switches the nodes are on: always on their stands, with the labels the fit placed */
	L.hubs.forEach(function (h) { stood[h.dev.id] = 1; L.wired.push({ dev: h.dev, slot: h.slot, group: 'w', lab: fit.labs[h.dev.id], hub: true }); });
	L.tray = visible.filter(function (dv) { return !stood[dv.id]; });
	A.slot = A.gotAny ? next : {};   /* before the first rates every device looks idle: pick again once they're known */
	return L;
}
function mapSignature(L) {
	/* a node's backhaul and a node's device going wired or not change the map too: a pipe or an arc */
	return JSON.stringify([G.key, L.nodes.map(function (x) { return [x.node.mac, formOf(x.node.model, 'tower').form, !!(x.node.online && (x.node.wiredPort || x.node.viaWired)), x.node.via ? x.node.via.mac : '']; }),
		L.wired.concat(L.devs).map(function (x) { return [x.dev.id, x.group, x.slot.cx, x.slot.cy, x.dev.kind, x.dev.link, x.lab.x, x.lab.y, x.bend]; }), L.tray.length > 0, L.hidden.map(function (n) { return n.mac; })]);
}

/* lanes: one direction of one link, a soft halo plus a bright capsule riding the same dash pattern */
function lane(d, color, glow, key, tube) {
	var dl = -(hash(key) % 100) / 100 * 2, t = tube ? ' t' : '';
	return '<path d="' + d + '" data-lane="' + esc(key) + '" data-cls="df-a pk h' + t + '" class="df-a pk h' + t + ' bx" style="fill:none;stroke:' + glow + ';stroke-opacity:.3;stroke-linecap:round;animation-delay:' + dl.toFixed(2) + 's"/>' +
		'<path d="' + d + '" data-lane="' + esc(key) + '" data-cls="df-a pk' + t + '" class="df-a pk' + t + ' bx" style="fill:none;stroke:' + color + ';stroke-linecap:round;animation-delay:' + dl.toFixed(2) + 's"/>';
}
function qd(p0, c, p1) { return 'M' + n1(p0[0]) + ' ' + n1(p0[1]) + ' Q' + n1(c[0]) + ' ' + n1(c[1]) + ' ' + n1(p1[0]) + ' ' + n1(p1[1]); }
function offQ(p0, c, p1, o) {
	var dx = p1[0] - p0[0], dy = p1[1] - p0[1], L = Math.sqrt(dx * dx + dy * dy) || 1, rx = -dy / L * o, ry = dx / L * o;
	return [[p0[0] + rx, p0[1] + ry], [c[0] + rx, c[1] + ry], [p1[0] + rx, p1[1] + ry]];
}
function offPoly(pts, o) {
	var nrm = function (a, b) { var dx = b[0] - a[0], dy = b[1] - a[1], L = Math.sqrt(dx * dx + dy * dy) || 1; return [-dy / L, dx / L]; };
	return pts.map(function (p, i) {
		var v;
		if (i === 0) v = nrm(pts[0], pts[1]);
		else if (i === pts.length - 1) v = nrm(pts[i - 1], pts[i]);
		else { var a = nrm(pts[i - 1], p), b = nrm(p, pts[i + 1]), k = 1 + a[0] * b[0] + a[1] * b[1]; v = [(a[0] + b[0]) / k, (a[1] + b[1]) / k]; }
		return [p[0] + v[0] * o, p[1] + v[1] * o];
	});
}
function arcCtrl(p0, p1, bulge) {
	var mx = (p0[0] + p1[0]) / 2, my = (p0[1] + p1[1]) / 2, dx = p1[0] - p0[0], dy = p1[1] - p0[1], L = Math.sqrt(dx * dx + dy * dy) || 1;
	var nx = -dy / L, ny = dx / L;
	if (ny > 0) { nx = -nx; ny = -ny; }
	var h = bulge * L + 16;
	return [mx + nx * h, my + ny * h];
}
function tube(id, world) {
	var sp = world.map(function (w) { return P(w[0], w[1], 0.1); });
	var j = ';stroke-linecap:round;stroke-linejoin:round';
	var dl = function (ps, dx, dy) { return 'M' + ps.map(function (p) { return n1(p[0] + (dx || 0)) + ' ' + n1(p[1] + (dy || 0)); }).join(' L'); };
	var dn = offPoly(world, 0.085).map(function (w) { return P(w[0], w[1], 0.1); });
	var up = offPoly(world.slice().reverse(), 0.085).map(function (w) { return P(w[0], w[1], 0.1); });
	return '<g data-link="' + esc(id) + '" class="lk">' +
		'<path d="' + dl(sp, 2.5, 3.5) + '" style="fill:none;stroke:#000000;stroke-opacity:.22;stroke-width:' + px(13) + j + '"/>' +
		'<path d="' + dl(sp) + '" style="fill:none;stroke:#0e1417;stroke-width:' + px(14) + j + '"/>' +
		'<path d="' + dl(sp) + '" style="fill:none;stroke:#33424a;stroke-width:' + px(11.5) + j + '"/>' +
		'<path d="' + dl(sp) + '" style="fill:none;stroke:#141c20;stroke-width:' + px(8) + j + '"/>' +
		'<path d="' + dl(sp, 0, -4.4 * G.U / 24) + '" style="fill:none;stroke:rgba(255,255,255,.3);stroke-width:1' + j + '"/>' +
		lane(dl(dn), DNT, DN, id + '|dn', true) + lane(dl(up), UPT, UP, id + '|up', true) + '</g>';
}
/* A pipe on the floor (a tube), with points along it for the labels to keep off, and its middle, like an arc's. */
function pipe(id, world) {
	var pts = [];
	for (var i = 1; i < world.length; i++) {
		var a = world[i - 1], b = world[i], len = Math.abs(b[0] - a[0]) + Math.abs(b[1] - a[1]);
		for (var s = 0; s < len; s += 0.3) pts.push(P(a[0] + (b[0] - a[0]) * s / len, a[1] + (b[1] - a[1]) * s / len, 0.1));
	}
	pts.push(P(world[world.length - 1][0], world[world.length - 1][1], 0.1));
	return { pts: pts, mid: pts[Math.floor(pts.length / 2)], svg: tube(id, world) };
}
/* The route of a pipe from a to b on the floor, along its axes like the router's own: of the ways round one corner or two
   (from each start offered), the one that crosses the fewest things in the way (boxes [x0, y0, x1, y1]), then passes under
   the fewest labels (under(route), when given), then the shortest, a corner counting as a little more length. */
function floorPts(r) {   /* the points along a route that floorRoute checks */
	var out = [];
	for (var i = 1; i < r.length; i++) {
		var p = r[i - 1], q = r[i], L = Math.abs(q[0] - p[0]) + Math.abs(q[1] - p[1]);
		for (var s = 0; s <= L; s += 0.25) out.push([p[0] + (q[0] - p[0]) * s / L, p[1] + (q[1] - p[1]) * s / L]);
	}
	return out;
}
function nodeStarts(vs) { return vs ? [[vs.cx, vs.cy]] : [[7.1, 7.1], [7.1, 6.4], [6.4, 7.1], [7.8, 7.1], [7.1, 7.8]]; }   /* where a node's pipe may leave: the router's ports, or the node it is wired behind */
function floorRoute(starts, b, avoid, under) {
	var best = null;
	starts.forEach(function (a) {
		var rs = [[a, [b[0], a[1]], b], [a, [a[0], b[1]], b]];
		[0.25, 0.5, 0.75].forEach(function (f) {
			var mx = a[0] + (b[0] - a[0]) * f, my = a[1] + (b[1] - a[1]) * f;
			rs.push([a, [mx, a[1]], [mx, b[1]], b], [a, [a[0], my], [b[0], my], b]);
		});
		rs.forEach(function (r) {
			r = r.filter(function (p, i) { return !i || Math.abs(p[0] - r[i - 1][0]) + Math.abs(p[1] - r[i - 1][1]) > 0.01; });
			var hits = 0, len = 0.6 * (r.length - 2);
			for (var i = 1; i < r.length; i++) {
				var p = r[i - 1], q = r[i], L = Math.abs(q[0] - p[0]) + Math.abs(q[1] - p[1]);
				len += L;
				for (var s = 0; s <= L; s += 0.25) {
					var x = p[0] + (q[0] - p[0]) * s / L, y = p[1] + (q[1] - p[1]) * s / L;
					avoid.forEach(function (bx) { if (x > bx[0] && x < bx[2] && y > bx[1] && y < bx[3]) hits++; });
				}
			}
			if (r.length < 2) return;
			var u = under ? under(r) : 0;
			if (!best || hits < best.hits || (hits === best.hits && (u < best.u || (u === best.u && len < best.len)))) best = { r: r, hits: hits, u: u, len: len };
		});
	});
	return best ? best.r : [starts[0], b];
}
function arc(id, p0, p1, bulge, mesh) {
	var c = arcCtrl(p0, p1, bulge), d = qd(p0, c, p1);
	var track = mesh ? 'stroke:' + MESH + ';stroke-opacity:.3;stroke-width:11' : 'stroke:#ffffff;stroke-opacity:.07;stroke-width:9';
	var a = offQ(p0, c, p1, 3.0), b = offQ(p1, c, p0, 3.0);
	var pts = [];
	for (var i = 0; i <= 40; i++) { var t = i / 40; pts.push([(1 - t) * (1 - t) * p0[0] + 2 * t * (1 - t) * c[0] + t * t * p1[0], (1 - t) * (1 - t) * p0[1] + 2 * t * (1 - t) * c[1] + t * t * p1[1]]); }
	return { pts: pts, mid: pts[20], svg: '<g data-link="' + esc(id) + '" class="lk">' +
		'<path d="' + d + '" style="fill:none;' + track + ';stroke-linecap:round"/>' +
		'<path d="' + d + '" style="fill:none;stroke:rgba(255,255,255,.16);stroke-width:1;stroke-linecap:round"/>' +
		'<path d="' + d + '" data-alt="' + esc(id) + '" class="hide" style="fill:none;stroke-width:2;stroke-linecap:round;stroke-dasharray:1 7"/>' +
		'<ellipse cx="' + n1(p1[0]) + '" cy="' + n1(p1[1]) + '" rx="' + px(6.5) + '" ry="' + px(3.7) + '" style="fill:rgba(16,22,25,.55);stroke:rgba(255,255,255,.55);stroke-width:1"/>' +
		lane(qd(a[0], a[1], a[2]), DNT, DN, id + '|dn') + lane(qd(b[0], b[1], b[2]), UPT, UP, id + '|up') + '</g>' };
}

/* Build the whole map for one layout (only when devices get or lose a stand). */
function buildMap(net, L) {
	var objs = [objWan(), objRouter(net.router.model)], links = [], arcs = [], pipes = [], hubs = [], zones = [], marks = [];
	var HR = objs[1].hub || P(7.1, 7.1, 2.2);
	/* Pipes are cables, arcs are Wi-Fi: a node on a wired backhaul gets a pipe on the floor from the router (or from the node it
	   is wired behind), and a device on a node's port one from the node. Their routes go round what is on the floor: the
	   internet terminal and its pipe, the tray, the router's own pipes and stands, and the other nodes' zones. */
	var around = wanArea(G);
	if (L.tray.length || L.hidden.length) around.push([G.tray.cx - 1.2, G.tray.cy - 1.0, G.tray.cx + 1.2, G.tray.cy + 1.0]);
	var hubBox = {};   /* a switch's own stand: the cables of the nodes on it leave from there */
	L.wired.forEach(function (x) {
		var bx = [x.slot.cx - 1.0, x.slot.cy - 1.0, x.slot.cx + 1.0, x.slot.cy + 1.0];
		around.push(bx);
		if (x.hub) hubBox[x.dev.id] = bx;
		x.slot.route.forEach(function (p, i) { if (i) around.push(box2(x.slot.route[i - 1], p, 0.4)); });
	});
	var hubAt = function (nd) { var id = L.hubOf && L.hubOf[nd.id]; return id ? L.wired.filter(function (x) { return x.dev.id === id; })[0] : null; };
	L.devs.forEach(function (x) { if (!x.dev.node) around.push([x.slot.cx - 0.9, x.slot.cy - 0.9, x.slot.cx + 0.9, x.slot.cy + 0.9]); });
	var slotOf = function (node) { for (var i = 0; i < L.nodes.length; i++) if (L.nodes[i].node === node) return L.nodes[i].slot; return null; };
	/* and, of the ways round them, one under no label where it can (the labels stand where the fit put them): the traffic shows */
	var labRs = [];
	Object.keys(L.labs || {}).forEach(function (id) { var b = L.labs[id]; if (b) labRs.push([id, [b.x, b.y + 5, b.x + b.w, b.y + G.hit - 5]]); });
	L.devs.concat(L.wired).forEach(function (x) { var b = x.lab; if (b) labRs.push([x.dev.id, [b.x, b.y + 5, b.x + b.w, b.y + G.hit - 5]]); });
	var underLabs = function (from, to) {
		return function (r) {
			var pa = pathOf(r.map(function (w) { return P(w[0], w[1], 0.1); }), from, to);
			pa.nodeCable = /^node:/.test(to);
			return labRs.filter(function (l) { return l[0] !== to && pathUnder(pa, l[1], l[0]); }).length;
		};
	};
	L.nodes.forEach(function (x, i) {
		var s = x.slot, o = objNode(x.node.id, s.cx, s.cy, x.node.model);
		objs.push(o);
		var z = s.zone, t = P(s.text[0], s.text[1]);
		zones.push('<g data-zone="' + esc(x.node.id) + '" class="ob">' + poly([P(z[0], z[1]), P(z[2], z[1]), P(z[2], z[3]), P(z[0], z[3])], 'fill:rgba(169,156,245,.09);stroke:rgba(169,156,245,.55);stroke-width:1;stroke-dasharray:5 5') +
			'<text transform="matrix(' + CC.toFixed(4) + ' 0.5 ' + (-CC).toFixed(4) + ' 0.5 ' + n1(t[0]) + ' ' + n1(t[1]) + ')" style="font-size:11px;font-weight:700;letter-spacing:.12em;fill:rgba(205,197,252,.9)">' + esc(('via ' + x.node.name).toUpperCase().slice(0, 22)) + '</text></g>');
		var nd = x.node, vs = nd.viaWired && nd.via && slotOf(nd.via), hb = !vs && hubAt(nd), a;
		if (nd.online && (nd.wiredPort || nd.viaWired)) {
			/* round the router's things, the other zones, and the stands in its own zone; from a switch, round the router too */
			var avoid = (hb ? around.filter(function (bx) { return bx !== hubBox[hb.dev.id]; }).concat([RT_PLATE]) : around).concat(
				L.nodes.filter(function (y) { return y !== x && (!vs || y.slot !== vs); }).map(function (y) { return y.slot.zone; }),
				L.devs.filter(function (y) { return y.dev.node === nd; }).map(function (y) { return [y.slot.cx - 0.9, y.slot.cy - 0.9, y.slot.cx + 0.9, y.slot.cy + 0.9]; }));
			var from = vs ? nd.via.id : hb ? hb.dev.id : 'router';
			x.route = floorRoute(hb ? [[hb.slot.cx, hb.slot.cy]] : nodeStarts(vs), [s.cx, s.cy], avoid, underLabs(from, nd.id));
			a = pipe(nd.id, x.route);
			links.push(a.svg); pipes.push(a);
			a.from = from; a.nodeCable = true;
		} else { a = arc(nd.id, HR, o.hub, 0.2, true); arcs.push(a); a.from = 'router'; }
		a.to = nd.id;
		hubs.push('<ellipse cx="' + n1(o.hub[0]) + '" cy="' + n1(o.hub[1]) + '" rx="' + px(8) + '" ry="' + px(4.6) + '" style="fill:rgba(16,22,25,.6);stroke:' + MESH + ';stroke-width:1.2"/>');
		hubs.push('<ellipse cx="' + n1(o.hub[0]) + '" cy="' + n1(o.hub[1]) + '" rx="' + px(8) + '" ry="' + px(4.6) + '" class="df-a df-ripple" style="fill:none;stroke:' + MESH + ';stroke-width:1.2;animation-delay:-1.3s"/>');
		var m = a.mid;
		marks.push('<g data-mk="' + esc(x.node.id) + ':off" class="hide"><circle cx="' + n1(m[0]) + '" cy="' + n1(m[1]) + '" r="9" style="fill:var(--surface);stroke:' + BAD + ';stroke-width:1.4"/>' +
			'<path d="M' + n1(m[0] - 3.5) + ' ' + n1(m[1] - 3.5) + ' l7 7 M' + n1(m[0] + 3.5) + ' ' + n1(m[1] - 3.5) + ' l-7 7" style="fill:none;stroke:' + BAD + ';stroke-width:1.8;stroke-linecap:round"/></g>');
		marks.push('<g data-mk="' + esc(x.node.id) + ':warn" class="hide"><circle cx="' + n1(m[0]) + '" cy="' + n1(m[1]) + '" r="9" style="fill:var(--surface);stroke:' + WARN + ';stroke-width:1.4"/>' +
			'<path d="M' + n1(m[0]) + ' ' + n1(m[1] - 4.5) + ' v6 M' + n1(m[0]) + ' ' + n1(m[1] + 4.5) + ' v.01" style="fill:none;stroke:' + WARN + ';stroke-width:2;stroke-linecap:round"/></g>');
		x.obj = o;
	});
	var hubOf = function (dv) { for (var i = 0; i < L.nodes.length; i++) if (L.nodes[i].node === dv.node) return L.nodes[i].obj.hub; return HR; };
	L.devs.forEach(function (x) {
		var o = objDevice(x.dev.id, x.dev.kind, x.slot.cx, x.slot.cy, x.slot.face), ns = x.dev.node && x.dev.link === 'wired' && slotOf(x.dev.node);
		objs.push(o);
		if (ns) {   /* on the node's port: a pipe from the node, round the zone's other stands and the node's own pipe */
			var others = L.devs.filter(function (y) { return y !== x && y.dev.node === x.dev.node; }).map(function (y) { return [y.slot.cx - 0.9, y.slot.cy - 0.9, y.slot.cx + 0.9, y.slot.cy + 0.9]; });
			L.nodes.forEach(function (y) { if (y.node === x.dev.node && y.route) y.route.forEach(function (p, i) { if (i) others.push(box2(y.route[i - 1], p, 0.35)); }); });
			var p = pipe(x.dev.id, floorRoute([[ns.cx, ns.cy]], [x.slot.cx, x.slot.cy], others, underLabs(x.dev.node.id, x.dev.id)));
			links.push(p.svg); pipes.push(p);
			p.from = x.dev.node.id; p.to = x.dev.id;
		} else {
			var a2 = arc(x.dev.id, hubOf(x.dev), o.target, x.bend != null ? x.bend : x.dev.node ? 0.3 : 0.22, false);   /* bent as the fit chose */
			a2.from = x.dev.node ? x.dev.node.id : 'router'; a2.to = x.dev.id;
			arcs.push(a2);
		}
	});
	var wp = pipe('wan', wanRoute());
	links.push(wp.svg); pipes.push(wp);
	wp.from = 'wan'; wp.to = 'router';
	L.wired.forEach(function (x) {
		objs.push(objDevice(x.dev.id, x.dev.kind, x.slot.cx, x.slot.cy, 'L'));
		var wt = pipe(x.dev.id, x.slot.route);
		links.push(wt.svg); pipes.push(wt);
		wt.from = 'router'; wt.to = x.dev.id;
	});
	if (L.tray.length || L.hidden.length) {
		var tr = objTray(G.tray.cx, G.tray.cy);
		objs.push(tr);
		var ta = arc('more', HR, tr.target, 0.2, false);
		ta.from = 'router'; ta.to = 'more';
		arcs.push(ta);
		var tc = P(G.tray.cx, G.tray.cy, 0.02);
		marks.push('<g data-mk="more:on" class="hide">' + ell(tc, 1.42, 'fill:none;stroke:' + ACC + ';stroke-width:1.4') + ell(tc, 1.42, 'fill:none;stroke:' + ACC + ';stroke-width:1.2', 'df-a df-ripple') + '</g>');
	}
	objs.sort(function (a, b) { return a.depth - b.depth; });
	hubs.push('<ellipse cx="' + n1(HR[0]) + '" cy="' + n1(HR[1]) + '" rx="' + px(9) + '" ry="' + px(5.2) + '" style="fill:rgba(16,22,25,.6);stroke:' + ACC + ';stroke-width:1.2"/>');
	hubs.push('<ellipse cx="' + n1(HR[0]) + '" cy="' + n1(HR[1]) + '" rx="' + px(9) + '" ry="' + px(5.2) + '" class="df-a df-ripple" style="fill:none;stroke:' + ACC + ';stroke-width:1.2"/>');

	/* the room: slab, two low walls, a grid and the fibre wall plate */
	var WT = 0.35, WH = 1.1, floor = [], x0 = G.x0, y0 = G.y0, X1 = G.x1, Y1 = G.y1, FW = X1 - x0;
	floor.push(poly([P(x0 - WT, Y1, 0), P(X1, Y1, 0), P(X1, Y1, -0.45), P(x0 - WT, Y1, -0.45)], 'fill:var(--wall1)'));
	floor.push(poly([P(X1, y0 - WT, 0), P(X1, Y1, 0), P(X1, Y1, -0.45), P(X1, y0 - WT, -0.45)], 'fill:var(--wall2)'));
	floor.push(poly([P(x0 - WT, y0 - WT), P(X1, y0 - WT), P(X1, Y1), P(x0 - WT, Y1)], 'fill:url(#ar-floor)'));
	var g = [];
	for (var i = x0 + 1; i < X1; i++) { var a0 = P(i, y0), a1 = P(i, Y1); g.push('M' + n1(a0[0]) + ' ' + n1(a0[1]) + ' L' + n1(a1[0]) + ' ' + n1(a1[1])); }
	for (var k = y0 + 1; k < Y1; k++) { var b0 = P(x0, k), b1 = P(X1, k); g.push('M' + n1(b0[0]) + ' ' + n1(b0[1]) + ' L' + n1(b1[0]) + ' ' + n1(b1[1])); }
	floor.push('<path d="' + g.join(' ') + '" style="fill:none;stroke:rgba(255,255,255,.045);stroke-width:1"/>');
	floor.push(pline([P(x0 - WT, Y1), P(X1, Y1), P(X1, y0 - WT)], 'fill:none;stroke:rgba(255,255,255,.22);stroke-width:1'));
	var w = new Obj('wall', 0, 0, 0);
	w.box(x0 - WT, y0 - WT, 0, WT, Y1 - y0 + WT, WH, M_WALL);
	w.line('R', 0.03, 0.12, 1, 0.12, 'rgba(0,0,0,.35)', 1);
	w.box(x0, y0 - WT, 0, FW, WT, WH, M_WALL);
	w.line('L', 0, 0.12, 1, 0.12, 'rgba(0,0,0,.3)', 1);
	var bw = w.last;
	w.face('L', (G.wx - 0.255 - x0) / FW, 0.3, (G.wx + 0.255 - x0) / FW, 0.72, 'fill:#c9d1d4;stroke:#6b777c;stroke-width:.7', bw);
	var pp = w.fp('L', (G.wx - x0) / FW, 0.5, bw);
	w.svg.push('<circle cx="' + n1(pp[0]) + '" cy="' + n1(pp[1]) + '" r="' + px(1.7) + '" style="fill:' + DN + '"/>');
	floor = floor.concat(w.svg);
	floor.push(pline([P(G.wx, y0, 0.42), P(G.wx, y0, 0.06), P(G.wx, G.wy - 0.525, 0.06)], 'fill:none;stroke:#11181b;stroke-width:' + px(4.5) + ';stroke-linecap:round;stroke-linejoin:round'));
	floor.push(pline([P(G.wx, y0, 0.42), P(G.wx, y0, 0.06), P(G.wx, G.wy - 0.525, 0.06)], 'fill:none;stroke:#3f7fa6;stroke-width:' + px(1.8) + ';stroke-linecap:round;stroke-linejoin:round'));

	/* Shadows: every drawing's in one shape, its edge softened by six faint outlines rather than a blur filter. A blur is
	   worked out again for every frame the map moves, and at 400% that is more than the browser can draw in time. */
	var sd = '', sh = [];
	objs.forEach(function (o) {
		o.shadow.forEach(function (s) {
			var X = s[0], Y = s[1], dx = s[2], dy = s[3], sx = s[4], sy = s[5];
			sd += 'M' + ptsS([P(X, Y + dy), P(X + dx, Y + dy), P(X + dx + sx, Y + dy + sy), P(X + dx + sx, Y + sy), P(X + sx, Y + sy), P(X, Y)]).replace(/ /g, ' L') + 'Z';
		});
	});
	if (sd) {
		[12, 10, 8, 6, 4, 2].forEach(function (w) { sh.push('<path d="' + sd + '" style="fill:none;stroke:#000000;stroke-opacity:.13;stroke-width:' + w + ';stroke-linejoin:round"/>'); });
		sh.push('<path d="' + sd + '" style="fill:#000000;fill-opacity:.62"/>');
	}

	/* labels: real buttons over the scene, placed where they hit nothing */
	var labels = placeLabels(net, L, objs, arcs.concat(pipes));
	var leaders = labels.map(function (lb) {
		return '<g data-lead="' + esc(lb.id) + '" class="ob"><path d="M' + n1(lb.px) + ' ' + n1(lb.py) + ' L' + n1(lb.ax) + ' ' + n1(lb.ay) + '" style="fill:none;stroke:rgba(255,255,255,.4);stroke-width:1"/>' +
			'<circle cx="' + n1(lb.ax) + '" cy="' + n1(lb.ay) + '" r="2" style="fill:#f0efec"/></g>';
	});
	var grad = function (id, a, b, c) {
		return '<linearGradient id="' + id + '" x1="0" y1="0" x2="1" y2="1"><stop offset="0" style="stop-color:' + a + '"/>' + (c ? '<stop offset=".55" style="stop-color:' + b + '"/>' : '') + '<stop offset="1" style="stop-color:' + (c || b) + '"/></linearGradient>';
	};
	var defs = '<defs><linearGradient id="ar-floor" x1="0" y1="0" x2="1" y2="1"><stop offset="0" style="stop-color:var(--floor1)"/><stop offset="1" style="stop-color:var(--floor2)"/></linearGradient>' +
		grad('ar-scr1', '#123049', '#2c76a6', '#6cc6ea') + grad('ar-scr2', '#22265a', '#4f57bd', '#a3acf5') + grad('ar-scr3', '#0f2a40', '#2f78a6') + grad('ar-scr4', '#1b3346', '#4a96c0') + grad('ar-scr5', '#1a3a52', '#5aa9d6') +
		'<linearGradient id="ar-beam" x1="0" y1="1" x2="0" y2="0"><stop offset="0" style="stop-color:#59c3ff;stop-opacity:.5"/><stop offset="1" style="stop-color:#59c3ff;stop-opacity:0"/></linearGradient>' +
		'<radialGradient id="ar-halo"><stop offset=".45" style="stop-color:#59c3ff;stop-opacity:.34"/><stop offset="1" style="stop-color:#59c3ff;stop-opacity:0"/></radialGradient>' +
		'<radialGradient id="ar-globe" cx=".36" cy=".32" r=".8"><stop offset="0" style="stop-color:#bfe8ff"/><stop offset=".5" style="stop-color:#59c3ff"/><stop offset="1" style="stop-color:#1e6fa3"/></radialGradient>' +
		'<radialGradient id="ar-glow"><stop offset=".3" style="stop-color:#ffcc00;stop-opacity:.36"/><stop offset="1" style="stop-color:#ffcc00;stop-opacity:0"/></radialGradient>' +
		'<radialGradient id="ar-bulb" cx=".36" cy=".32" r=".8"><stop offset="0" style="stop-color:#fff6d0"/><stop offset=".5" style="stop-color:#ffcc00"/><stop offset="1" style="stop-color:#b38f00"/></radialGradient>' +
		'<linearGradient id="ar-cw" x1="0" y1="0" x2="1" y2="0"><stop offset=".5" style="stop-color:' + M_WHITE.l + '"/><stop offset=".5" style="stop-color:' + M_WHITE.r + '"/></linearGradient>' +
		'<linearGradient id="ar-cd" x1="0" y1="0" x2="1" y2="0"><stop offset=".5" style="stop-color:' + M_DARK.l + '"/><stop offset=".5" style="stop-color:' + M_DARK.r + '"/></linearGradient>' +
		'</defs>';
	var svg = '<svg width="' + G.SW + '" height="' + G.SH + '" viewBox="0 0 ' + G.SW + ' ' + G.SH + '" role="img" aria-label="Isometric map of your network: traffic moving between the internet, the router, its AiMesh nodes and each device">' +
		defs + floor.join('') + zones.join('') + links.join('') + '<g style="opacity:.3">' + sh.join('') + '</g>' +
		objs.map(function (o) { return '<g data-obj="' + esc(o.id) + '" class="ob">' + o.svg.join('') + '</g>'; }).join('') +
		arcs.map(function (a) { return a.svg; }).join('') + hubs.join('') + marks.join('') + leaders.join('') + '</svg>';
	var html = labels.map(function (lb) {
		return '<button type="button" class="ar-lb' + (lb.x3 ? ' x3' : '') + '" data-id="' + esc(lb.id) + '" style="left:' + lb.x + 'px;top:' + lb.y + 'px;width:' + lb.w + 'px;height:' + G.hit + 'px;justify-content:' + lb.just + '" aria-pressed="false">' +
			'<span><span class="n">' + esc(lb.name) + '</span><span class="v"></span>' + (lb.x3 ? '<span class="x">' + esc(lb.x3) + '</span>' : '') + '</span></button>';
	}).join('');
	return { svg: svg, labels: html };
}

/* Label widths come from the real text, measured once. */
var ctx2d = null, textWs = {};
function textW(s, bold, size) {
	var k = (bold ? 'b' : '') + (size || 11) + '|' + s;
	if (textWs[k] !== undefined) return textWs[k];
	try {
		ctx2d = ctx2d || document.createElement('canvas').getContext('2d');
		ctx2d.font = (bold ? '700 ' : '') + (size || 11) + 'px system-ui, -apple-system, "Segoe UI", Arial, sans-serif';
		return (textWs[k] = ctx2d.measureText(s).width);
	} catch (e) { return s.length * 6.6 * (size || 11) / 11; }
}
/* Labels: every one already has a spot next to its drawing, on nothing else (mapLayout's, from fitStands). Here, with the
   arcs known, each looks once more over the free spots near its drawing (labelSpots: none is far, Room.spotFree: on
   nothing, and no line crosses another) and moves when another is better: a shorter line, fewer packets passing under it. */
function placeLabels(net, L, objs, arcs) {
	var R = new Room(), out = [], byId = {};
	objs.forEach(function (o) { byId[o.id] = o; });
	var items = [{ id: 'router', name: rtName(net) }, { id: 'wan', name: 'Internet' }];
	L.nodes.forEach(function (x) { items.push({ id: x.node.id, name: x.node.name, x3: G.big ? thirdLine(x.node) : '' }); });
	L.wired.concat(L.devs).forEach(function (x) { items.push({ id: x.dev.id, name: x.dev.name, x3: G.big ? thirdLine(x.dev) : '', lab: x.lab }); });
	if (L.tray.length || L.hidden.length) items.push({ id: 'more', name: trayName(L.tray, L.hidden) });
	items = items.filter(function (it) { it.o = byId[it.id]; it.lab = it.lab || (L.labs || {})[it.id]; return it.o && it.lab; });
	items.forEach(function (it) {
		it.e = { bb: it.o.bbox(), wide: it.id === 'router' };
		R.objs.push(it.e);
		R.labs.push([it.lab.x, it.lab.y + 5, it.lab.x + it.lab.w, it.lab.y + G.hit - 5]);
		R.lines.push([it.lab.px, it.lab.py, it.lab.ax, it.lab.ay]);
	});
	var paths = arcs.map(function (a) { var pa = pathOf(a.pts, a.from, a.to); pa.nodeCable = !!a.nodeCable; return pa; });
	/* what a spot costs: its line's length in pixels; a spot over a traffic line (but at the line's own ends) is no spot:
	   the traffic must show */
	var cost = function (c, w, id) {
		var r = [c.x, c.y + 5, c.x + w, c.y + G.hit - 5];
		if (paths.some(function (pa) { return pa.to !== id && pathUnder(pa, r, id); })) return Infinity;
		return Math.sqrt((c.px - c.ax) * (c.px - c.ax) + (c.py - c.ay) * (c.py - c.ay));
	};
	for (var pass = 0; pass < 2; pass++) items.forEach(function (it, k) {
		var lab = it.lab, w = lab.w, best = null, bc = cost(lab, w, it.id) - 1;
		labelSpots(it.e.bb, it.o.anchor[0], w).forEach(function (c) {
			if (c.d >= bc || !R.spotFree(c, w, it.e, k)) return;
			var v = cost(c, w, it.id);
			if (v < bc) { bc = v; best = c; }
		});
		if (!best) return;
		it.lab = { x: Math.round(best.x), y: Math.round(best.y), w: w, px: best.px, py: best.py, ax: best.ax, ay: best.ay, just: best.just };
		R.labs[k] = [best.x, best.y + 5, best.x + w, best.y + G.hit - 5];
		R.lines[k] = [best.px, best.py, best.ax, best.ay];
	});
	items.forEach(function (it) {
		var b = it.lab;
		out.push({ id: it.id, name: labelName(it.name), x3: it.x3 || '', x: b.x, y: b.y, w: b.w, just: b.just, px: b.px, py: b.py, ax: b.ax, ay: b.ay });
	});
	return out;
}

/* ---------------------------------------------------------------- selection: what lights up */
function chainOf(net, id) {
	if (!id || id === 'router') return null;
	if (id === 'wan') return ['wan'];
	if (id.indexOf('more') === 0) return ['more'];
	var n = net.byId[id];
	if (!n) return null;
	if (n.id !== id) return chainOf(net, n.id);   /* a managed switch's own address: the switch */
	if (n.sw) return chainOf(net, n.sw.id);   /* a device behind a switch is traced to the switch */
	var hub = function (nid) { var h = A.layout && A.layout.hubOf && A.layout.hubOf[nid]; return h ? [h] : []; };   /* the switch a node's cable comes from */
	if (n.mac && id.indexOf('node:') === 0) return hub(id).concat([id], n.devs.map(function (dv) { return dv.id; }), n.devs.some(function (dv) { return inTray(dv.id); }) ? ['more'] : []);   /* its clients on the tray light the tray */
	var end = inTray(id) ? 'more' : id;   /* a device on the tray is traced to the tray */
	return n.node ? hub(n.node.id).concat([n.node.id, end]) : [end];
}
function isMore(id) { return !!id && id.indexOf('more') === 0; }
function inTray(id) { return !!(A.layout && A.layout.tray.some(function (dv) { return dv.id === id; })); }
/* The devices behind the "+N more" that is open: the map's tray, or one Flow group's "+N more" row.
   open: the list shows (the group itself or one of its devices is selected). */
function hiddenSet(net) {
	var sel = A.sel, devs = null, key = 'more', title = '', nodes = [];
	/* a switch, or a device behind one: the list of its devices, in either view */
	var x = sel && net && net.byId[sel], sw = x && (x.behind ? x : x.sw);
	if (sw) return { key: sw.id, title: sw.name, devs: sw.behind, nodes: [], open: true, dev: null,
		note: 'The devices behind it. The port counts them together, so their traffic is the switch\'s: pick one for its details.' };
	if (A.tab === 'map') {
		if (!A.layout || !(A.layout.tray.length || A.layout.hidden.length)) return null;
		devs = A.layout.tray; nodes = A.layout.hidden; title = 'On the tray';
	} else {
		var rows = [];
		(A.flowGs || []).forEach(function (g) { g.rows.forEach(function (r) { if (r.more) rows.push({ g: g, r: r }); }); });
		if (!rows.length) return null;
		var hit = rows.filter(function (x) { return x.r.id === sel || x.r.more.some(function (dv) { return dv.id === sel; }); })[0];
		if (hit) { devs = hit.r.more; key = hit.r.id; title = hit.g.label; }
		else { devs = []; rows.forEach(function (x) { devs = devs.concat(x.r.more); }); title = 'Grouped'; }
	}
	var has = devs.some(function (dv) { return dv.id === sel; });
	return { key: key, title: title, devs: devs, nodes: nodes, open: isMore(sel) || has, dev: has ? net.byId[sel] : null };
}
function selValid(net) {
	if (A.sel && !net.byId[A.sel] && !isMore(A.sel)) A.sel = null;
	if (A.sel && net.byId[A.sel] && net.byId[A.sel].hubOnly && !hubDrawn(A.sel)) A.sel = null;   /* a switch only nodes are on is only on the map */
	if (isMore(A.sel) && !hiddenSet(net)) A.sel = null;
	return A.sel;
}
function pick(id) { A.sel = A.sel === id || id === 'router' ? null : id; render(); }
/* In the list: tapping the selected device again goes back to its group, so the list stays open. */
function pickHidden(id) { A.sel = A.sel === id ? (A.moreKey || 'more') : id; render(); }
function closeMore() {
	/* back to what opened the list: the tray, a "+N more" row, or a switch */
	var back = A.tab === 'map' ? (A.mapRefs && (A.mapRefs.labels[A.moreKey] || A.mapRefs.labels.more)) : (A.flowRefs && A.flowRefs.rows[A.moreKey]);
	A.sel = null; render();
	if (back && $('arMore').contains(document.activeElement)) back.focus();
}

/* ---------------------------------------------------------------- rendering */
function render() {
	var net = A.net;
	var root = $('ar');
	if (!root) return;
	root.className = [A.paused ? 'paused' : '', A.big ? 'big' : '', A.big && A.narrow ? 'narrow' : '', A.pz.s > 1 ? 'zoomed' : '', A.moving ? 'moving' : '',
		A.theme ? 'th-' + A.theme : '', A.anim ? 'anim' : ''].join(' ').replace(/^ +| +$/g, '').replace(/ +/g, ' ');
	if (!net) { var h = haltNotice(); setNotice(h ? h[0] : 'Starting the sampler on the router…', h ? h[1] : MUTED); return; }
	try { renderSummary(net); } catch (e) { logErr(e); }
	if (A.tab === 'map') { try { renderMap(net); } catch (e) { logErr(e); } }
	else { try { renderFlow(net); } catch (e) { logErr(e); } }
	try { renderReadout(net); renderSide(net); renderFoot(net); } catch (e) { logErr(e); }
}
function logErr(e) { if (window.console) console.error('Arteria:', e); }
function setLive() {
	var b = $('arLive'), t = $('arLiveTxt');
	if (!b) return;
	var cls = 'ar-live', txt;
	if (A.paused) txt = 'Paused';
	else if (document.hidden) txt = 'Hidden';
	else if (A.halt && A.halt.gaveup) { txt = 'Stopped · try again'; cls += ' warn'; }
	else if (A.halt) { txt = 'Router busy · paused'; cls += ' warn'; }
	else if (!A.fresh) { txt = 'Connecting…'; cls += ' warn'; }
	else if (stale()) { txt = 'Waiting for the router'; cls += ' warn'; }
	else { txt = 'Live · every ' + A.interval + ' s'; cls += ' live'; }
	b.className = cls; t.textContent = txt;
	b.setAttribute('aria-pressed', A.paused ? 'true' : 'false');
}
function renderSummary(net) {
	var s = $('arSum');
	s.innerHTML = '<span class="v" aria-label="Internet download ' + esc(full(net.wan.dn)) + '"><span class="dn" aria-hidden="true">↓</span> <b>' + esc(full(net.wan.dn)) + '</b></span>' +
		'<span class="v" aria-label="Internet upload ' + esc(full(net.wan.up)) + '"><span class="up" aria-hidden="true">↑</span> <b>' + esc(full(net.wan.up)) + '</b></span><span class="k n">' + net.clients + ' clients</span>';
}
function haltNotice() {
	var h = A.halt;
	if (!h) return null;
	if (h.gaveup) return ['No samples from the router for a minute, so Arteria stopped asking for them. Run arteria.sh status on the router, then tap Stopped to try again.', WARN];
	var why = h.paused === 'memory' ? 'is low on memory (' + h.mem + ' MB available)' : h.paused === 'slow' ? 'took over 15 s for each sample' :
		'is busy (load ' + h.load + ' on ' + h.cpus + ' cores)';
	return ['The router ' + why + ', so Arteria paused to leave it alone. It tries again in about 2 minutes.', WARN];
}
function noticeFor(net) {
	if (A.paused) return ['Paused. The router stops sampling (unless another Arteria tab is open).', MUTED];
	var h = haltNotice(); if (h) return h;
	if (!A.fresh) return [Date.now() - A.started > 20000 ? 'No samples from the router. Is Arteria installed? Run arteria.sh status on the router.' : 'Starting the sampler on the router…', Date.now() - A.started > 20000 ? ACC : MUTED];
	if (stale()) return ['The router stopped sending samples. Retrying…', WARN];
	for (var i = 0; i < net.nodes.length; i++) {
		var n = net.nodes[i];
		if (!n.online) return [n.name + ' is offline. Its devices may rejoin through the router.', BAD];
		if (n.weak) return ['Weak backhaul: ' + n.name + ' links at ' + (n.bhRssi || '?') + ' dBm, ' + (n.bhPhy || '?') + ' Mb/s.', WARN];
		if (n.state === 'nokey') return [n.name + ': per-device traffic needs node access. Run arteria.sh nodekey on the router.', WARN];
		if (n.state === 'hostkey') return [n.name + ' has a new SSH identity (reset?). Run arteria.sh nodekey to trust it again.', WARN];
		if (n.state === 'down') return [n.name + ' isn\'t answering over SSH, so its devices show without numbers.', WARN];
		if (n.state === 'crash') return ['Something on ' + n.name + ' crashed while Arteria read it. Run arteria.sh nodes test on the router: it says what.', WARN];
		if (n.state === 'busy') return ['The router is busy, so Arteria reads ' + n.name + ' only once it calms down. Its devices show without numbers meanwhile.', MUTED];
		if (n.state === 'off') return ['Node access is off (NODES=off): ' + n.name + ' shows its backhaul total only.', MUTED];
	}
	if (net.total.sdn + net.total.sup < 0.05) return ['The network is idle. Packets thin out as throughput falls.', INK2];
	return null;
}
function setNotice(text, color) {
	['arNoticeMap', 'arNoticeFlow'].forEach(function (id) {
		var el = $(id);
		if (!el) return;
		el.querySelector('.tx').textContent = text;
		el.querySelector('.sw').style.background = color;
	});
}

/* the map, every poll: classes and numbers only (the scene is rebuilt only when stands change) */
function renderMap(net) {
	if (G.big && Math.min(net.nodes.length, 3) !== G.nodes) fit();   /* a node joined or left: its zone */
	var L = mapLayout(net), sig = mapSignature(L);
	A.layout = L;
	if (sig !== A.mapSig) {
		var b = buildMap(net, L);
		$('arMapScene').innerHTML = b.svg;
		pzApply();   /* a new scene keeps the zoom */
		$('arMapLabels').innerHTML = b.labels;
		A.mapSig = sig; A.slotAt = A.gotAny ? Date.now() : 0;
		var refs = { lanes: [], links: {}, alts: {}, objs: {}, leads: {}, rings: {}, zones: {}, marks: {}, labels: {} };
		var root = $('arMap');
		Array.prototype.forEach.call(root.querySelectorAll('[data-lane]'), function (el) { refs.lanes.push(el); });
		[['data-link', 'links'], ['data-alt', 'alts'], ['data-obj', 'objs'], ['data-lead', 'leads'], ['data-ring', 'rings'], ['data-zone', 'zones'], ['data-mk', 'marks']].forEach(function (p) {
			Array.prototype.forEach.call(root.querySelectorAll('[' + p[0] + ']'), function (el) { refs[p[1]][el.getAttribute(p[0])] = el; });
		});
		Object.keys(refs.objs).forEach(function (id) { refs.objs[id].addEventListener('click', function () { pick(id); focusMore(); }); });   /* a drawing does what its label does */
		Array.prototype.forEach.call(root.querySelectorAll('.ar-lb'), function (el) {
			refs.labels[el.getAttribute('data-id')] = el;
			el.addEventListener('click', function () { pick(el.getAttribute('data-id')); focusMore(); });
			if (el.getAttribute('data-id') === 'more') el.setAttribute('aria-controls', 'arMore');
		});
		A.mapRefs = refs;
	}
	var R = A.mapRefs, sel = selValid(net), on = chainOf(net, sel);
	if (sel && net.byId[sel]) sel = (net.byId[sel].sw || net.byId[sel]).id;   /* a device behind a switch, or a managed switch's own address: the switch is what's drawn */
	var lit = function (id) { return !on || on.indexOf(id) >= 0; };
	var trayDev = inTray(sel) ? net.byId[sel] : null, trayOn = isMore(sel) || !!trayDev;   /* a tray device is selected: the tray's arc carries its packets */
	var trayDn = 0, trayUp = 0, traySdn = 0, traySup = 0;
	L.tray.forEach(function (dv) { trayDn += dv.dn; trayUp += dv.up; traySdn += dv.sdn; traySup += dv.sup; });
	var hubIds = {};   /* the switches nodes are on, drawn: their cable carries the whole port (their label, what they show elsewhere) */
	L.wired.forEach(function (x) { if (x.hub) hubIds[x.dev.id] = 1; });
	var rateOf = function (id) {
		if (id === 'wan') return net.wan;
		if (id === 'more') return { dn: trayDn, up: trayUp, sdn: traySdn, sup: traySup };
		var x = net.byId[id];
		if (!x) return zeroRate();
		return x.bh ? x.bh : x;
	};
	R.lanes.forEach(function (el) {
		var k = el.getAttribute('data-lane').split('|'), x = net.byId[k[0]], hub = hubIds[k[0]] && x && x.hub;
		var r = k[0] === 'more' && trayDev ? trayDev : hub ? hub.s : rateOf(k[0]);
		var bk = x && x.st && x.st !== 'ok' && !hub ? 'bx' : bucketOf(k[0] + '|' + k[1], k[1] === 'dn' ? r.sdn : r.sup);
		if (x && x.mac && k[0].indexOf('node:') === 0 && !x.online) bk = 'bx';
		var cls = el.getAttribute('data-cls') + ' ' + bk;
		if (el.getAttribute('class') !== cls) el.setAttribute('class', cls);
	});
	Object.keys(R.links).forEach(function (id) { R.links[id].setAttribute('class', lit(id) ? 'lk' : 'lk dim'); });
	Object.keys(R.objs).forEach(function (id) {
		if (id === 'wall') return;
		var x = net.byId[id], off = x && ((x.st && x.st === 'off') || (id.indexOf('node:') === 0 && !x.online));
		R.objs[id].setAttribute('class', off ? 'ob off' : (id === 'router' || lit(id) ? 'ob' : 'ob dim'));
		if (R.leads[id]) R.leads[id].setAttribute('class', id === 'router' || lit(id) ? 'ob' : 'ob dim');
	});
	Object.keys(R.alts).forEach(function (id) {
		var x = net.byId[id], c = 'hide';
		if (x && id.indexOf('node:') === 0) c = !x.online ? 'alt-off' : (x.weak ? 'alt-warn' : 'hide');
		else if (x && x.st === 'nodata') c = 'alt-nd';
		R.alts[id].setAttribute('class', c);
	});
	net.nodes.forEach(function (n) {
		var off = !n.online;
		if (R.rings[n.id + ':lit']) { R.rings[n.id + ':lit'].setAttribute('class', off ? 'hide' : ''); R.rings[n.id + ':dead'].setAttribute('class', off ? '' : 'hide'); }
		if (R.zones[n.id]) R.zones[n.id].setAttribute('class', off ? 'ob off' : 'ob');
		if (R.marks[n.id + ':off']) { R.marks[n.id + ':off'].setAttribute('class', off ? '' : 'hide'); R.marks[n.id + ':warn'].setAttribute('class', !off && n.weak ? '' : 'hide'); }
	});
	Object.keys(R.labels).forEach(function (id) {
		var el = R.labels[id], v = el.querySelector('.v'), x = net.byId[id], r = rateOf(id), html;
		if (id === 'router') html = '<span class="c-mut">' + net.clients + ' clients</span>';
		else if (id.indexOf('node:') === 0 && x && !x.online) html = '<span class="c-bad">Offline</span>';
		else if (x && x.st === 'off') html = '<span class="c-bad">Offline</span>';
		else if (x && x.st === 'nodata') html = '<span class="c-mut">Not reported</span>';
		else html = '<span class="c-dn">↓ ' + esc(short(r.dn)) + '</span><span class="c-up" style="margin-left:6px">↑ ' + esc(short(r.up)) + '</span>' +
			(x && x.weak ? '<span class="c-warn"> · weak</span>' : '');
		if (v.innerHTML !== html) v.innerHTML = html;
		var x3 = G.big && x && el.querySelector('.x');
		if (x3) { var t3 = thirdLine(x); if (x3.textContent !== t3) x3.textContent = t3; }
		var isOn = sel === id || (id === 'more' && trayOn);
		if (id === 'more') el.setAttribute('aria-expanded', trayOn ? 'true' : 'false');
		el.className = 'ar-lb' + (x3 ? ' x3' : '') + (isOn ? ' on' : '') + (id === 'router' || lit(id) ? '' : ' dim');
		el.setAttribute('aria-pressed', isOn ? 'true' : 'false');
	});
	if (R.marks['more:on']) R.marks['more:on'].setAttribute('class', trayOn ? '' : 'hide');
	var nt = noticeFor(net) || (trayOn ? ['The tray\'s devices are listed ' + (G.big && !A.narrow ? 'on the right' : 'below the map') + '. Pick one to trace it.', MUTED] : ['Tap a device or its label to trace its path. Tap it again to show everything.', MUTED]);
	setNotice(nt[0], nt[1]);
}

/* ---------------------------------------------------------------- the flow (Sankey) */
var PZMAX = 4;   /* the expanded map zooms in up to four times */
var FBW = { src: 10, rt: 12, link: 10, mesh: 10, dev: 8 }, FGAP = 3, FGGAP = 11, FSGAP = 34, FKCAP = 11.5;
/* The big view's flow: columns spread across the stage, a row for every device (up to 60), wider rows
   with more columns, and no height limit: the stage scrolls instead of the ribbons shrinking. */
function flowGeom(w, h) {
	var rowW = Math.min(420, Math.round(w * 0.34)), dev = w - rowW - 22, k = (dev - 16) / 500;
	return { x: { src: 96, rt: Math.round(96 + 110 * k), link: Math.round(96 + 218 * k), mesh: Math.round(96 + 354 * k), dev: dev }, rowLeft: dev + 14, rowW: rowW,
		rows: 60, rowMin: 34, target: Math.round(h * 0.45), top: 88, limit: null };
}
/* Which rows the Flow view shows: groups in a fixed order (the router's 5 GHz clients, each node,
   wired, then 2.4 and 6 GHz), names in alphabetical order. A group that can't fit all its devices
   shows its busiest and a "+N more" row; membership is re-checked every 10 s, not every poll. */
function flowGroups(net) {
	var gs = [], visible = net.devs.filter(function (dv) { return dv.st !== 'off' || dv.node; });
	var add = function (id, label, kind, devs, node) { if (devs.length || node) gs.push({ id: id, label: label, kind: kind, devs: devs, node: node || null }); };
	add('r5', '5 GHz', 'wifi', visible.filter(function (dv) { return dv.link === 'wifi' && !dv.node && dv.band === '5'; }));
	net.nodes.forEach(function (n) { add(n.id, n.name, 'node', n.devs.slice(), n); });
	add('lan', 'LAN', 'wired', visible.filter(function (dv) { return dv.link === 'wired' && !dv.node; }));   /* a node's wired devices are in its group */
	add('r24', '2.4 GHz', 'wifi', visible.filter(function (dv) { return dv.link === 'wifi' && !dv.node && dv.band === '2.4'; }));
	add('r6', '6 GHz', 'wifi', visible.filter(function (dv) { return dv.link === 'wifi' && !dv.node && dv.band !== '5' && dv.band !== '2.4'; }));
	if (!gs.length) gs.push({ id: 'r5', label: '5 GHz', kind: 'wifi', devs: [], node: null });   /* nothing connected: an empty band, so the frame still draws */
	/* row budget: every group gets one row; then the busiest devices overall, each costing a row
	   (and its group a "+N more" row while some of it is still hidden) */
	var shown = {}, budget = G.flow.rows;
	gs.forEach(function (g) { g.devs.sort(function (a, b) { return busy(b) - busy(a) || byName(a, b); }); shown[g.id] = []; });
	var rows = function () { return gs.reduce(function (a, g) { var n = shown[g.id].length; return a + Math.max(1, n + (n < g.devs.length ? 1 : 0)); }, 0); };
	/* a device with a row keeps it unless a hidden one is three times busier, so rows don't come and go with every sample */
	var prev = A.flowPick || {}, cands = [], pull = function (c) { return flowHeld('pick|' + c.dv.id, busy(c.dv)) * (prev[c.dv.id] ? 3 : 1); };   /* by recent peaks: a moment's dip doesn't cost a row */
	gs.forEach(function (g) { g.devs.forEach(function (dv) { cands.push({ g: g, dv: dv }); }); });
	cands.sort(function (a, b) { return pull(b) - pull(a) || byName(a.dv, b.dv); });
	cands.forEach(function (c) {
		shown[c.g.id].push(c.dv);
		if (rows() > budget) shown[c.g.id].pop();
	});
	A.flowPick = {}; gs.forEach(function (g) { shown[g.id].forEach(function (dv) { A.flowPick[dv.id] = 1; }); });
	gs.forEach(function (g) {
		var sh = shown[g.id].slice().sort(byName), hidden = g.devs.filter(function (dv) { return sh.indexOf(dv) < 0; });
		g.rows = sh.map(function (dv) { return { id: dv.id, dev: dv }; });
		if (hidden.length) g.rows.push({ id: 'more:' + g.id, more: hidden });
		if (!g.rows.length && g.node) g.rows.push({ id: g.node.id, nodeOnly: g.node });
	});
	return gs;
}
function flowSignature(gs) { return G.key + JSON.stringify(gs.map(function (g) { return [g.id, g.rows.map(function (r) { return r.id; })]; })); }
function buildFlow(gs) {
	var o = [], keys = [], FX0 = G.flow.x;
	var rb = function (key, cls) {
		keys.push(key);
		var dl = function (i) { return (-((hash(key) * 17 + i * 29) % 100) / 100 * 1.4).toFixed(2); };
		return '<g data-rb="' + esc(key) + '" class="rb"><path data-f="' + esc(key) + '" class="rf' + (cls || '') + '" d="M0 0"/>' +
			[0, 1, 2].map(function (i) { return '<path data-s="' + esc(key) + '|' + i + '" class="df-a sk bx" d="M0 0" style="animation-delay:' + dl(i) + 's"/>'; }).join('') + '</g>';
	};
	o.push(rb('src:wan'), rb('src:loc', ' loc'));
	gs.forEach(function (g) {
		o.push(rb('g:' + g.id, g.node ? ' bhc' : ''));
		if (g.node) o.push(rb('m:' + g.id, ' bhc'));
		g.rows.forEach(function (r) { o.push(rb('d:' + r.id, g.node && g.node.state !== 'ok' ? ' nd' : (g.node ? ' bhc' : ''))); });
	});
	o.push('<path data-hl="a" class="rf hl hide" d="M0 0"/><path data-hl="b" class="rf hl hide" d="M0 0"/>');
	var bar = function (key, x, w, cls) { return '<rect data-br="' + esc(key) + '" x="' + x + '" y="0" width="' + w + '" height="0" rx="2" class="' + cls + '"/>'; };
	o.push(bar('src:wan', FX0.src, FBW.src, 'bf'), bar('src:loc', FX0.src, FBW.src, 'bf'));
	o.push('<rect data-br="rt" x="' + FX0.rt + '" y="0" width="' + FBW.rt + '" height="0" rx="2" style="fill:' + ACC + '"/>');
	gs.forEach(function (g) {
		o.push(bar('g:' + g.id, FX0.link, FBW.link, g.node ? 'bm' : 'bf'));
		if (g.node) o.push(bar('n:' + g.id, FX0.mesh, FBW.mesh, 'bm'), '<rect data-br="brk:' + esc(g.id) + '" x="' + (FX0.dev + FBW.dev + 2) + '" y="0" width="2" height="0" rx="1" class="hide" style="fill:#c3c2b7"/>');
		g.rows.forEach(function (r) { o.push(bar('d:' + r.id, FX0.dev, FBW.dev, g.node ? 'bm' : 'bf')); });
	});
	var lbl = function (key, inner) { return '<g data-tx="' + esc(key) + '" transform="translate(0 0)">' + inner + '</g>'; };
	o.push(lbl('src:wan', '<text x="' + (FX0.src - 8) + '" y="-2" style="font-size:12px;font-weight:700;fill:#f0efec;text-anchor:end">Internet</text><text data-t="agg:wan" x="' + (FX0.src - 8) + '" y="12" style="font-size:10.5px;fill:#c3c2b7;text-anchor:end;font-variant-numeric:tabular-nums"></text>'));
	o.push(lbl('src:loc', '<text x="' + (FX0.src - 8) + '" y="-2" style="font-size:12px;font-weight:700;fill:#f0efec;text-anchor:end">Local</text><text data-t="agg:loc" x="' + (FX0.src - 8) + '" y="12" style="font-size:10.5px;fill:#c3c2b7;text-anchor:end;font-variant-numeric:tabular-nums"></text><text x="' + (FX0.src - 8) + '" y="25" style="font-size:10px;fill:#93a9b1;text-anchor:end">LAN ↔ LAN</text>'));
	o.push(lbl('rt', '<text data-t="rtname" x="' + (FX0.rt + 6) + '" y="0" style="font-size:12px;font-weight:700;fill:#ffcc00;text-anchor:middle"></text>'));
	o.push(lbl('rtb', '<text data-t="agg:rt" x="' + (FX0.rt + 6) + '" y="0" style="font-size:10.5px;fill:#c3c2b7;text-anchor:middle;font-variant-numeric:tabular-nums;paint-order:stroke;stroke:#2b3539;stroke-width:4px;stroke-linejoin:round"></text>'));
	gs.forEach(function (g) {
		var nm = g.node ? 'Backhaul' : g.label, pw = Math.round(textW(nm, true) + 70);
		o.push(lbl('g:' + g.id, '<rect x="' + (FX0.link - 4) + '" y="-12.5" width="' + pw + '" height="17" rx="4" style="fill:var(--surface);fill-opacity:.92"/>' +
			'<text x="' + (FX0.link + 2) + '" y="0" style="font-size:11px;font-weight:700;fill:' + (g.node ? '#cdc5fc' : '#f0efec') + '">' + esc(nm) + '<tspan data-t="gv:' + g.id + '" dx="6" style="font-weight:400;fill:#c3c2b7;font-variant-numeric:tabular-nums"></tspan></text>'));
		if (g.node) {
			var nn = g.label.length > 12 ? g.label.slice(0, 11) + '…' : g.label, tip = nn !== g.label ? '<title>' + esc(g.label) + '</title>' : '';
			o.push(lbl('n:' + g.id, '<rect x="' + (FX0.mesh - 4) + '" y="-12.5" width="' + Math.round(textW(nn, true) + 12) + '" height="17" rx="4" style="fill:var(--surface);fill-opacity:.92"/><text x="' + (FX0.mesh + 2) + '" y="0" style="font-size:11px;font-weight:700;fill:#cdc5fc">' + tip + esc(nn) + '</text>'));
		}
	});
	var hs = 'font-size:10px;font-weight:700;letter-spacing:.12em;fill:#93a9b1';
	var heads = '<text data-t="srchead" x="' + (FX0.src - 22) + '" y="68" style="' + hs + ';text-anchor:middle">SOURCE</text>' +
		[[FX0.rt + 6, 'ROUTER'], [FX0.link + 5, 'LINK']].map(function (h) { return '<text x="' + h[0] + '" y="68" style="' + hs + ';text-anchor:middle">' + h[1] + '</text>'; }).join('') +
		(gs.some(function (g) { return g.node; }) ? '<text x="' + (FX0.mesh + 5) + '" y="68" style="' + hs + ';text-anchor:middle">NODE</text>' : '') +
		'<text x="' + (G.flow.rowLeft + 8) + '" y="68" style="' + hs + '">DEVICE</text>';
	var svg = '<svg width="' + G.SW + '" height="' + G.SH + '" viewBox="0 0 ' + G.SW + ' ' + G.SH + '" role="img" aria-label="Flow diagram: traffic between the internet or the local network and each device, through the router and each link; ribbon width follows throughput">' +
		heads + '<g data-mode="1" class="m-dn">' + o.join('') + '</g></svg>';
	var rows = [];
	gs.forEach(function (g) { g.rows.forEach(function (r) {
		rows.push('<button type="button" class="ar-row" data-row="' + esc(r.id) + '" aria-pressed="false" style="top:0;height:' + G.flow.rowMin + 'px;left:' + G.flow.rowLeft + 'px;width:' + G.flow.rowW + 'px">' +
			'<span class="ic"></span><span class="tx"><span class="nm"></span><span class="sb"></span></span>' + (G.big ? '<span class="cx c1"></span><span class="cx c2"></span>' : '') +
			'<span class="vl"><span class="n"></span><span class="u"></span></span></button>');
	}); });
	return { svg: svg, rows: rows.join('') };
}
/* What a Flow row carries (key: 'sdn'/'sup' smoothed, 'dn'/'up' shown), what a group carries, and whether a
   group is a node that can't report per device (then its rows share one ribbon). */
function flowRowVal(r, key) {
	if (r.dev) return r.dev.st === 'ok' ? Math.max(r.dev[key], 0) : 0;
	if (r.more) return r.more.reduce(function (a, dv) { return a + (dv.st === 'ok' ? Math.max(dv[key], 0) : 0); }, 0);
	if (r.nodeOnly) return Math.max(r.nodeOnly.bh[key], 0);
	return 0;
}
function flowGroupVal(g, key) { return g.node ? Math.max(g.node.bh[key], 0) : g.rows.reduce(function (a, r) { return a + flowRowVal(r, key); }, 0); }
function flowAgg(g) { return !!(g.node && g.node.state !== 'ok'); }
/* Where everything goes in the Flow view, from the numbers alone (no DOM): the scale k (px per Mb/s),
   each row's slot, each group's band, the router block and the two sources. The scale is chosen on the
   smoothed rates so it doesn't jump; the ribbons use the shown ones. */
/* The most a row (or a group) needed lately, in steps that double (1, 2, 4…), so rows don't move with every sample:
   reaching a higher step counts at once; a row only shrinks back after half a minute of using well under its step. */
function flowHeld(id, v) {
	var M = A.flowMem || (A.flowMem = {}), m = M[id], now = Date.now(), q = v > 0 ? Math.pow(2, Math.ceil(Math.log(v) / Math.LN2 - 1e-9)) : 0;
	if (!m || q > m.v) M[id] = m = { v: q, t: now };
	else if (v >= m.v * 0.4) m.t = now;
	else if (now - m.t > 30000) M[id] = m = { v: q, t: now };
	return m.v;
}
function flowLayout(gs, net, mode) {
	var f = mode === 'up' ? 'up' : 'dn', bf = mode === 'up' ? 'sup' : 'sdn';
	var lay = function (k, key) {
		var y = G.flow.top, slot = {}, grp = {};
		gs.forEach(function (g, gi) {
			if (gi) y += FGGAP;
			var y0 = y, Hh = 0, n = g.rows.length, gv = flowGroupVal(g, key), gm = flowHeld(key + '|g:' + g.id, gv);
			var aggH = flowAgg(g) && gv > 0 ? Math.max(gv * k, 1.5) : 0, aggM = flowAgg(g) && gm > 0 ? Math.max(gm * k, 1.5) : 0;
			g.rows.forEach(function (r, ri) {
				if (ri) y += FGAP;
				var v = flowAgg(g) ? 0 : flowRowVal(r, key), h = v > 0 ? Math.max(v * k, 1.5) : 0;
				var vm = flowAgg(g) ? 0 : flowHeld(key + '|' + r.id, v), hm = vm > 0 ? Math.max(vm * k, 1.5) : 0;   /* room for its recent peak */
				var sl = Math.max(hm, G.flow.rowMin, aggM ? (aggM - FGAP * (n - 1)) / n : 0);
				slot[r.id] = { top: y, s: sl, h: h, bar: y + (sl - h) / 2 };
				y += sl; Hh += h;
			});
			if (aggH) Hh = aggH;
			/* a node's backhaul can carry more than its listed clients (the node itself, rounding) */
			if (g.node && !flowAgg(g) && gv * k > Hh) Hh = Math.min(gv * k, y - y0);
			grp[g.id] = { y0: y0, y1: y, H: Hh, top: (y0 + y) / 2 - Hh / 2 };
		});
		return { slot: slot, grp: grp, bottom: y };
	};
	var total = gs.reduce(function (a, g) { return a + flowGroupVal(g, bf); }, 0), LIM = G.flow.limit, KK = G.key + f;
	/* What the ribbons must fit in: the page's stage; in the big view the window's height, so a speed test's thick river
	   never makes it scroll. It scrolls only when there are more rows than fit even at their least height. */
	var FIT = LIM || Math.max(G.SH - 14, lay(0, f).bottom + 8);
	/* the scale the traffic asks for, made smaller as far as needed to fit; the last scale is kept while it still fits and
	   isn't far below that, so ribbons don't all resize at every sample */
	var k = Math.min(FKCAP, G.flow.target / Math.max(total, 1e-6)), k0 = A.flowK && A.flowK[KK], kT = k;
	for (var i = 0; i < 160 && lay(k, bf).bottom > FIT - 6; i++) k *= 0.97;
	if (k0 && k0 <= kT * 1.6 && k0 >= k * 0.6 && lay(k0, bf).bottom <= FIT - 6) k = k0;
	var Lf = lay(k, f);
	for (var j = 0; j < 120 && Lf.bottom > FIT; j++) { k *= 0.97; Lf = lay(k, f); }
	(A.flowK || (A.flowK = {}))[KK] = k;
	var grp = Lf.grp, first = grp[gs[0].id], last = grp[gs[gs.length - 1].id];
	var Hr = gs.reduce(function (a, g) { return a + grp[g.id].H; }, 0);
	var rc = (first.top + last.top + last.H) / 2;
	if (!LIM) rc = Math.min(rc, Math.max(G.flow.top + Hr / 2 + FSGAP, G.SH / 2));   /* scrolling: the router stays on the first screen */
	var wv = Math.max(net.wan[f], 0), lv = Math.max(net.local[f], 0);
	var hi = wv + lv > 0 ? Hr * Math.min(wv / (wv + lv), 1) : Hr;
	var stop = rc - (Hr + FSGAP) / 2;
	return { k: k, slot: Lf.slot, grp: grp, bottom: Lf.bottom, Hr: Hr, rtop: rc - Hr / 2,
		src: { wan: { top: stop, h: hi }, loc: { top: stop + hi + FSGAP, h: Hr - hi } },
		height: LIM ? G.SH : Math.max(G.SH - 2, Math.ceil(Lf.bottom + 12)) };   /* the big view: inside its border; it grows and scrolls only for rows that don't fit */
}
/* What a Flow row says: name, second line, icon, state, the big view's two columns. */
function flowRowInfo(g, r) {
	var x = { name: '', sub: '', icon: 'generic', st: 'ok', c1: '', c2: '' };
	if (r.dev) {
		var dv = r.dev; x.name = dv.name; x.icon = dv.kind; x.st = dv.st;
		x.sub = dv.st === 'off' ? 'Offline' : (dv.st === 'nodata' ? 'Not reported' : linkShort(dv));
		if (G.big) {   /* wider rows: where it's connected and its address, then signal and link rate in columns */
			var ip = ipOf(dv), wired = dv.link === 'wired';
			x.sub = (wired ? dv.portLabel : (dv.node ? dv.node.name : bandsOf(dv))) + (ip ? ' · ' + ip : '') + (dv.net ? ' · ' + dv.net : '') + (dv.st === 'off' ? ' · offline' : '');
			x.c1 = wired ? (dv.speed ? speedTxt(dv.speed) : '') : dbm(dv.rssi, '');
			x.c2 = wired ? (dv.behind ? devsTxt(dv.count) : '') : (dv.phy ? dv.phy + ' Mb/s' : '');
		}
	} else if (r.more) { x.name = '+' + r.more.length + ' more'; x.icon = 'more'; x.sub = r.more.slice(0, 3).map(function (dv) { return dv.name; }).join(', '); }
	else { x.name = r.nodeOnly.name; x.icon = FORM_ICON[formOf(r.nodeOnly.model, 'tower').form] || 'mesh'; x.sub = 'No clients right now'; }
	if (g.node && flowAgg(g)) { x.st = g.node.online ? 'nodata' : 'off'; if (r.dev) x.sub = g.node.online ? 'Not reported' : 'Offline'; }
	return x;
}
/* The Flow view, every poll: the layout above, painted onto the scene (rebuilt only when the rows change). */
function renderFlow(net) {
	var gs = flowGroups(net), sig = flowSignature(gs);
	A.flowGs = gs;
	if (sig !== A.flowSig) {
		var b = buildFlow(gs);
		$('arFlowScene').innerHTML = b.svg;
		$('arFlowRows').innerHTML = b.rows;
		A.flowSig = sig;
		var root = $('arFlow'), refs = { f: {}, s: {}, br: {}, tx: {}, t: {}, hl: {}, rb: {}, rows: {} };
		[['data-f', 'f'], ['data-s', 's'], ['data-br', 'br'], ['data-tx', 'tx'], ['data-t', 't'], ['data-hl', 'hl'], ['data-rb', 'rb'], ['data-row', 'rows']].forEach(function (p) {
			Array.prototype.forEach.call(root.querySelectorAll('[' + p[0] + ']'), function (el) { refs[p[1]][el.getAttribute(p[0])] = el; });
		});
		Object.keys(refs.rows).forEach(function (id) { refs.rows[id].addEventListener('click', function () { pick(id); focusMore(); });
			if (id.indexOf('more:') === 0) refs.rows[id].setAttribute('aria-controls', 'arMore'); });
		refs.mode = root.querySelector('[data-mode]');
		refs.svg = $('arFlowScene').firstChild;
		A.flowRefs = refs;
	}
	var R = A.flowRefs, upm = A.mode === 'up', f = upm ? 'up' : 'dn', bf = upm ? 'sup' : 'sdn';
	R.mode.setAttribute('class', upm ? 'm-up' : 'm-dn');
	R.t.srchead.textContent = upm ? 'DESTINATION' : 'SOURCE';
	var sel = selValid(net), rowVal = flowRowVal, gVal = flowGroupVal, agg = flowAgg;
	if (sel && net.byId[sel]) sel = (net.byId[sel].sw || net.byId[sel]).id;   /* a device behind a switch, or a managed switch's own address: its ribbon is the switch's */
	var Lay = flowLayout(gs, net, A.mode), k = Lay.k, slot = Lay.slot, grp = Lay.grp, Hr = Lay.Hr, rtop = Lay.rtop, src = Lay.src;
	var Hs = String(Lay.height);
	if (R.svg.getAttribute('height') !== Hs) { R.svg.setAttribute('height', Hs); R.svg.setAttribute('viewBox', '0 0 ' + G.SW + ' ' + Hs); }
	var rib = function (x0, a0, b0, x1, a1, b1) {
		var xm = n1((x0 + x1) / 2);
		return 'M' + n1(x0) + ' ' + n1(a0) + ' C' + xm + ' ' + n1(a0) + ' ' + xm + ' ' + n1(a1) + ' ' + n1(x1) + ' ' + n1(a1) + ' L' + n1(x1) + ' ' + n1(b1) +
			' C' + xm + ' ' + n1(b1) + ' ' + xm + ' ' + n1(b0) + ' ' + n1(x0) + ' ' + n1(b0) + ' Z';
	};
	var mid = function (x0, y0, x1, y1) {
		var xm = n1((x0 + x1) / 2);
		return upm ? 'M' + n1(x1) + ' ' + n1(y1) + ' C' + xm + ' ' + n1(y1) + ' ' + xm + ' ' + n1(y0) + ' ' + n1(x0) + ' ' + n1(y0)
			: 'M' + n1(x0) + ' ' + n1(y0) + ' C' + xm + ' ' + n1(y0) + ' ' + xm + ' ' + n1(y1) + ' ' + n1(x1) + ' ' + n1(y1);
	};
	var setD = function (el, d) { if (el && el.getAttribute('d') !== d) el.setAttribute('d', d); };
	var setC = function (el, c) { if (el && el.getAttribute('class') !== c) el.setAttribute('class', c); };
	var mk = function (key, x0, a0, x1, a1, w, base, cls) {
		var n = w <= 0 ? 0 : (w < 10 ? 1 : (w < 36 ? 2 : 3));
		setD(R.f[key], w > 0 ? rib(x0, a0, a0 + w, x1, a1, a1 + w) : 'M0 0');
		setC(R.rb[key], w > 0 ? cls : 'rb hide');
		var bk = bucketOf('f|' + key + '|' + f, base);
		for (var i = 0; i < 3; i++) {
			var fr = (i + 0.5) / Math.max(n, 1);
			setD(R.s[key + '|' + i], i < n ? mid(x0, a0 + fr * w, x1, a1 + fr * w) : 'M0 0');
			setC(R.s[key + '|' + i], 'df-a sk ' + (i < n ? bk : 'bx'));
		}
	};
	var B = function (key, y, h) { var el = R.br[key]; if (!el) return; el.setAttribute('y', n1(y)); el.setAttribute('height', n1(Math.max(h, 0.01))); if (h <= 0) setC(el, (el.getAttribute('class') || '').replace(/ ?hide/, '') + ' hide'); else setC(el, (el.getAttribute('class') || '').replace(/ ?hide/, '')); };
	var T = function (key, y) { if (R.tx[key]) R.tx[key].setAttribute('transform', 'translate(0 ' + n1(y) + ')'); };
	/* which ribbons stay bright */
	var gOf = {};
	gs.forEach(function (g) { g.rows.forEach(function (r) { gOf[r.id] = g; if (r.dev) gOf[r.dev.id] = g; if (r.more) r.more.forEach(function (dv) { gOf[dv.id] = g; }); }); });
	var selNode = sel && sel.indexOf('node:') === 0 ? sel : null;
	var selG = selNode ? gs.filter(function (g) { return g.id === selNode; })[0] : (sel && sel !== 'wan' && sel !== 'more' ? gOf[sel] : null);
	var hs = hiddenSet(net), hdev = hs && hs.dev;
	var focus = !!selG, whole = focus && (selNode || agg(selG));
	var rowSel = function (r) { return sel && (r.id === sel || (r.more && r.more.some(function (dv) { return dv.id === sel; })) || (sel === 'more' && r.more)); };
	var X = G.flow.x, BW = FBW, ry = rtop;
	mk('src:wan', X.src + BW.src, src.wan.top, X.rt, ry, src.wan.h, net.wan[bf], focus ? 'rb mid' : 'rb');
	mk('src:loc', X.src + BW.src, src.loc.top, X.rt, ry + src.wan.h, src.loc.h, net.local[bf], focus ? 'rb mid' : 'rb');
	var hl = { a: 'M0 0', b: 'M0 0', on: false };
	gs.forEach(function (g) {
		var Gr = grp[g.id], litG = !focus || (whole && g === selG);
		mk('g:' + g.id, X.rt + BW.rt, ry, X.link, Gr.top, Gr.H, gVal(g, bf), litG ? 'rb' : 'rb dim');
		B('g:' + g.id, Gr.top, Gr.H);
		var x0 = X.link + BW.link;
		if (g.node) {
			mk('m:' + g.id, x0, Gr.top, X.mesh, Gr.top, Gr.H, gVal(g, bf), litG ? 'rb' : 'rb dim');
			B('n:' + g.id, Gr.top, Gr.H);
			x0 = X.mesh + BW.mesh;
			var brk = R.br['brk:' + g.id];
			if (brk) { if (agg(g)) { brk.setAttribute('y', n1(Gr.y0 + 5)); brk.setAttribute('height', n1(Math.max(Gr.y1 - Gr.y0 - 10, 1))); setC(brk, ''); } else setC(brk, 'hide'); }
		}
		var cy = Gr.top, off = 0;
		g.rows.forEach(function (r, ri) {
			var sl = slot[r.id], onR = !focus || rowSel(r) || (whole && g === selG);
			if (agg(g)) {
				if (ri === 0) { mk('d:' + r.id, x0, Gr.top, X.dev, Gr.top, Gr.H, gVal(g, bf), onR ? 'rb' : 'rb dim'); B('d:' + r.id, Gr.top, Gr.H); }
				else { mk('d:' + r.id, 0, 0, 0, 0, 0, 0, 'rb hide'); B('d:' + r.id, 0, 0); }
			} else {
				mk('d:' + r.id, x0, cy, X.dev, sl.bar, sl.h, rowVal(r, bf), onR ? 'rb' : 'rb dim');
				B('d:' + r.id, sl.bar, sl.h);
				if (focus && !whole && rowSel(r) && sl.h > 0) {
					/* one hidden device: highlight its share of the "+N more" ribbon, at the top of it */
					var hh = r.more && hdev ? Math.max(sl.h * Math.max(hdev[f], 0) / Math.max(rowVal(r, f), 1e-9), 1) : sl.h;
					hl.a = rib(X.rt + BW.rt, ry + off, ry + off + hh, X.link, cy, cy + hh);
					if (g.node) hl.b = rib(X.link + BW.link, cy, cy + hh, X.mesh, cy, cy + hh);
					hl.on = true;
				}
			}
			cy += sl.h; off += sl.h;
		});
		ry += Gr.H;
	});
	setD(R.hl.a, hl.a); setD(R.hl.b, hl.b);
	setC(R.hl.a, 'rf hl' + (hl.on ? '' : ' hide')); setC(R.hl.b, 'rf hl' + (hl.on && hl.b !== 'M0 0' ? '' : ' hide'));
	B('src:wan', src.wan.top, src.wan.h); B('src:loc', src.loc.top, src.loc.h);
	R.br.rt.setAttribute('y', n1(rtop)); R.br.rt.setAttribute('height', n1(Math.max(Hr, 0.01)));
	T('src:wan', src.wan.top + src.wan.h / 2); T('src:loc', src.loc.top + src.loc.h / 2); T('rt', rtop - 10); T('rtb', rtop + Hr + 17);
	R.t['agg:wan'].textContent = full(net.wan[f]); R.t['agg:loc'].textContent = full(net.local[f]);
	R.t.rtname.textContent = rtName(net);
	R.t['agg:rt'].textContent = full(gs.reduce(function (a, g) { return a + gVal(g, f); }, 0));
	gs.forEach(function (g) {
		var Gr = grp[g.id];
		T('g:' + g.id, Gr.H > 0 ? Gr.top - 7 : (Gr.y0 + Gr.y1) / 2 + 4);
		if (g.node) T('n:' + g.id, Gr.H > 0 ? Gr.top - 7 : (Gr.y0 + Gr.y1) / 2 + 4);
		if (R.t['gv:' + g.id]) R.t['gv:' + g.id].textContent = g.node && !g.node.online ? 'offline' : full(gVal(g, f));
	});
	/* the device rows */
	gs.forEach(function (g) { g.rows.forEach(function (r) {
		var el = R.rows[r.id], sl = slot[r.id];
		if (!el) return;
		el.style.top = n1(sl.top) + 'px'; el.style.height = n1(sl.s) + 'px';
		var x = flowRowInfo(g, r), name = x.name, sub = x.sub, icon = x.icon, st = x.st, c1 = x.c1, c2 = x.c2;
		var v = st === 'ok' ? rowVal(r, f) : null, fm = fmt(v);
		var isOn = rowSel(r);
		var key = [name, sub, icon, fm.n, fm.u, st, upm, c1, c2].join('|');
		if (r.more) el.setAttribute('aria-expanded', isOn ? 'true' : 'false');
		if (el._k !== key) {
			el._k = key;
			el.querySelector('.ic').innerHTML = iconSvg(icon, 16, INK2);
			el.querySelector('.nm').textContent = name;
			el.querySelector('.sb').textContent = sub;
			var nEl = el.querySelector('.vl .n');
			nEl.textContent = st === 'off' ? '—' : fm.n; nEl.style.color = st !== 'ok' ? INK2 : (upm ? UPT : DNT);
			el.querySelector('.vl .u').textContent = st === 'off' ? '' : fm.u;
			if (G.big) { el.querySelector('.c1').textContent = c1; el.querySelector('.c2').textContent = c2; }
		}
		el.className = 'ar-row' + (isOn ? ' on' : '') + (st === 'off' ? ' off' : '');
		el.setAttribute('aria-pressed', isOn ? 'true' : 'false');
	}); });
	$('arScaleTx').textContent = '= ' + full(24 / k);
	$('arScaleSw').style.background = upm ? UP : DN;
	$('arDn').className = upm ? '' : 'on-dn'; $('arUp').className = upm ? 'on-up' : '';
	$('arDn').setAttribute('aria-pressed', upm ? 'false' : 'true'); $('arUp').setAttribute('aria-pressed', upm ? 'true' : 'false');
	var nt = noticeFor(net) || ['Ribbon width follows throughput. Tap a device to trace it.', MUTED];
	setNotice(nt[0], nt[1]);
}
/* The big view's third label line: how it's connected (band and signal, or port and speed). Link rates
   and addresses are in the readout and on Flow's rows; on the map they would make the labels too wide. */
function thirdLine(x) {
	if (!x.link) return !x.online ? 'Offline' : (x.wiredPort || x.viaWired ? 'Wired backhaul' : bandName(x.bhBand) + ' backhaul') + (dbm(x.bhRssi, '') ? ' · ' + dbm(x.bhRssi) : '');
	if (x.hubOnly) {   /* a switch of its own that nodes are on: what is on it */
		var nn = x.hub.nodes.length;
		return x.portLabel + ' · ' + nn + (nn === 1 ? ' node' : ' nodes') + (x.with ? ', ' + devsTxt(1) : '');
	}
	return x.st === 'off' ? 'Offline' : linkShort(x);
}
function andList(names) { return names.length > 1 ? names.slice(0, -1).join(', ') + ' and ' + names[names.length - 1] : names[0] || ''; }
function hubDrawn(id) { return !!(A.layout && A.layout.wired.some(function (x) { return x.hub && x.dev.id === id; })); }
function linkShort(dv) {
	if (dv.link === 'wired') return dv.portLabel + (dv.speed ? ' · ' + speedTxt(dv.speed) : '') + (dv.behind ? ' · ' + devsTxt(dv.count) : '');
	return (dv.node ? dv.node.name : bandsOf(dv)) + (dbm(dv.rssi, '') ? ' · ' + dbm(dv.rssi) : '') + (dv.net ? ' · ' + dv.net : '');
}

/* ---------------------------------------------------------------- the readout card (both views) */
function hubOfNode(net, n) { return (net.hubs || []).filter(function (h) { return h.hub && h.hub.nodes.indexOf(n) >= 0; })[0] || null; }
function readoutFor(net) {
	/* Whole network: everything your devices received and sent. That's the internet plus local traffic:
	   between your own devices, and to or from the router itself (its pages, DNS, a USB share). The bar
	   shows the internet part solid and the local part lighter. */
	var id = A.sel, d = { icon: FORM_ICON[formOf(net.router.model, 'router').form] || 'router', badge: 'Router', name: 'Whole network', link: (net.router.model || 'Router') + ' · all your devices, internet and local' };
	var dn = net.total.dn, up = net.total.up;
	var sdn = full(net.wan.dn) + ' internet + ' + full(net.local.dn) + ' local', sup = full(net.wan.up) + ' internet + ' + full(net.local.up) + ' local';
	var k1 = 'Clients', v1 = net.clients + ' online', k2 = 'Local traffic', v2 = full(net.local.dn), path = 'Through the router';
	var note = A.tab === 'map' ? 'Tap a device or its label on the map to trace its path.' : 'Tap a device row to trace it through the ribbons.', tone = INK2;
	var pct = function (a, b) { return a === null || !(b > 0) ? 0 : Math.max(0, Math.min(100, Math.round(100 * a / b))); };
	var rname = rtName(net);
	if (id === 'wan') {
		d = { icon: 'globe', badge: 'WAN', name: 'Internet', link: 'WAN port · ' + (net.wanIf || '?') };
		dn = net.wan.dn; up = net.wan.up;
		sdn = pct(dn, net.total.dn) + '% of all download comes from the internet'; sup = pct(up, net.total.up) + '% of all upload goes to the internet';
		k1 = 'Interface'; v1 = net.wanIf || '—'; k2 = 'Link rate'; v2 = net.wanSpeed ? net.wanSpeed + ' Mb/s' : '—';
		path = 'Internet → ' + rname; note = 'Measured on the WAN interface counters.';
		if (net.wans) {   /* dual WAN: both, and what each carries */
			d.link = 'Two WANs · ' + net.wans.map(function (x) { return x.ifn; }).join(' + ');
			k1 = net.wans[0].ifn; v1 = '↓ ' + short(net.wans[0].r.dn) + ' ↑ ' + short(net.wans[0].r.up);
			k2 = net.wans[1].ifn; v2 = '↓ ' + short(net.wans[1].r.dn) + ' ↑ ' + short(net.wans[1].r.up);
			note = 'Both WANs together, measured on their interface counters.';
		}
	} else if (isMore(id) && hiddenSet(net)) {
		var hz = hiddenSet(net), t = hz.devs, sd = 0, su = 0;
		t.forEach(function (dv) { sd += dv.dn; su += dv.up; });
		d = { icon: 'more', badge: 'Grouped', name: trayName(t, hz.nodes), link: t.length ? t.length + ' quieter devices, grouped' : 'Nodes with no room on the map' };
		dn = sd; up = su; sdn = pct(dn, net.total.dn) + '% of all download'; sup = pct(up, net.total.up) + '% of all upload';
		k1 = 'Busiest'; v1 = t.length ? t.slice().sort(function (a, b) { return busy(b) - busy(a); })[0].name : '—';
		k2 = t.length || !hz.nodes.length ? 'Devices' : 'Nodes'; v2 = String(t.length || !hz.nodes.length ? t.length : hz.nodes.length);
		path = t.length || !hz.nodes.length ? rname + ' → ' + t.length + ' devices' : rname + ' → ' + hz.nodes.map(function (n) { return n.name; }).join(', '); note = (t.length ? 'Listed on the right, busiest first. Pick one to trace it.' + (hz.nodes.length ? ' ' : '') : '') + (hz.nodes.length ? noZoneText(hz) : '');
	} else if (id && id.indexOf('node:') === 0 && net.byId[id]) {
		var n = net.byId[id];
		d = { icon: FORM_ICON[formOf(n.model, 'tower').form] || 'mesh', badge: 'AiMesh node', name: n.name,
			link: n.online ? (n.wiredPort || n.viaWired ? 'Wired backhaul' : bandName(n.bhBand) + ' wireless backhaul') + (n.via ? ' · through ' + n.via.name : '') : 'Offline' };
		dn = n.online ? n.bh.dn : null; up = n.online ? n.bh.up : null;
		sdn = pct(dn, net.total.dn) + '% goes through the node'; sup = pct(up, net.total.up) + '% comes through the node';
		k1 = 'Backhaul signal'; v1 = dbm(n.bhRssi); k2 = 'Link rate'; v2 = n.bhPhy ? n.bhPhy + ' Mb/s' : '—';
		var hb = hubOfNode(net, n);   /* on a switch in front of it: drawn or not (a crowded map, the Flow view), it's there */
		path = rname + (hb ? ' → ' + hb.name : '') + (n.via ? ' → ' + n.via.name : '') + ' → ' + n.name;
		note = { ok: 'Its devices are counted on the node and read over SSH.', nokey: 'Per-device data needs node access: run arteria.sh nodekey.', hostkey: 'Its SSH identity changed: run arteria.sh nodekey.',
			down: 'Not answering over SSH: showing its backhaul total.', busy: 'Not read while the router is busy: showing its backhaul total.', crash: 'Something on the node crashed reading it: run arteria.sh nodes test.', wait: 'Connecting to the node…', off: 'Node access is off: backhaul total only.' }[n.state] || '';
		if (n.weak) { note = 'A weak backhaul caps everything behind the node.'; tone = WARN; }
		if (!n.online) { note = 'The node isn\'t connected to the router.'; tone = BAD; sdn = sup = 'offline'; }
	} else if (id && net.byId[id] && net.byId[id].link) {
		var dv = net.byId[id];
		d = { icon: dv.kind, badge: dv.link === 'wired' ? 'Wired' : 'Wi-Fi', name: dv.name,
			link: dv.link === 'wired' ? 'Wired · ' + dv.portLabel : bandsOf(dv) + ' · on ' + (dv.node ? dv.node.name : rname) + (dv.net ? ' · ' + dv.net : '') + (dv.alias ? ' · matched by host name' : '') };
		dn = dv.st === 'ok' ? dv.dn : null; up = dv.st === 'ok' ? dv.up : null;
		sdn = pct(dn, net.total.dn) + '% of all download'; sup = pct(up, net.total.up) + '% of all upload';
		if (dv.link === 'wired') { k1 = 'Port'; v1 = dv.portLabel; k2 = 'Link rate'; v2 = dv.speed ? dv.speed + ' Mb/s' : '—'; }
		else { k1 = 'Signal'; v1 = dbm(dv.rssi); k2 = 'Link rate'; v2 = dv.phy ? dv.phy + ' Mb/s' : '—'; }
		var hd = dv.node && hubOfNode(net, dv.node);   /* its node on a switch in front of it */
		path = rname + (hd ? ' → ' + hd.name : '') + (dv.node ? ' → ' + dv.node.name : '') + (dv.sw ? ' → switch' : '') + ' → ' + dv.name;
		note = dv.link === 'wired' ? (dv.behind ? (dv.self ? 'The port counts the switch and its ' + devsTxt(dv.count) + ' together.' : dv.count + ' devices share this port: their traffic is added up.')
				: (dv.node ? 'Measured on ' + dv.node.name + '\'s port counters, read over SSH.' : 'Measured on the port counters.'))
			: (dv.node ? 'Counted on ' + dv.node.name + ' and read over SSH.' : 'Measured from Wi-Fi client counters on the router.');
		/* on a router port a node is behind (a switch with it): what the port carries beyond the node, or, when the node isn't
		   read, nothing known apart from the node's figure */
		var bn = dv.beside && dv.beside.map(function (n) { return n.name; }).join(', ');
		if (bn && dv.st === 'ok') note = 'On a switch with ' + bn + ': the port\'s traffic beyond ' + (dv.beside.length > 1 ? 'theirs' : 'its') + '.';
		if (dv.st === 'nodata') { sdn = sup = bn ? 'counted with ' + bn : 'not reported by the node'; note = bn ? 'On a switch with ' + bn + ': its traffic is in ' + (dv.beside.length > 1 ? 'theirs' : 'its figure') + '.' : (dv.node ? dv.node.name + ' isn\'t reporting per-device traffic: see its backhaul total.' : ''); }
		/* behind a switch: the port counts all its devices together, so this one's own traffic isn't known */
		if (dv.st === 'shared') { d.link = 'Wired · ' + dv.portLabel + ' · through a switch'; sdn = sup = 'counted with ' + dv.sw.name; note = 'Behind a switch: its port counts ' + (dv.sw.count > 1 ? 'all ' + dv.sw.count + ' of its devices' : 'this one') + (dv.sw.self ? ' and the switch' : '') + ' together.'; }
		/* a switch nodes are on, drawn between the router and them: what is on it. One of its own has the port's figure, all
		   of it; one that lists devices keeps theirs, as everywhere else (its cable on the map carries the whole port) */
		if (dv.hub && hubDrawn(dv.id)) {
			var hn = dv.hub.nodes.map(function (n) { return n.name; });
			path = rname + ' → ' + dv.name + ' → ' + andList(hn);
			note = 'On it: ' + andList(hn.concat(dv.count ? [devsTxt(dv.count)] : dv.with ? [dv.with.name] : [])) +
				(dv.hubOnly ? ', all counted on the port.' : '. These are its devices\' figures; its cable carries the whole port.');
		}
		if (dv.st === 'off') { sdn = sup = 'offline'; note = 'Offline.'; tone = BAD; }
	}
	var a = fmt(dn), b = fmt(up);
	return { d: d, dnN: a.n, dnU: a.u, upN: b.n, upU: b.u, dnW: pct(dn, net.total.dn) + '%', upW: pct(up, net.total.up) + '%', dnS: sdn, upS: sup, k1: k1, v1: v1, k2: k2, v2: v2, path: path, note: note, tone: tone, all: !id,
		dnNet: pct(net.wan.dn, net.total.dn), upNet: pct(net.wan.up, net.total.up) };
}
function renderReadout(net) {
	var r = readoutFor(net), el = $('arReadout'), tgt = renameTarget(net), nm = $('arRoName');
	if (A.ren && (!tgt || tgt.id !== A.ren.id)) renameClose();   /* another device (or none) was picked: the edit is dropped */
	var key = r.d.icon + r.d.name;
	if (!A.ren && el._icon !== key) { $('arRoIcon').innerHTML = iconSvg(r.d.icon, 20, '#f0efec'); el._icon = key; }
	$('arRoBadge').textContent = r.d.badge; nm.textContent = r.d.name;
	/* a client's name gets a pencil after it, and the two are one button (a node's or the whole network's aren't) */
	if (!A.ren) {
		$('arRoNrow').className = tgt ? 'ar-ro-nrow ed' : 'ar-ro-nrow';
		$('arRoEdit').className = tgt ? 'ar-ro-edit' : 'ar-ro-edit hide'; $('arRoEdit').setAttribute('aria-label', 'Rename ' + r.d.name);
		var msg = A.renMsg && A.renMsg.id === (tgt && tgt.id) && Date.now() < A.renMsg.until ? A.renMsg : null;
		$('arRoLink').textContent = msg ? msg.text : r.d.link; $('arRoLink').style.color = msg ? msg.tone : '';
	}
	$('arRoDnN').textContent = r.dnN; $('arRoDnU').textContent = r.dnU; $('arRoUpN').textContent = r.upN; $('arRoUpU').textContent = r.upU;
	$('arRoDnW').style.width = r.all ? '100%' : r.dnW; $('arRoUpW').style.width = r.all ? '100%' : r.upW;
	var split = function (c, p) { return r.all ? 'linear-gradient(90deg,' + c + ' ' + p + '%,' + c + '59 ' + p + '%)' : c; };
	$('arRoDnW').style.background = split('#59c3ff', r.dnNet); $('arRoUpW').style.background = split('#ff8a3d', r.upNet);
	$('arRoDnS').textContent = r.dnS; $('arRoUpS').textContent = r.upS;
	$('arRoK1').textContent = r.k1; $('arRoV1').textContent = r.v1; $('arRoK2').textContent = r.k2; $('arRoV2').textContent = r.v2; $('arRoPath').textContent = r.path;
	var nt = $('arRoNote'); nt.textContent = r.note; nt.title = r.note; nt.style.color = r.tone;
	renderDetails(net, r);
}
/* ---- Renaming a device from the readout: its name turns into a text field with a check and a cross. Saving writes the
   router's own client list, as its client editor does, so the router shows the new name too; then the page checks the
   router took it. The icon beside the name and the line under it say what the typed name will show as. */
function renameTarget(net) { var dv = A.sel && net && net.byId[A.sel]; return dv && dv.link && dv.mac ? dv : null; }   /* a client with its own MAC */
function nameProblem(v, mac) {
	if (v.length > 32) return 'At most 32 characters';
	if (/[<>\x00-\x1f\x7f]/.test(v)) return 'A name can\u2019t have < or > in it';
	/* names Arteria takes for ones the router filled in by itself (see nickOf): saved, they'd change nothing here */
	if (v && !nickOf({ name: v }, A.names && mac && A.names.nmp[mac])) return 'Arteria ignores names like this (routers fill them in themselves): try another';
	return '';
}
/* The router's client list as it is right now. Renaming rewrites one entry of it and posts the whole list back, so it must
   start from the router's current list, not names.htm's copy (up to a minute old, or missing): another tab, the router's own
   client editor or the previous rename may have changed it since. The router writes the list with the token this asks with
   (service event arteriacl…, arteria.sh), so an older copy is never taken for it. */
function liveClientList() {
	var tok = String(1 + Math.floor(Math.random() * 999999999)), tries = 0;
	return new Promise(function (ok, no) {
		var look = function () {
			getJSON('clist.htm').then(function (c) { if (c && c.tok === tok && typeof c.custom === 'string') ok({ tok: tok, custom: c.custom }); else throw new Error('not yet'); })
				.then(null, function () { if (++tries >= 20) no(new Error('no list')); else setTimeout(look, 300); });
		};
		fetch('/start_apply.htm', { method: 'POST', credentials: 'same-origin', headers: { 'Content-Type': 'application/x-www-form-urlencoded' }, body: pokeBody('start_arteriacl' + tok) })
			.then(function () { setTimeout(look, 200); }, no);
	});
}
function renameStart() {
	var dv = renameTarget(A.net), c, inp = $('arRoIn');
	if (!dv || A.ren) return;
	c = A.names && A.names.custom && A.names.custom[dv.mac];
	A.ren = { id: dv.id, mac: dv.mac, kind: dv.kind, wifi: dv.link === 'wifi', saving: false }; A.renMsg = null;
	/* your nickname, or the name shown (a device's own, or "Device …53:A1"): left as it is, that saves nothing */
	inp.value = A.ren.pre = nickOf(c, A.names && A.names.nmp[dv.mac]) || dv.name; renameLock(false);
	$('arRoNrow').className = 'ar-ro-nrow hide'; $('arRoEd').className = 'ar-ro-ed';
	renameHint(); inp.focus(); inp.select();
}
function renameHint(text, tone) {
	var v = $('arRoIn').value.trim(), bad = nameProblem(v, A.ren.mac), k = v && !bad ? nameKind(v, A.ren.wifi) : null, ln = $('arRoLink');
	$('arRoIcon').innerHTML = iconSvg(k ? k.kind : A.ren.kind, 20, '#f0efec'); $('arReadout')._icon = '';
	ln.style.color = tone || (bad ? BAD : '');
	ln.textContent = text || bad || (!v ? 'Empty: the router\u2019s own name comes back' : k ? 'Shows as ' + (KIND_LABEL[k.kind] || k.kind)
		: 'Stays ' + (KIND_LABEL[A.ren.kind] || A.ren.kind) + ' \u00b7 no kind word in it');
}
function renameLock(on) { ['arRoIn', 'arRoOk', 'arRoNo'].forEach(function (i) { $(i).disabled = on; }); }   /* while saving */
function renameClose(msg, tone) {   /* back to the name; a message, if any, shows under it for a few seconds */
	var id = A.ren && A.ren.id;
	A.ren = null; renameLock(false);
	$('arRoEd').className = 'ar-ro-ed hide'; $('arRoNrow').className = 'ar-ro-nrow';
	$('arReadout')._icon = '';
	A.renMsg = msg ? { id: id, text: msg, tone: tone || '', until: Date.now() + 5000 } : null;
}
function renameSave() {
	var r = A.ren, v = $('arRoIn').value.trim(), N = A.names || {}, cur, k;
	if (!r || r.saving) return;
	if (nameProblem(v, r.mac)) { renameHint(); $('arRoIn').focus(); return; }
	cur = N.custom && N.custom[r.mac];
	if (v === r.pre || (v === (cur && cur.name || '') && (v || !cur))) { renameClose(); render(); $('arRoEdit').focus(); return; }   /* nothing changed */
	k = v ? nameKind(v, r.wifi) : null;
	r.saving = true; r.name = v; renameLock(true);
	renameHint('Saving\u2026');
	var took = function () { var c = A.names && A.names.custom && A.names.custom[r.mac]; return v ? !!(c && c.name === v) : !(c && c.name); };
	var tries = [1200, 2500, 5000, 9000], check = function () {
		if (A.ren !== r) return;
		getJSON('names.htm').then(function (n) { A.names = parseNames(n); A.namesAt = Date.now(); }, function () {}).then(function () {
			if (A.ren !== r) return;
			if (took()) { renameClose(v ? 'Saved \u00b7 in the router\u2019s client list too' : 'Name removed \u00b7 the router\u2019s own is back', '#3ddc97'); render(); $('arRoEdit').focus(); return; }
			if (tries.length) { setTimeout(check, tries.shift()); return; }
			r.saving = false; renameLock(false); $('arRoIn').focus();
			renameHint('The router didn\u2019t save it \u00b7 try again', BAD);
		});
	};
	/* One save at a time, each from the router's list as it is once the one before has reached the router: two renames in
	   a row never undo each other, and nothing is posted without that list. */
	var job = (A.renQ || Promise.resolve()).then(liveClientList).then(function (live) {
		var lc = parseNames({ custom: live.custom }).custom[r.mac];
		/* the router's icon for what the name says (none when it has no icon for it); a name without a kind keeps the icon,
		   but not one that gave way to what the old name said (the Google Home icon on a Sonos): kept, it would make a
		   "Stays Speaker" a smart speaker */
		var m0 = A.names && A.names.nmp && A.names.nmp[r.mac], keep = lc ? lc.type : 0;
		if (ICON_GIVES[keep] === r.kind) keep = 0;
		var raw = renameList(live.custom, r.mac, v, k ? asusType(k.kind, v, String(m0 && m0.vendor || '')) : keep);
		/* the same token again: once saved, the router deletes the copy of its list it wrote for this rename */
		return fetch('/start_apply.htm', { method: 'POST', credentials: 'same-origin', headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
			body: pokeBody('saveNvram;start_arterianames' + live.tok) + '&custom_clientlist=' + encodeURIComponent(raw) }).then(null, function () {});   /* sent: the check says whether it took */
	});
	A.renQ = job.then(null, function () {});
	job.then(function () { setTimeout(check, tries.shift()); }, function () {
		if (A.ren !== r) return;
		r.saving = false; renameLock(false); $('arRoIn').focus();
		renameHint('Couldn\u2019t read the router\u2019s client list, so nothing was saved \u00b7 try again', BAD);
	});
}
function renameWire() {
	var inp = $('arRoIn'), eb = $('arRoEdit');
	$('arRoOk').innerHTML = iconSvg('tick', 15, '#3ddc97'); $('arRoNo').innerHTML = iconSvg('cross', 15, '#e3eaec'); eb.innerHTML = iconSvg('pencil', 15, '#e3eaec');
	/* the name or the pencil: a click on either (or Enter/Space on the pencil) reaches the row */
	$('arRoNrow').addEventListener('click', function () { if (this.classList.contains('ed')) renameStart(); });
	inp.addEventListener('input', function () { if (A.ren && !A.ren.saving) renameHint(); });
	inp.addEventListener('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); renameSave(); } });
	/* Escape in the field or on the check or the cross: leaves the name as it was (not the expanded view's Escape) */
	$('arRoEd').addEventListener('keydown', function (e) {
		if (e.key !== 'Escape' && e.key !== 'Esc') return;
		e.preventDefault(); e.stopPropagation();
		if (A.ren && !A.ren.saving) { renameClose(); render(); eb.focus(); }
	});
	$('arRoOk').addEventListener('click', renameSave);
	$('arRoNo').addEventListener('click', function () { renameClose(); render(); eb.focus(); });
}
/* The readout's Details face (section 6): who the selected device is and how it's connected. Every value is
   set as text, never parsed as HTML: names and host names come from the network. */
function renderDetails(net, r) {
	var dv = A.sel && net.byId[A.sel] && net.byId[A.sel].link && net.byId[A.sel].mac ? net.byId[A.sel] : null, box = $('arRoDetails');
	var both = G.big && !A.narrow, show = !!((A.det || both) && dv), btn = $('arRoDet');   /* the big view's tall readout shows both faces */
	$('arRoTraffic').className = show && !both ? 'hide' : ''; box.className = show ? 'ar-details' : 'ar-details hide';
	btn.className = dv && !both ? 'ar-det' + (A.det ? ' on' : '') : 'ar-det hide';
	btn.setAttribute('aria-pressed', A.det ? 'true' : 'false');
	if (!show) return;
	if (!both && !A.ren && !(A.renMsg && Date.now() < A.renMsg.until)) $('arRoLink').textContent = r.d.link + ' · ↓ ' + short(dv.st === 'ok' ? dv.dn : null) + ' ↑ ' + short(dv.st === 'ok' ? dv.up : null);
	var cells = detailsFor(net, dv);
	while (box.children.length < cells.length) { var c = document.createElement('div'); c.className = 'ar-stat'; c.innerHTML = '<span class="k"></span><span class="v"></span>'; box.appendChild(c); }
	cells.forEach(function (x, i) { var c = box.children[i]; c.firstChild.textContent = x[0]; c.lastChild.textContent = x[1]; c.title = x[2] || (x[0] + ': ' + x[1]); });
}
/* The device report: how each device was recognised, for an issue about a device drawn as the wrong thing.
   It carries numbers and rule names only, never a name, host name, MAC or IP (the rule's "tok" names the
   source and the rule's position, not the text it matched). */
function buildReport(net) {
	var pad = function (v, n) { v = String(v); return v.length >= n ? v + ' ' : v + new Array(n - v.length + 1).join(' '); };
	var N = A.names || {}, rows = [], devs = [];
	(net ? net.devs : []).forEach(function (dv) { devs = devs.concat(dv.behind ? (dv.self ? [dv.self] : []).concat(dv.behind) : [dv]); });   /* a switch: itself (one with an address), then the devices behind it */
	devs.forEach(function (dv) {
		if (!dv.mac) return;   /* a port with no address learned on it */
		var w = dv.why || {}, mac = dv.mac, c = N.custom && N.custom[mac], m = N.nmp && N.nmp[mac], l = N.lease && N.lease[mac];
		var has = [c && c.name ? 'nick' : '', dv.alias ? 'matched' : '', l && l.host ? 'host' : '', m && m.vendor ? 'maker' : '', m && m.vendorclass ? 'vc' : ''].filter(Boolean).join(',') || '-';
		rows.push(pad(dv.kind, 13) + pad((w.rule || '?') + (w.tok ? ': ' + w.tok : ''), 24) + pad((w.ct || 0) + '/' + (w.nt || 0), 8) + pad(w.os || 0, 4)
			+ pad(dv.link === 'wired' ? 'wired' : (dv.band || '?') + ' GHz', 9) + pad(isPrivate(mac) ? 'yes' : 'no', 8) + has);
	});
	rows.sort();
	return ['Arteria ' + VERSION + ' · ' + ((net && net.router.model) || 'router') + ' · ' + rows.length + ' devices',
		pad('kind', 13) + pad('rule', 24) + pad('icon', 8) + pad('os', 4) + pad('link', 9) + pad('private', 8) + 'has'].concat(rows,
		['', 'icon: the ASUS icon number saved in the client list / found by the router.', 'os: 1 Android, 2 Windows, 3 Linux, 4 ASUS, 5 Apple.',
		'has: which name sources exist (nickname, host name, maker, DHCP vendor class), never their text.']).join('\n');
}
/* Map: the busiest devices right now. Flow: the internet over the last two minutes. */
var TOP_BIG = 12;
function renderSide(net) {
	var rep = !!A.report, mapOn = A.tab === 'map', hs = hiddenSet(net), open = !rep && !!(hs && hs.open);
	$('arReport').className = rep ? 'ar-card ar-side ar-report' : 'ar-card ar-side ar-report hide';
	$('arReadout').className = rep ? 'ar-card ar-readout hide' : 'ar-card ar-readout';
	$('arTop').className = mapOn && !open && !rep ? 'ar-card ar-side' : 'ar-card ar-side hide';
	$('arHist').className = mapOn || open || rep ? 'ar-card ar-hist hide' : 'ar-card ar-hist';
	$('arMore').className = open ? 'ar-card ar-side' : 'ar-card ar-side hide';
	$('arCards').className = open && !(G.big && !A.narrow) ? 'ar-cards tall' : 'ar-cards';   /* the expanded view's column has room */
	$('arRepBtn').setAttribute('aria-expanded', rep ? 'true' : 'false');
	if (rep) { var tx = $('arRepTx'), t = buildReport(net); if (tx.value !== t && document.activeElement !== tx) { tx.value = t; tx.setSelectionRange(0, 0); tx.scrollTop = tx.scrollLeft = 0; } }
	else if (open) renderMore(hs);
	else if (mapOn) {
		var nTop = G.big ? TOP_BIG : 4;
		var top = net.devs.filter(function (dv) { return dv.st === 'ok'; }).sort(function (a, b) { return busy(b) - busy(a); }).slice(0, nTop);
		var mx = top.length ? Math.max(busy(top[0]), 1e-6) : 1;
		for (var i = 0; i < TOP_BIG; i++) {
			var btn = $('arTop' + i), dv = top[i];
			if (!dv) { btn.className = 'hide'; continue; }
			btn.className = A.sel === dv.id ? 'on' : '';
			btn.setAttribute('aria-pressed', A.sel === dv.id ? 'true' : 'false');
			btn._id = dv.id;
			if (btn._icon !== dv.kind) { btn.querySelector('.ic').innerHTML = iconSvg(dv.kind, 18, INK2); btn._icon = dv.kind; }
			btn.querySelector('.nm').textContent = dv.name;
			btn.querySelector('.bar > span').style.width = Math.max(3, Math.round(100 * busy(dv) / mx)) + '%';
			btn.querySelector('.rd').textContent = '↓ ' + short(dv.dn); btn.querySelector('.ru').textContent = '↑ ' + short(dv.up);
		}
		$('arTopEmpty').className = top.length ? 'hide' : 'ar-empty';
	} else {
		var w = net.wan, a = fmt(w.dn), b = fmt(w.up);
		$('arHDnN').textContent = a.n; $('arHDnU').textContent = a.u; $('arHUpN').textContent = b.n; $('arHUpU').textContent = b.u;
		renderSpark();
	}
}
/* The list behind a "+N more": the same rows as "Busiest right now", busiest first. The order is held
   for 10 s so rows don't move under a finger; rows are reused, so the scroll position and focus stay. */
function renderMore(hs) {
	var box = $('arMoreList'), ord = A.moreOrd;
	A.moreKey = hs.key;
	$('arMoreTitle').textContent = hs.title + ' · ' + (hs.devs.length || !(hs.nodes && hs.nodes.length) ? devsTxt(hs.devs.length) : trayName([], hs.nodes).slice(1));
	var nt = $('arMoreNote'), why = hs.note || noZoneText(hs);
	nt.className = why ? 'ar-more-note' : 'ar-more-note hide';
	if (nt.textContent !== why) nt.textContent = why;
	var byId = {};
	hs.devs.forEach(function (dv) { byId[dv.id] = dv; });
	if (!ord || ord.key !== hs.key || Date.now() - ord.at > 10000) {
		ord = A.moreOrd = { key: hs.key, at: Date.now(), ids: hs.devs.slice().sort(function (a, b) { return busy(b) - busy(a) || byName(a, b); }).map(function (dv) { return dv.id; }) };
	} else {
		ord.ids = ord.ids.filter(function (id) { return byId[id]; });
		hs.devs.forEach(function (dv) { if (ord.ids.indexOf(dv.id) < 0) ord.ids.push(dv.id); });
	}
	var have = {};
	Array.prototype.forEach.call(box.children, function (el) { have[el.getAttribute('data-id')] = el; });
	var mx = Math.max.apply(null, hs.devs.map(busy).concat([1e-6]));
	ord.ids.forEach(function (id, i) {
		var dv = byId[id], el = have[id];
		if (!el) {
			el = document.createElement('button');
			el.type = 'button'; el.setAttribute('data-id', id);
			el.innerHTML = A.rowHtml;
		}
		delete have[id];
		if (box.children[i] !== el) box.insertBefore(el, box.children[i] || null);
		if (el._icon !== dv.kind) { el.querySelector('.ic').innerHTML = iconSvg(dv.kind, 18, INK2); el._icon = dv.kind; }
		el.querySelector('.nm').textContent = dv.name;
		el.querySelector('.bar > span').style.width = dv.st === 'ok' ? Math.max(3, Math.round(100 * busy(dv) / mx)) + '%' : '0';   /* no figures: no bar */
		el.querySelector('.rd').textContent = dv.st === 'ok' ? '↓ ' + short(dv.dn) : '—';
		el.querySelector('.ru').textContent = dv.st === 'ok' ? '↑ ' + short(dv.up) : '';
		el.className = A.sel === id ? 'on' : '';
		el.setAttribute('aria-pressed', A.sel === id ? 'true' : 'false');
	});
	Object.keys(have).forEach(function (id) { box.removeChild(have[id]); });
}
/* The nodes the map has no zone for, named in the tray's list and its readout: "No room on the map for Office (3 devices).
   Its devices are in this list, and Flow shows every node." */
function noZoneText(hs) {
	if (!hs.nodes || !hs.nodes.length) return '';
	var names = hs.nodes.map(function (n) {
		var c = hs.devs.filter(function (dv) { return dv.node === n; }).length;
		return n.name + ' (' + c + (c === 1 ? ' device)' : ' devices)');
	});
	var list = names.length > 1 ? names.slice(0, -1).join(', ') + ' and ' + names[names.length - 1] : names[0];
	var any = hs.devs.some(function (dv) { return hs.nodes.indexOf(dv.node) >= 0; });
	return 'No room on the map for ' + list + '. ' + (any ? (names.length > 1 ? 'Their' : 'Its') + ' devices are in this list, and Flow shows every node.' : 'Flow shows every node.');
}
/* After opening a "+N more" or a switch from the keyboard, move to its list. */
function focusMore() {
	var b = $('arMoreList').firstChild, x = A.net && A.sel && A.net.byId[A.sel];
	if ((isMore(A.sel) || (x && x.behind)) && b && A.kbd) b.focus();
}
function renderSpark() {
	var Wd = 244, H = 116, base = H - 20, h = A.hist;
	var per = A.unit === 'MB' ? 8 : 1;   /* the axis steps are round numbers in the unit shown */
	var mxv = Math.max.apply(null, h.map(function (x) { return Math.max(x.dn, x.up); }).concat([0.001])) / per;
	var steps = [0.01, 0.02, 0.05, 0.1, 0.2, 0.5, 1, 2, 5, 10, 20, 50, 100, 200, 500, 1000, 2000, 5000, 10000], top = steps[steps.length - 1];
	for (var i = 0; i < steps.length; i++) if (steps[i] >= mxv * 1.12) { top = steps[i]; break; }
	top *= per;
	var cap = Math.round(120 / A.interval);
	var px = function (i) { return (2 + (cap - h.length + i) * (Wd - 6) / Math.max(cap - 1, 1)).toFixed(1); };
	var py = function (v) { return (14 + (1 - Math.min(v / top, 1)) * (base - 14)).toFixed(1); };
	var line = function (k) { return h.length ? 'M' + h.map(function (x, i) { return px(i) + ' ' + py(x[k]); }).join(' L') : 'M0 0'; };
	var lab = function (v) { var u = A.unit === 'MB' ? ['kB/s', 'MB/s'] : ['kb/s', 'Mb/s']; v = v / per; return v < 1 ? Math.round(v * 1000) + ' ' + u[0] : v + ' ' + u[1]; };
	$('arSpDn').setAttribute('d', line('dn')); $('arSpUp').setAttribute('d', line('up'));
	$('arSpArea').setAttribute('d', h.length ? line('dn') + ' L' + px(h.length - 1) + ' ' + base + ' L' + px(0) + ' ' + base + ' Z' : 'M0 0');
	if (h.length) { var ex = px(h.length - 1), ey = py(h[h.length - 1].dn); ['arSpDot', 'arSpRip'].forEach(function (id) { $(id).setAttribute('cx', ex); $(id).setAttribute('cy', ey); }); }
	$('arSpTop').textContent = lab(top); $('arSpMid').textContent = lab(top / 2);
}
function renderFoot(net) {
	var t = 'Arteria ' + VERSION + ' · samples every ' + A.interval + ' s only while this page is open';
	if (net.ms !== undefined && net.ms > 0) t += ' · last sample ' + net.ms + ' ms';
	if (net.router.load) t += ' · router load ' + net.router.load;
	$('arFootTx').textContent = t;
}

/* ---------------------------------------------------------------- page controls */
function setTab(t) {
	A.tab = t; store('tab', t);
	if (isMore(A.sel)) A.sel = null;   /* the two views group differently */
	$('arTabMap').className = t === 'map' ? 'on' : ''; $('arTabFlow').className = t === 'flow' ? 'on' : '';
	$('arTabMap').setAttribute('aria-selected', t === 'map' ? 'true' : 'false'); $('arTabFlow').setAttribute('aria-selected', t === 'flow' ? 'true' : 'false');
	$('arMap').className = 'ar-view' + (t === 'map' ? ' on' : ''); $('arFlow').className = 'ar-view' + (t === 'flow' ? ' on' : '');
	render();
}
function setMode(m) { A.mode = m; store('mode', m); render(); }
function setUnit(u) {
	A.unit = u === 'MB' ? 'MB' : 'Mb'; store('unit', A.unit);
	$('arUnitMb').className = A.unit === 'Mb' ? 'on' : ''; $('arUnitMB').className = A.unit === 'MB' ? 'on' : '';
	$('arUnitMb').setAttribute('aria-pressed', A.unit === 'Mb' ? 'true' : 'false'); $('arUnitMB').setAttribute('aria-pressed', A.unit === 'MB' ? 'true' : 'false');
	render();
}
/* ---------------------------------------------------------------- the expanded view
   Same DOM, same state, same render(): only the geometry changes. #ar moves to <body> while expanded so
   no ancestor of the router's page can clip it; a comment marks its place to go back to. */
function fsEl() { return document.fullscreenElement || document.webkitFullscreenElement || null; }
function fsCan() { var r = $('ar'); return !!(r && (r.requestFullscreen || r.webkitRequestFullscreen)); }
function toggleFull() {
	var r = $('ar');
	try {
		if (fsEl()) { var x = document.exitFullscreen || document.webkitExitFullscreen; if (x) x.call(document); }
		else { var q = r.requestFullscreen || r.webkitRequestFullscreen; var p = q && q.call(r); if (p && p.catch) p.catch(function () {}); }
	} catch (e) { logErr(e); }
}
/* Size the stage: the page's 728 × 518, or what the window leaves when expanded. */
function fit() {
	var root = $('ar'), g;
	if (A.big) {
		A.narrow = window.innerWidth < 1180;
		var w = Math.max(728, Math.floor(window.innerWidth - 32 - (A.narrow ? 0 : 384)));
		var h = Math.max(518, Math.floor(window.innerHeight - 110 - (A.narrow ? 236 : 0)));
		g = geomBig(w, h, A.net ? A.net.nodes.length : 0);
	} else { A.narrow = false; g = geomSmall(); }
	if (G.key !== g.key) {   /* stands are remembered per view, so closing puts every device back where it was */
		A.slotBy[G.big ? 'b' : 's'] = { slot: A.slot, at: A.slotAt };
		var m = A.slotBy[g.big ? 'b' : 's'];
		A.slot = m ? m.slot : {}; A.slotAt = m ? m.at : 0;
		G = g;
	}
	var st = root.querySelector('.ar-stage');
	st.style.width = g.big ? g.SW + 'px' : ''; st.style.height = g.big ? g.SH + 'px' : '';
	['arMap', 'arFlow'].forEach(function (id) { $(id).style.width = g.big ? g.SW - 2 + 'px' : ''; $(id).style.height = g.big ? g.SH - 2 + 'px' : ''; });
	if (!g.big) A.pz = { s: 1, x: 0, y: 0 }; else pzClamp();   /* a resized window keeps the zoom, within the map's new edges */
	if ($('arZoomFit')) pzApply();
}
/* Zoom and pan in the expanded map, as on a whiteboard: the mouse wheel and a trackpad pinch zoom around the pointer;
   dragging with the mouse (or one finger) and scrolling with two fingers on a trackpad pan; two fingers on a touch screen
   pinch. Never past the map's edges; zooming out stops at the whole map. The page's own view never zooms. */
function pzApply() {
	/* The map zooms through its SVG's viewBox, so the browser draws only what's on screen, at screen resolution: scaling it
	   as a picture (a CSS transform) asks the graphics card for one many times the screen's size, which flickers. The
	   labels, small, take the matching transform. */
	var z = A.pz, t = z.s > 1 ? 'translate(' + z.x.toFixed(1) + 'px,' + z.y.toFixed(1) + 'px) scale(' + z.s.toFixed(4) + ')' : '';
	var svg = $('arMapScene').firstElementChild;
	if (svg && svg.tagName.toLowerCase() === 'svg' && G.SW) svg.setAttribute('viewBox', [-z.x / z.s, -z.y / z.s, G.SW / z.s, G.SH / z.s].map(function (v) { return +v.toFixed(2); }).join(' '));
	$('arMapLabels').style.transform = t;
	$('ar').classList.toggle('zoomed', z.s > 1);
	$('arZoomFit').textContent = Math.round(z.s * 100) + '%';
	$('arZoomOut').disabled = z.s <= 1; $('arZoomIn').disabled = z.s >= PZMAX;
}
function pzClamp() {
	var z = A.pz, W = G.SW - 2, H = G.SH - 2;
	z.x = Math.min(0, Math.max(W - W * z.s, z.x)); z.y = Math.min(0, Math.max(H - H * z.s, z.y));
}
function pzSet(s, px, py) {   /* zoom to s, keeping the stage point (px, py) where it is: the middle when none is given */
	var z = A.pz;
	s = Math.max(1, Math.min(PZMAX, s));
	if (px == null) { px = (G.SW - 2) / 2; py = (G.SH - 2) / 2; }
	z.x = px - (px - z.x) * s / z.s; z.y = py - (py - z.y) * s / z.s; z.s = s;
	if (s === 1) z.x = z.y = 0;
	pzClamp(); pzApply();
}
function pzReset() { A.pz = { s: 1, x: 0, y: 0 }; pzApply(); }
/* Tabbing to a label that's out of view while zoomed in: the map moves to show it, as it would scroll a page */
function pzShow(l) {
	var z = A.pz, W = G.SW - 2, H = G.SH - 2, cx = l.offsetLeft + l.offsetWidth / 2, cy = l.offsetTop + l.offsetHeight / 2;
	var x = z.x + cx * z.s, y = z.y + cy * z.s;
	if (z.s <= 1 || (x > 30 && x < W - 30 && y > 30 && y < H - 30)) return;
	z.x = W / 2 - cx * z.s; z.y = H / 2 - cy * z.s; pzClamp(); pzApply();
}
function pzWire() {
	var el = $('arMap'), ptr = {}, drag = null, pinch = null, wAt = -1e9, wPad = false, gs0 = 1, still = 0;
	var at = function (e) { var r = el.getBoundingClientRect(); return [e.clientX - r.left, e.clientY - r.top]; };
	$('arMapLabels').addEventListener('focusin', function (e) {   /* keyboard focus only: a click is on what's in view */
		var l = e.target.closest && e.target.closest('.ar-lb'), kb = true;
		try { kb = e.target.matches(':focus-visible'); } catch (x) { /* an older browser: always */ }
		if (l && A.big && kb) pzShow(l);
	});
	/* While the map moves, its animations wait: each frame then only redraws the map where it now is, which keeps up even at
	   400% with a device traced (its ring and its packets would otherwise be redrawn too). They go on 200 ms after it stops. */
	var moving = function () { A.moving = true; $('ar').classList.add('moving'); clearTimeout(still); still = setTimeout(function () { A.moving = false; $('ar').classList.remove('moving'); }, 200); };
	el.addEventListener('wheel', function (e) {
		if (!A.big) return;   /* the page's view: the page scrolls as usual */
		e.preventDefault();
		var k = e.deltaMode === 1 ? 16 : (e.deltaMode === 2 ? 400 : 1), dx = e.deltaX * k, dy = e.deltaY * k, p = at(e);
		/* a mouse wheel turns in whole notches (100 or more, straight up and down); a trackpad scrolls in small or fractional
		   steps, often sideways too. One gesture's events (each within 200 ms of the last) are judged together. */
		var pad = e.deltaMode === 0 && (e.deltaX !== 0 || Math.abs(e.deltaY) < 40 || e.deltaY % 1 !== 0);
		moving();
		wPad = e.timeStamp - wAt > 200 ? pad : wPad || pad; wAt = e.timeStamp;
		if (e.ctrlKey) pzSet(A.pz.s * Math.exp(-dy * 0.01), p[0], p[1]);                  /* a trackpad pinch (Chrome, Firefox, Edge) */
		else if (wPad) { A.pz.x -= dx; A.pz.y -= dy; pzClamp(); pzApply(); }               /* two fingers on a trackpad: pan */
		else pzSet(A.pz.s * Math.exp(-dy * 0.002), p[0], p[1]);                            /* the mouse wheel: zoom */
	}, { passive: false });
	/* Safari sends a trackpad pinch as gesture events, with the pinch's scale */
	el.addEventListener('gesturestart', function (e) { if (A.big) { e.preventDefault(); gs0 = A.pz.s; } });
	el.addEventListener('gesturechange', function (e) { if (A.big) { e.preventDefault(); moving(); var p = at(e); pzSet(gs0 * e.scale, p[0], p[1]); } });
	el.addEventListener('gestureend', function (e) { if (A.big) e.preventDefault(); });
	el.addEventListener('pointerdown', function (e) {
		A.pzEat = 0;   /* a new press: only the click that ends a drag is eaten, never the next one (the zoom buttons' included) */
		if (!A.big || (e.pointerType === 'mouse' && e.button !== 0) || e.target.closest('.ar-zoom')) return;
		ptr[e.pointerId] = at(e);
		var ids = Object.keys(ptr);
		if (ids.length === 1) drag = { p: at(e), x: A.pz.x, y: A.pz.y, moved: false };
		if (ids.length === 2) { var a = ptr[ids[0]], b = ptr[ids[1]]; pinch = { d: Math.hypot(a[0] - b[0], a[1] - b[1]) || 1, s: A.pz.s }; drag = null; }
	});
	window.addEventListener('pointermove', function (e) {
		if (!ptr[e.pointerId]) return;
		ptr[e.pointerId] = at(e);
		var ids = Object.keys(ptr);
		if (pinch && ids.length === 2) {
			var a = ptr[ids[0]], b = ptr[ids[1]];
			moving();
			pzSet(pinch.s * Math.hypot(a[0] - b[0], a[1] - b[1]) / pinch.d, (a[0] + b[0]) / 2, (a[1] + b[1]) / 2);
		} else if (drag) {
			var p = at(e), dx = p[0] - drag.p[0], dy = p[1] - drag.p[1];
			if (!drag.moved && Math.hypot(dx, dy) > 4) { drag.moved = true; el.classList.add('grabbing'); }
			if (drag.moved) { moving(); A.pz.x = drag.x + dx; A.pz.y = drag.y + dy; pzClamp(); pzApply(); }
		}
	});
	var up = function (e) {
		if (!ptr[e.pointerId]) return;
		delete ptr[e.pointerId];
		if (drag && drag.moved) A.pzEat = Date.now();   /* the click that ends a drag doesn't trace a device */
		if (pinch) A.pzEat = Date.now();
		drag = null; if (Object.keys(ptr).length < 2) pinch = null;
		el.classList.remove('grabbing');
	};
	window.addEventListener('pointerup', up); window.addEventListener('pointercancel', up);
	el.addEventListener('click', function (e) { if (A.pzEat && Date.now() - A.pzEat < 400) { A.pzEat = 0; e.stopPropagation(); e.preventDefault(); } }, true);
	$('arZoomIn').addEventListener('click', function () { moving(); pzSet(A.pz.s * 1.4); });
	$('arZoomOut').addEventListener('click', function () { moving(); pzSet(A.pz.s / 1.4); });
	$('arZoomFit').addEventListener('click', function () { moving(); pzReset(); });
	pzApply();
}
function setBig(on) {
	var root = $('ar'), b = $('arBig');
	on = !!on;
	if (on === A.big) return;
	A.big = on;
	if (on) {
		A.holder = A.holder || document.createComment('arteria');
		root.parentNode.insertBefore(A.holder, root);
		document.body.appendChild(root);
		root.setAttribute('role', 'dialog'); root.setAttribute('aria-modal', 'true'); root.setAttribute('aria-label', 'Arteria, expanded view');
		A.docOverflow = document.documentElement.style.overflow;
		document.documentElement.style.overflow = 'hidden';
	} else {
		if (fsEl()) toggleFull();
		if (A.holder && A.holder.parentNode) A.holder.parentNode.insertBefore(root, A.holder);
		['role', 'aria-modal', 'aria-label'].forEach(function (k) { root.removeAttribute(k); });
		document.documentElement.style.overflow = A.docOverflow || '';
	}
	b.innerHTML = iconSvg(on ? 'collapse' : 'expand', 20, '#f0efec');
	b.setAttribute('aria-pressed', on ? 'true' : 'false');
	b.setAttribute('aria-label', on ? 'Close the expanded view' : 'Expand');
	b.title = on ? 'Back to the page (Esc)' : 'Expand: a bigger view with more detail';
	$('arFull').className = on && fsCan() ? 'ar-ibtn' : 'ar-ibtn hide';
	A.pz = { s: 1, x: 0, y: 0 };   /* each time it opens, the whole map */
	fit(); render(); pzApply();
	b.focus();
}
/* While expanded, Tab stays inside and Escape closes it (the "+N more" list and the report close first). */
function bigKeys(e) {
	if (!A.big) return;
	if (e.key === 'Escape' || e.key === 'Esc') {
		if (fsEl()) return;   /* the browser leaves full screen itself */
		e.preventDefault();
		if (A.report) { A.report = false; render(); $('arRepBtn').focus(); }
		else if (A.net && hiddenSet(A.net) && hiddenSet(A.net).open) closeMore();
		else setBig(false);
		return;
	}
	if (e.key !== 'Tab') return;
	var f = Array.prototype.filter.call($('ar').querySelectorAll('button, a[href], textarea, input'), function (el) { return el.offsetParent !== null && !el.disabled; });
	if (!f.length) return;
	var i = f.indexOf(document.activeElement);
	if (e.shiftKey ? i <= 0 : (i < 0 || i === f.length - 1)) { e.preventDefault(); f[e.shiftKey ? f.length - 1 : 0].focus(); }
}
function togglePause() {
	if (A.halt && A.halt.gaveup && !A.paused) { A.halt = null; resume(); render(); return; }   /* Stopped: try again */
	A.paused = !A.paused;
	if (A.paused) { suspend(); stopBeacon(); } else resume();
	render();
}
/* The router's own theme: the firmware says which (rog_support, tuf_support, in its state.js). ROG and TUF pages are black
   with red or amber: Arteria's controls, highlights and room follow (the CSS's .th-rog, .th-tuf), and so do the drawings that
   use the accent (the router's light strip, its ring on the map, its bar in Flow). */
function theme() {
	var t = '';
	try { t = window.rog_support ? 'rog' : (window.tuf_support ? 'tuf' : ''); } catch (e) { /* no firmware globals: the standard theme */ }
	if (!t) return;
	A.theme = t; $('ar').classList.add('th-' + t);   /* render() sets the classes from A: A.theme, A.anim */
	ACC = t === 'rog' ? '#ff3349' : '#ffbb28';
	M_WALL = MAT('#3b3e42');
}
/* Packets stand still when the device asks for less motion (Windows' animation effects off, macOS's Reduce motion, Android's
   Remove animations): the legend says so, with a button to animate them anyway, which this browser remembers. */
function motionWire() {
	var mq = window.matchMedia ? window.matchMedia('(prefers-reduced-motion: reduce)') : null;
	var apply = function () {
		var still = !!(mq && mq.matches) && store('anim') !== '1';
		A.anim = !still; $('ar').classList.toggle('anim', !still);
		$('arMotion').classList.toggle('hide', !still);
	};
	$('arMotionOn').addEventListener('click', function () { store('anim', '1'); apply(); });
	if (mq && mq.addEventListener) mq.addEventListener('change', apply);
	apply();
}
function boot() {
	theme();
	$('arPackets').textContent = packetCss();
	A.tab = store('tab') === 'flow' ? 'flow' : 'map';
	A.mode = store('mode') === 'up' ? 'up' : 'dn';
	A.det = store('det') === '1';
	$('arRoDet').addEventListener('click', function () { A.det = !A.det; store('det', A.det ? '1' : '0'); render(); });
	$('arUnitMb').addEventListener('click', function () { setUnit('Mb'); });
	$('arUnitMB').addEventListener('click', function () { setUnit('MB'); });
	setUnit(store('unit'));
	$('arTabMap').addEventListener('click', function () { setTab('map'); });
	$('arTabFlow').addEventListener('click', function () { setTab('flow'); });
	$('arLive').addEventListener('click', togglePause);
	pzWire(); renameWire(); motionWire();
	/* a name, a maker or a path cut short with "…" shows in full on hover: only the text itself (a few inline parts at most),
	   never a container, and never the map's labels (tap one for its details) */
	$('ar').addEventListener('mouseover', function (e) {
		if (!e.target.closest || e.target.closest('#arMapLabels, svg')) return;
		for (var el = e.target, i = 0; el && el.nodeType === 1 && el.id !== 'ar' && i < 2 && el.querySelectorAll('*').length <= 3; el = el.parentNode, i++) {
			if (el.clientWidth && el.scrollWidth > el.clientWidth + 1) { if (!el.title || el._tip) { el.title = el.textContent.trim(); el._tip = true; } return; }
			if (el._tip) { el.removeAttribute('title'); el._tip = false; }
		}
	});
	$('arDn').addEventListener('click', function () { setMode('dn'); });
	$('arUp').addEventListener('click', function () { setMode('up'); });
	A.rowHtml = $('arTop0').innerHTML;   /* the one row markup, for the busiest list and the "+N more" list */
	for (var t = 1; t < TOP_BIG; t++) { var c = $('arTop0').cloneNode(true); c.id = 'arTop' + t; c.className = 'hide'; $('arTopEmpty').parentNode.insertBefore(c, $('arTopEmpty')); }
	for (var i = 0; i < TOP_BIG; i++) (function (btn) { btn.addEventListener('click', function () { if (btn._id) pick(btn._id); }); })($('arTop' + i));
	$('arBig').innerHTML = iconSvg('expand', 18, '#f0efec');
	$('arFull').innerHTML = iconSvg('full', 18, '#f0efec');
	$('arBig').addEventListener('click', function () { setBig(!A.big); });
	$('arFull').addEventListener('click', toggleFull);
	document.addEventListener('keydown', bigKeys);
	var refit = function () { if (!A.big) return; clearTimeout(A.timers.fit); A.timers.fit = setTimeout(function () { fit(); render(); }, 200); };
	window.addEventListener('resize', refit);
	document.addEventListener('fullscreenchange', refit);
	document.addEventListener('webkitfullscreenchange', refit);
	$('arMoreList').addEventListener('click', function (e) {
		var b = e.target.closest ? e.target.closest('button[data-id]') : null;
		if (b) pickHidden(b.getAttribute('data-id'));
	});
	$('arMoreClose').addEventListener('click', closeMore);
	$('arMore').addEventListener('keydown', function (e) { if (e.key === 'Escape') { e.stopPropagation(); closeMore(); } });
	var closeReport = function () { A.report = false; render(); $('arRepBtn').focus(); };
	$('arRepBtn').addEventListener('click', function () { A.report = !A.report; render(); if (A.report) $('arRepTx').focus(); });
	$('arRepClose').addEventListener('click', closeReport);
	$('arReport').addEventListener('keydown', function (e) { if (e.key === 'Escape') { e.stopPropagation(); closeReport(); } });
	document.addEventListener('keydown', function () { A.kbd = true; }, true);
	document.addEventListener('pointerdown', function () { A.kbd = false; }, true);
	document.addEventListener('visibilitychange', function () { if (document.hidden) { suspend(); } else if (!A.paused) resume(); });
	window.addEventListener('pagehide', stopBeacon);
	setTab(A.tab);
	loadNames();
	resume();
}
function initial() {
	/* The firmware draws its menu here. If that ever fails, still show our page. */
	try { if (typeof show_menu === 'function') show_menu(); }
	catch (e) { if (window.console) console.error('Arteria: show_menu() failed', e); }
	boot();
}
window.initial = initial;
window.Arteria = { _t: { short: short, renameList: renameList, nameKind: nameKind, ASUS_TYPE: ASUS_TYPE, asusType: asusType, SUB: SUB, objDevice: objDevice, objNode: objNode, objRouter: objRouter, iconSvg: iconSvg, ICON: ICON, classify: classify, P: P, poly: poly, formOf: formOf, hubBody: hubBody, Obj: Obj, buildAliases: buildAliases, isPrivate: isPrivate, detailsFor: detailsFor, nameInfo: nameInfo, KIND_LABEL: KIND_LABEL, TYPE_KIND: TYPE_KIND, KIND_STRONG: KIND_STRONG, KIND_WEAK: KIND_WEAK, buildReport: buildReport, geomSmall: geomSmall, geomBig: geomBig, wanArea: wanArea, G: function () { return G; }, useGeom: function (g) { G = g; }, mapLayout: mapLayout, standGroups: standGroups, placeLabels: placeLabels, shapeAt: shapeAt, hullsMeet: hullsMeet, labelSpots: labelSpots, pickNodes: pickNodes, hiddenSet: hiddenSet, chainOf: chainOf, readoutFor: readoutFor, renameTarget: renameTarget, linkShort: linkShort, trayName: trayName, noZoneText: noZoneText, buildMap: buildMap, flowGroups: flowGroups, buildFlow: buildFlow, flowLayout: flowLayout, HUB_SPOTS: HUB_SPOTS }, state: A, setBig: setBig, render: render, onSample: onSample, report: function () { return buildReport(A.net); }, buildNet: buildNet, parseNames: parseNames, pick: pick, setTab: setTab, setMode: setMode };
})();
</script>
</head>
<body onload="initial();" class="bg">
<div id="TopBanner"></div>
<div id="Loading" class="popup_bg"></div>
<iframe name="hidden_frame" id="hidden_frame" src="" width="0" height="0" frameborder="0"></iframe>
<form method="post" name="form" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="current_page" value=""/>
<input type="hidden" name="next_page" value=""/>
<input type="hidden" name="group_id" value=""/>
<input type="hidden" name="modified" value="0"/>
<input type="hidden" name="action_mode" value="apply"/>
<input type="hidden" name="action_wait" value="3"/>
<input type="hidden" name="first_time" value=""/>
<input type="hidden" name="action_script" value=""/>
<input type="hidden" name="preferred_lang" id="preferred_lang" value="<% nvram_get("preferred_lang"); %>"/>
<input type="hidden" name="firmver" value="<% nvram_get("firmver"); %>"/>
<table class="content" align="center" cellpadding="0" cellspacing="0">
<tr>
<td width="17">&nbsp;</td>
<td valign="top" width="202">
<div id="mainMenu"></div>
<div id="subMenu"></div>
</td>
<td valign="top">
<div id="tabMenu" class="submenuBlock"></div>
<table width="98%" border="0" align="left" cellpadding="0" cellspacing="0">
<tr>
<td align="left" valign="top">
<table width="760px" border="0" cellpadding="5" cellspacing="0" class="FormTitle" id="FormTitle">
<tr>
<td bgcolor="#4D595D" colspan="3" valign="top">
<div id="ar">
	<div class="ar-bar">
		<nav class="ar-tabs" aria-label="Arteria views">
			<button type="button" id="arTabMap" class="on" aria-selected="true">Map</button>
			<button type="button" id="arTabFlow" aria-selected="false">Flow</button>
		</nav>
		<div class="ar-sum" id="arSum"></div>
		<div class="ar-unit" role="group" aria-label="Show rates in"><button type="button" id="arUnitMb" class="on" aria-pressed="true" title="Megabits per second, the unit internet plans and speed tests use">Mb/s</button><button type="button" id="arUnitMB" aria-pressed="false" title="Megabytes per second, the unit file downloads show (8 times smaller)">MB/s</button></div>
		<button type="button" class="ar-live warn" id="arLive" aria-pressed="false" title="Pause or resume. While paused, the router stops sampling."><span class="dot"></span><span id="arLiveTxt">Connecting…</span></button>
		<button type="button" class="ar-ibtn hide" id="arFull" aria-label="Full screen" title="Full screen"></button>
		<button type="button" class="ar-ibtn" id="arBig" aria-pressed="false" aria-label="Expand" title="Expand: a bigger view with more detail"></button>
	</div>

	<div class="ar-stage">
		<!-- ============ MAP ============ -->
		<div class="ar-view on" id="arMap">
			<div id="arMapScene"></div>
			<div class="ar-over" style="left:16px;top:14px;width:224px">
				<div class="eyebrow">Live map</div>
				<div style="margin-top:4px">Pipes are cables, arcs are Wi-Fi. Each packet is traffic in motion; they grow and bunch up as throughput rises.</div>
			</div>
			<div class="ar-over ar-legend" style="right:16px;top:14px">
				<div><span class="sw" style="background:#59c3ff"></span>Download, toward the device</div>
				<div><span class="sw" style="background:#ff8a3d"></span>Upload, toward the internet</div>
				<div><span class="sw" style="background:#a99cf5"></span>AiMesh backhaul</div>
				<div id="arMotion" class="hide">Still: your device asks for less motion. <button type="button" class="ar-link" id="arMotionOn">Animate</button></div>
			</div>
			<div id="arMapLabels"></div>
			<div class="ar-over ar-notice" id="arNoticeMap" style="left:16px;bottom:12px"><span class="sw"></span><span class="tx">Starting the sampler on the router…</span></div>
			<div class="ar-zoom" role="group" aria-label="Zoom"><button type="button" id="arZoomOut" aria-label="Zoom out">−</button><button type="button" id="arZoomFit" aria-label="Show the whole map" title="Show the whole map">100%</button><button type="button" id="arZoomIn" aria-label="Zoom in">+</button></div>
		</div>
		<!-- ============ FLOW ============ -->
		<div class="ar-view" id="arFlow">
			<div class="ar-fscroll" id="arFlowScroll"><div id="arFlowScene"></div><div id="arFlowRows"></div></div>
			<div class="ar-flowbar">
				<div class="ar-seg" role="group" aria-label="Direction">
					<button type="button" id="arDn" class="on-dn" aria-pressed="true">↓ Download</button>
					<button type="button" id="arUp" aria-pressed="false">↑ Upload</button>
				</div>
				<div class="ar-notice" id="arNoticeFlow" style="flex:1 1 0;min-width:0"><span class="sw"></span><span class="tx"></span></div>
				<div class="ar-scale"><span class="sw" id="arScaleSw"></span><span id="arScaleTx"></span></div>
			</div>
		</div>
	</div>

	<div class="ar-cards" id="arCards">
		<div class="ar-card ar-readout" id="arReadout">
			<div class="ar-ro-head"><div class="eyebrow">Live readout</div><div class="ar-ro-tools"><button type="button" class="ar-det hide" id="arRoDet" aria-pressed="false" aria-controls="arRoDetails" title="Show the device's address, maker, system and connection">Details</button><div class="ar-badge" id="arRoBadge"></div></div></div>
			<div class="ar-ro-id"><div class="ar-ico" id="arRoIcon"></div><div style="min-width:0;flex:1"><div class="ar-ro-nrow" id="arRoNrow"><div class="ar-ro-name" id="arRoName">Whole network</div><button type="button" class="ar-ro-edit hide" id="arRoEdit" aria-label="Rename this device"></button></div><div class="ar-ro-ed hide" id="arRoEd"><input type="text" class="ar-ro-in" id="arRoIn" maxlength="32" autocomplete="off" spellcheck="false" aria-label="Device name" aria-describedby="arRoLink"/><button type="button" id="arRoOk" aria-label="Save the name"></button><button type="button" id="arRoNo" aria-label="Keep the old name"></button></div><div class="ar-ro-link" id="arRoLink"></div></div></div>
			<div id="arRoTraffic">
			<div class="ar-metrics">
				<div class="ar-metric"><div class="top"><span class="lbl">↓ Download</span><span class="num c-dn" id="arRoDnN">—</span><span class="unit" id="arRoDnU"></span></div>
					<div class="ar-track"><div id="arRoDnW" style="background:#59c3ff"></div></div><div class="share" id="arRoDnS"></div></div>
				<div class="ar-metric"><div class="top"><span class="lbl">↑ Upload</span><span class="num c-up" id="arRoUpN">—</span><span class="unit" id="arRoUpU"></span></div>
					<div class="ar-track"><div id="arRoUpW" style="background:#ff8a3d"></div></div><div class="share" id="arRoUpS"></div></div>
			</div>
			<div class="ar-stats">
				<div class="ar-stat" style="width:92px;flex:none"><span class="k" id="arRoK1"></span><span class="v" id="arRoV1"></span></div>
				<div class="ar-stat" style="width:84px;flex:none"><span class="k" id="arRoK2"></span><span class="v" id="arRoV2"></span></div>
				<div class="ar-stat" style="flex:1 1 0"><span class="k">Path</span><span class="v" id="arRoPath"></span></div>
			</div>
			<div class="ar-note" id="arRoNote"></div>
			</div>
			<div class="ar-details hide" id="arRoDetails" role="group" aria-label="Device details"></div>
		</div>
		<div class="ar-card ar-side" id="arTop">
			<div class="eyebrow" style="padding:0 8px">Busiest right now</div>
			<div class="ar-top">
				<button type="button" id="arTop0" class="hide" aria-pressed="false"><span class="ic"></span><span style="flex:1 1 0;min-width:0"><span class="nm"></span><span class="bar"><span></span></span></span><span class="rt"><span class="rd c-dn"></span><span class="ru c-up"></span></span></button>
				<div id="arTopEmpty" class="ar-empty">Nothing is moving yet.</div>
			</div>
		</div>
		<div class="ar-card ar-side hide" id="arMore" role="region" aria-labelledby="arMoreTitle">
			<div class="ar-more-head"><div class="eyebrow" id="arMoreTitle"></div><button type="button" class="ar-x" id="arMoreClose" aria-label="Close this list" title="Close (Esc)">×</button></div>
			<div class="ar-more-note hide" id="arMoreNote"></div>
			<div class="ar-top ar-more-list" id="arMoreList"></div>
		</div>
		<div class="ar-card ar-side ar-report hide" id="arReport" role="region" aria-labelledby="arRepTitle">
			<div class="ar-more-head"><div class="eyebrow" id="arRepTitle">Device report · how each device was recognised · no names, MACs or IPs</div><button type="button" class="ar-x" id="arRepClose" aria-label="Close the report" title="Close (Esc)">×</button></div>
			<textarea id="arRepTx" readonly spellcheck="false" aria-label="How each device was recognised, for an issue report" title="Paste it into a GitHub issue if a device is drawn as the wrong thing."></textarea>
		</div>
		<div class="ar-card ar-hist hide" id="arHist">
			<div class="eyebrow">Internet · last 2 min</div>
			<div class="vals"><span><span class="l">↓ </span><span class="n c-dn" id="arHDnN">—</span> <span class="u" id="arHDnU"></span></span><span><span class="l">↑ </span><span class="n c-up" id="arHUpN">—</span> <span class="u" id="arHUpU"></span></span></div>
			<svg width="244" height="116" viewBox="0 0 244 116" role="img" aria-label="Internet throughput over the last two minutes" style="display:block">
				<path d="M0 14 H244 M0 55 H244" style="fill:none;stroke:rgba(255,255,255,.1);stroke-width:1;stroke-dasharray:3 4"/>
				<path d="M0 96 H244" style="fill:none;stroke:rgba(255,255,255,.2);stroke-width:1"/>
				<text id="arSpTop" x="0" y="11" style="font-size:9.5px;fill:#93a9b1"></text>
				<text id="arSpMid" x="0" y="52" style="font-size:9.5px;fill:#93a9b1"></text>
				<path id="arSpArea" d="M0 0" style="fill:#59c3ff;fill-opacity:.16"/>
				<path id="arSpDn" d="M0 0" style="fill:none;stroke:#59c3ff;stroke-width:1.6;stroke-linejoin:round"/>
				<path id="arSpUp" d="M0 0" style="fill:none;stroke:#ff8a3d;stroke-width:1.5;stroke-linejoin:round"/>
				<circle id="arSpDot" cx="-10" cy="-10" r="3" style="fill:#59c3ff"/>
				<circle id="arSpRip" cx="-10" cy="-10" r="3" class="df-a df-ripple" style="fill:none;stroke:#59c3ff;stroke-width:1.2"/>
				<text x="0" y="112" style="font-size:9.5px;fill:#93a9b1">2 min ago</text>
				<text x="244" y="112" style="font-size:9.5px;fill:#93a9b1;text-anchor:end">now</text>
			</svg>
		</div>
	</div>
	<div class="ar-foot"><span id="arFootTx">Arteria</span><span class="ar-foot-r"><button type="button" class="ar-link" id="arRepBtn" aria-controls="arReport" aria-expanded="false">Device report</button><a href="https://github.com/IfSugar/arteria" target="_blank" rel="noopener noreferrer">GitHub</a></span></div>
</div>
</td>
</tr>
</table>
</td>
</tr>
</table>
</td>
<td width="10" align="center" valign="top">&nbsp;</td>
</tr>
</table>
</form>
<form method="post" name="formScriptActions" action="/start_apply.htm" target="hidden_frame">
<input type="hidden" name="productid" value="<% nvram_get("productid"); %>"/>
<input type="hidden" name="current_page" value=""/>
<input type="hidden" name="next_page" value=""/>
<input type="hidden" name="action_mode" value="apply"/>
<input type="hidden" name="action_script" value=""/>
<input type="hidden" name="action_wait" value=""/>
</form>
<div id="footer"></div>
</body>
</html>
