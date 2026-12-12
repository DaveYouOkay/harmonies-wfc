use crate::resources::tile_weights::TileWeights;
use crate::systems::menu::GameState;
use crate::systems::setup::initialize;
use bevy::prelude::*;
use bevy::window::PresentMode;

pub struct SetupPlugin;

impl Plugin for SetupPlugin {
    fn build(&self, app: &mut App) {
        app.add_plugins((
            DefaultPlugins.set(WindowPlugin {
                primary_window: Some(Window {
                    title: "Harmonies".into(),
                    canvas: Some("#bevy".into()),
                    present_mode: PresentMode::AutoNoVsync,
                    fit_canvas_to_parent: true,
                    prevent_default_event_handling: false,
                    ..default()
                }),
                ..default()
            })
            // No .meta files are published: skip the 404 lookups on the web.
            .set(AssetPlugin {
                meta_check: bevy::asset::AssetMetaCheck::Never,
                ..default()
            }),
            // LogDiagnosticsPlugin::default(),
            // FrameTimeDiagnosticsPlugin::default(),
            MeshPickingPlugin,
        ));

        // Add the state
        app.init_state::<GameState>();

        // Only initialize game world when entering the game state
        app.add_systems(OnEnter(GameState::InGame), initialize);
        app.init_resource::<TileWeights>();
    }
}
