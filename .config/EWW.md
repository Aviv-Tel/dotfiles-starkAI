# Overview

This setup uses **EWW (ElKowars Wacky Widgets)** to provide a collection of custom desktop widgets for Hyprland.

The configuration includes custom ASCII art, CPU and GPU process monitoring, network throughput, audio visualization using CAVA, and a to-do list tracker inspired by GitHub's interface.

The widgets are designed to provide useful system information and productivity features while maintaining a consistent desktop appearance.

## Custom ASCII Art

A custom ASCII art display is included as part of the EWW interface.

The ASCII art provides a decorative element to the desktop and can be customized by replacing the existing artwork with your own designs.

You can modify the text, characters, and formatting to suit your preferences.

## CPU Process Monitoring

The CPU monitoring widget displays running processes and their resource usage.

It provides information about:

- Running processes.
- CPU utilization.
- Process activity.
- Resource consumption.

This makes it easier to identify processes that are using significant CPU resources.

## GPU Process Monitoring

The GPU monitoring widget displays GPU-related process information.

Depending on the GPU and monitoring utilities available, it can provide information about:

- Active GPU processes.
- GPU utilization.
- GPU memory usage.
- Process-related GPU activity.

GPU monitoring availability may depend on the graphics driver and hardware.

## Network Throughput

The network widget displays real-time network throughput.

It provides information about:

- Download speed.
- Upload speed.
- Network activity.

This allows network traffic to be monitored directly from the desktop without opening a separate system monitor.

## Audio Visualization (CAVA)

Audio visualization is implemented using **CAVA (Console-based Audio Visualizer for ALSA)**.

CAVA provides real-time audio frequency visualization, displaying the audio output as animated bars within the EWW interface.

Install CAVA using:

```bash
sudo pacman -S cava
```

The visualization can be customized through the CAVA configuration file to adjust its appearance, frequency sensitivity, and visualization behavior.

## To-Do List Tracker

The to-do list widget is inspired by GitHub's task-tracking interface.

It provides a simple way to organize and track tasks directly from the desktop.

The tracker can be used to:

- Add new tasks.
- View existing tasks.
- Mark tasks as completed.
- Keep track of pending work.
- Organize daily activities.

Its interface follows a minimal task-management approach inspired by GitHub's visual design.

## Steps to Follow

1. **Install EWW**

   Make sure EWW is installed and available on your system.

2. **Install CAVA**

   Install the audio visualization dependency:

   ```bash
   sudo pacman -S cava
   ```

3. **Configure EWW**

   Place the EWW configuration files in the appropriate configuration directory.

   The default configuration location is:

   `~/.config/eww/`

4. **Configure ASCII Art**

   Modify the existing ASCII art to use your preferred characters and designs.

5. **Configure System Monitoring**

   Make sure the required system monitoring utilities and GPU drivers are installed and working.

   GPU process monitoring may require additional utilities depending on your hardware.

6. **Configure Audio Visualization**

   Make sure CAVA is installed and its configuration is compatible with your audio system.

7. **Customize the To-Do Tracker**

   Modify the task tracker according to your preferences and workflow.

## Configuration Structure

The configuration is stored in:

```text
~/.config/
└── eww/
    ├── eww.yuck            # Widget definitions and layout
    ├── eww.scss            # Widget styling
    ├── todo.txt            # Auto create to stores the todo task
    ├── contrib_YYYY-MM.log # Auto create to store completed task
    └── scripts/      
        ├── ascii_anim.sh       # Custom ASCII animation
        ├── cava_histogram.sh   # Cava inspired Sound Histogram
        ├── cpu_cores.sh        # Fect CPU and networkthroughput
        ├── gpu.sh              # Fetch GPU stats
        ├── hud-toggle.sh       # Toggle eww
        └── todo_interactive.sh # Github inspired Todo list
```