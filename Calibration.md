# Calibration

Touch screens and sticks vary from one Thor to the next. Asgard lets you correct both on the device, with the pad, no
PC needed. Touch is calibrated per screen; sticks and triggers one control at a time. Everything is in Settings >
Hardware > **Calibration**.

| Feature | Status |
|---|---|
| Calibration (touch and sticks) | ✅ checked on a Thor |
| Stick and trigger calibration in Settings | 🧪 new: built and tested off the device, not yet confirmed on a Thor |
| Stick calibration from `asgard.yml` | 🧪 new, not yet confirmed on a Thor |

## How to calibrate a touch screen

<a href="images/settings-calibration.jpg"><img src="images/settings-calibration.jpg" width="640" alt="Settings > Hardware > Calibration"></a>

1. Settings > Hardware > Calibration > **Touch screen (top)** or **Touch screen (bottom)**. Settings closes and the
   calibration screen opens.
2. Tap the centre of each cross with a fingertip, and hold still for a moment. There are 5 targets: the four corners and
   the middle. B cancels.
3. If the taps don't line up, it says so and starts again.
4. The test screen opens: touch around the screen, and dots should appear under your finger.
5. Press **A** to keep it, **Y** to redo it, or **B** to cancel and put the old calibration back.

The pad drives every step, so a bad calibration can't lock you out of touch. The calibration is applied again at every
boot. **Reset touch calibration** puts both screens back to the default, after you confirm.

## How to calibrate a stick 🧪

1. Settings > Hardware > Calibration > **Left stick** or **Right stick**.
2. Follow the big text on the left. A bar fills while you hold a position, and the dots at the top show your progress.
   The steps are:
   1. Let go of the stick (until the bar fills).
   2. Push the stick all the way right and hold it until the bar fills, then let go.
   3. Let go of the stick.
   4. Push it all the way left, hold, let go.
   5. Let go.
   6. Push it all the way down, hold, let go.
   7. Let go.
   8. Push it all the way up, hold, let go.
   9. Let go.
3. The test step opens ("Try it out"): the dot should reach every edge, and sit in the middle when you let go.
4. Press **A** to keep it, **Y** to measure again, or **B** to undo and put back what was there.

During the measuring steps, B cancels. Home exits from any step and puts back what was there.

From the measurements Asgard sets the stick's centre, its range and a small deadzone that covers how much the stick
wanders at rest.

## How to calibrate a trigger 🧪

1. Settings > Hardware > Calibration > **Left trigger** or **Right trigger**.
2. Let go of the trigger, then press it all the way and hold until the bar fills, then let go again.
3. In the test step the bar should be empty at rest and full when pressed.
4. **A** keeps it, **Y** measures again, **B** undoes it.

The steps follow your trigger's own travel, so a press doesn't have to go as far as a stick does.

## How to test without changing anything

**Test controls** shows both sticks and both triggers with the calibration that's saved, as games see them. A or B goes
back.

## How to reset the sticks and triggers

**Reset sticks and triggers** puts every stick and trigger back to the driver's own range, with no deadzone, after you
confirm. This counts as a calibration made on the device: it's saved, and `asgard.yml` won't replace it (see below).

## A fresh install has no stick calibration

A new install starts with the driver's defaults: no centre correction and no deadzone. If your sticks don't rest exactly
in the middle, a stick may drift or jump a little until you calibrate it. Calibrate both sticks (and the triggers if
they feel off) once after installing. The calibration is kept across updates.

## How to carry your calibration to a fresh install 🧪

If you reinstall often, put your calibration in [asgard.yml](Asgard-yml) so a new install has it from the first boot.

1. Calibrate on the Thor as above.
2. Read the saved file, `/storage/.config/asgard/gpcal.sh` (over Samba it's in the **config** share, folder `asgard`; or
   use Files or SSH). Each line looks like `echo <number> > /sys/module/rsinput/parameters/<name>`.
3. Copy each name and number into `asgard.yml`, under `asgard:` > `stick_calibration:`:

   ```yaml
   asgard:
     stick_calibration:
       axis_leftx_min: <number>
       axis_leftx_max: <number>
       axis_leftx_center: <number>
       axis_leftx_deadzone: <number>
       axis_leftx_antideadzone: <number>
       # ... the same for axis_lefty, axis_rightx and axis_righty,
       # then trigger_left_max, trigger_left_deadzone, trigger_left_antideadzone,
       # and the same for trigger_right
   ```

   Use your own numbers from step 2: every Thor's are different. Each value must be a whole number. If one entry isn't a
   valid name or a whole number, the calibration isn't written at all.

On a Thor with no calibration of its own, the yml's is written as the saved calibration and applied before the
controller starts, so it's in place on the first boot. A calibration made on the device always wins: once you calibrate
(or reset) on the Thor, the yml's is never written over it.

## Good to know

- While a stick or trigger page is open, the pad that games see is paused, and Asgard Home reads the controller
  directly, so its buttons still work. The pad comes back when the page closes, or at Home's next start if Home stopped
  mid-way.
- Stick calibration applies before the controller service starts at boot, so the pad doesn't drop out after boot.
- The older GPcal tool is gone; this replaces it. A calibration GPcal saved before is still used.
- Calibration values are personal to your unit. Don't share them as defaults for other Thors.
