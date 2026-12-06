<div align = "center">
	<img src = "assets/rpug_icon/rpug_icon.svg" width = "120" height = "120">
	<h3>Rich Presence Using Godot (RPUG)</h3>
	A portable Rich Presence app with process detection support and a sensible GUI experience.
</div>
<br>
Parent Repository: Godot 4.6.X Minimal Template (v0.2.0)<br>
Version: 0.1.0<br>
Supported Engine Version: [4.7.2]<br>
Project Development Started: 2026-10-20<br>
Version Development Started: 2026-10-20<br>
Prepared by: [Robert Sardilla]<br>
<br>
This project was inspired by CustomRP by maximmax42.<br>

## Getting started
First, this app requires discord app to be present in your desktop.

The second step is to grab your copy from [Releases](https://github.com/kinaban/rich-presence-using-godot/releases) and select the latest stable version available for your Operating System.

The third step is to configure this app to your liking using the following guide:
1. App ID (Optional): This can be generated through [Discord's Developer Portal](https://discord.com/developers/applications), and using the Application ID to configure the app.
2. App Name (Optional): This will supersede the name you've given your app in the developer portal, and is useful if you want to reuse the same app id for different games.
3. Process (Optional): By default this will make this app show presence when enabled without having to detect any app, but, by selecting from the list of currently running apps in your desktop, the app would only show presence when it detects your target program.
4. Details (Optional): This usually describes what are you mainly doing in the game or app, like "Playing Skywars".
5. State (Optional): This usually represents the status of your game like "Waiting for friends".
6. Large Image (Optional): This can be a url of an image or a gif you've found from the internet, or you can also use the icons you've configured in your discord app.
7. Small Image (Optional): The same with large image but appears as a secondary small icon on the bottom right.
8. Start Time (Optional): This option is currently locked to "Current Time" which is when the app detects your target program.
9. Click enable button to activate your configuration.

## Exporting from Source
To compile your own copy, you need to first download the repository by clicking the button called `<>Code` near the top right of Github as shown in Figure 1.

<div align = "center">
	<img src = "docs/download_source.png"><br>
	Figure 01. <strong>Download Source</strong>
</div>

After downloading and extracting from the zipped file, rename the file called `template_export_presets.cfg` to `export_presets.cfg`, this is a preconfigured export template to include things like the licenses, and exclude folders which are not necessary for exporting.

After that, open the project inside Godot using the version specified at the top part of this `README.md` file, beside the `Supported Engine Version` part.

Once opened inside Godot, click on Project button near the top left part of the editor, and then click export as shown in Figure 2.

<div align = "center">
	<img src = "docs/export_button.png"><br>
	Figure 02. <strong>Export Button</strong>
</div>

Finally, Godot will ask you to download export templates if you haven't done yet for that version, and then select your preferred OS from the export selection and click `Export Project` button as shown in Figure 3.

<div align = "center">
	<img src = "docs/export_popup.png"><br>
	Figure 03. <strong>Export Popup</strong>
</div>


## Contributing and Technical Documentation
To help with the development of the project, or if you're just interested with the implementation details, check out [CONTRIBUTING.md](CONTRIBUTING.md) to learn more.

To see what we're currently working on, see [RPUG's Kanban](https://github.com/orgs/kinaban/projects/5) to cheer us or something.

## Branding
**Kinaban™** is a business undertaking and operating identity established under the name "**Kinaban**".

Kinaban™ is not affiliated with or endorsed by Godot Foundation. Kinaban™ uses the GODOT® name and logos under a permissive license granted by the Godot Foundation. For more information, see [GODOT TRADEMARK POLICY AND LICENSE](https://godot.foundation/policies-and-procedures/trademark-policy).

**Rich Presence Using Godot (RPUG)** is the descriptive name of the project and will be referred to as the "Project". The Project's icon, located at [assets/rpug_icon/rpug_icon.svg](assets/rpug_icon/rpug_icon.svg) is **All Rights Reserved** by Kinaban™.

Modified versions of the program are **NOT** permitted to use the Project's official [icon](assets/rpug_icon/rpug_icon.svg), and must clearly indicate to end users that the program is modified and is **NOT** affiliated with Kinaban™ and the official Project in any shape or form.

You are free to change the program's branding and functionalities within the rights stated in the [license](LICENSE).

## Attribution
This project uses third party dependencies which are under permissive license but may require their license text to be in the final product documentation. See [docs/attribution.md](docs/attribution.md) for more details.
