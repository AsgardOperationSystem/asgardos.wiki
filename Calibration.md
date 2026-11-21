# Calibration

Correct the touch screens, sticks and triggers on the Thor itself, with the pad. Everything is in
**Settings > Hardware > Calibration**.

<a href="images/settings-calibration.jpg"><img src="images/settings-calibration.jpg" width="640" alt="Settings > Hardware > Calibration"></a>

A fresh install has no stick calibration, so a stick may drift a little until you calibrate it once. Calibrations are
kept across updates.

## Touch screen

1. Pick **Touch screen (top)** or **(bottom)**.
2. Tap the centre of each of the 5 crosses and hold still a moment.
3. Touch around the test screen: dots should land under your finger.
4. **A** keeps it, **Y** redoes it, **B** puts the old one back.

The pad drives every step, so a bad calibration can't lock you out. **Reset touch calibration** restores the default.

## Sticks 🧪

<a href="images/calibration-stick.jpg"><img src="images/calibration-stick.jpg" width="640" alt="Left stick: push the stick all the way right"></a>

1. Pick **Left stick** or **Right stick**.
2. Do what the big text says: let go, push right, let go, left, down, up. Hold each until the bar fills; the dots at
   the top show progress.
3. **Try it out:** the dot should reach every edge and rest in the middle.
4. **A** keeps it, **Y** measures again, **B** undoes it.

## Triggers 🧪

<a href="images/calibration-trigger.jpg"><img src="images/calibration-trigger.jpg" width="640" alt="Left trigger: press the trigger all the way"></a>

Pick **Left trigger** or **Right trigger**: let go, press all the way and hold, let go. In the test the bar is empty at
rest and full when pressed. **A** / **Y** / **B** as above.

## Test without changing anything

<a href="images/calibration-test.jpg"><img src="images/calibration-test.jpg" width="640" alt="Test controls: both sticks and triggers as games see them"></a>

**Test controls** shows both sticks and triggers as games see them. **Reset sticks and triggers** puts them back to the
driver's range, with no deadzone.

## Keep your calibration for a fresh install 🧪

Copy the numbers from `/storage/.config/asgard/gpcal.sh` (Samba **config** share > `asgard`) into
[asgard.yml](Asgard-yml). Each line there is `echo <number> > …/<name>`:

```yaml
asgard:
  stick_calibration:
    axis_leftx_min: <number>
    axis_leftx_max: <number>
    axis_leftx_center: <number>
    axis_leftx_deadzone: <number>
    axis_leftx_antideadzone: <number>
    # ... the same for axis_lefty, axis_rightx, axis_righty,
    # then trigger_left_max, trigger_left_deadzone, trigger_left_antideadzone, and trigger_right
```

Whole numbers only; one bad entry and none is written. A calibration made on the Thor always wins over the yml's.
The values are your unit's own: don't share them as defaults.

## Good to know

- While a stick or trigger page is open, games don't see the pad; Home still does. It comes back when the page closes.
- A calibration from the older GPcal tool is still used.
