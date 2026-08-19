# many-roads

A simple script switcher / menu system for monome arc iii.

## How to install

Designed to run on a monome arc with [iii firmware](https://monome.org/docs/iii/) installed.

Connect your monome arc using the [diii](https://monome.org/diii/) browser utility, and upload many-roads.lua. 

In the left-hand menu locate many-roads.lua, and select **'first'** from the **'...'** menu. 

See [dii documentation](https://monome.org/docs/iii/diii/) for more guidance on uploading and managing iii scripts.

## In use

On launch many-roads iterates over the lua scripts currently installed on the monome arc, and illuminates an led per script with a filter you can customize. Use ring 1 to select a script then press the arc button to load. A listing of script to key assignments is output to the dii terminal on script launch.

Many-roads can currently launch up to 64 scripts. The script was built and tested using a monome arc 2025 iii version.

## Acknowledgements

Credit to original [grid iii many roads script](https://github.com/boreal-ground/many-roads) by boreal-ground

Credit to [monome](https://monome.org/) for creating the monome grid, and all their work on implementing the iii lua scripting environment.