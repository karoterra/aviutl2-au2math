mod vec2;

use aviutl2::{
    AnyResult,
    module::{ScriptModuleFunctions, ScriptModuleUserData},
    tracing,
};

const VERSION: &str = env!("CARGO_PKG_VERSION");

#[aviutl2::plugin(ScriptModule)]
struct Au2MathModule;

impl aviutl2::module::ScriptModule for Au2MathModule {
    fn new(_info: aviutl2::common::AviUtl2Info) -> AnyResult<Self> {
        Self::init_logging();
        Ok(Self)
    }

    fn plugin_info(&self) -> aviutl2::module::ScriptModuleTable {
        aviutl2::module::ScriptModuleTable {
            information: format!("au2math v{} by karoterra", VERSION),
            functions: Self::functions(),
        }
    }
}

impl Au2MathModule {
    fn init_logging() {
        aviutl2::tracing_subscriber::fmt()
            .with_max_level(if cfg!(debug_assertions) {
                tracing::Level::DEBUG
            } else {
                tracing::Level::INFO
            })
            .event_format(aviutl2::logger::AviUtl2Formatter)
            .with_writer(aviutl2::logger::AviUtl2LogWriter)
            .init();
    }
}

#[aviutl2::module::functions]
impl Au2MathModule {
    fn version() -> String {
        VERSION.to_string()
    }

    fn vec2(x: f64, y: f64) -> ScriptModuleUserData<crate::vec2::Vec2> {
        crate::vec2::Vec2::new(x, y).into()
    }

    fn vec2_zero() -> ScriptModuleUserData<crate::vec2::Vec2> {
        crate::vec2::Vec2::zero().into()
    }

    fn vec2_one() -> ScriptModuleUserData<crate::vec2::Vec2> {
        crate::vec2::Vec2::one().into()
    }

    fn vec2_splat(v: f64) -> ScriptModuleUserData<crate::vec2::Vec2> {
        crate::vec2::Vec2::splat(v).into()
    }

    fn vec2_from_angle(angle: f64) -> ScriptModuleUserData<crate::vec2::Vec2> {
        crate::vec2::Vec2::from_angle(angle).into()
    }
}

aviutl2::register_script_module!(Au2MathModule);
