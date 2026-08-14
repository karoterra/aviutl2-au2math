use std::ops::Neg;

use aviutl2::module::{IntoScriptModuleReturnValue, ScriptModuleUserData, script_module_callback};

type Inner = glam::f64::DVec2;

#[derive(Debug, Clone)]
pub(crate) struct Vec2 {
    inner: Inner,
}

impl Vec2 {
    pub fn new(x: f64, y: f64) -> Self {
        Self {
            inner: Inner::new(x, y),
        }
    }

    pub fn zero() -> Self {
        Self { inner: Inner::ZERO }
    }

    pub fn one() -> Self {
        Self { inner: Inner::ONE }
    }

    pub fn splat(v: f64) -> Self {
        Self {
            inner: Inner::splat(v),
        }
    }
}

impl From<Inner> for Vec2 {
    fn from(value: Inner) -> Self {
        Self { inner: value }
    }
}

#[aviutl2::module::metatable]
impl Vec2 {
    fn unm(&self) -> ScriptModuleUserData<Self> {
        Self::from(self.inner.neg()).into()
    }

    fn index(&self, _this: (), key: String) -> impl IntoScriptModuleReturnValue {
        match key.as_str() {
            "x" => self.inner.x.into_return_values(),
            "y" => self.inner.y.into_return_values(),
            "xx" => ScriptModuleUserData::new(Self::splat(self.inner.x)).into_return_values(),
            "yy" => ScriptModuleUserData::new(Self::splat(self.inner.y)).into_return_values(),
            "xy" => ScriptModuleUserData::new(Self::new(self.inner.x, self.inner.y))
                .into_return_values(),
            "yx" => ScriptModuleUserData::new(Self::new(self.inner.y, self.inner.x))
                .into_return_values(),
            "length" => {
                let inner = self.inner;
                script_module_callback!(move || -> f64 { inner.length() }).into_return_values()
            }
            "normalize" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.normalize()).into()
                })
                .into_return_values()
            }
            _ => ().into_return_values(),
        }
    }

    fn newindex(&mut self, _this: (), key: String, value: f64) {
        match key.as_str() {
            "x" => {
                self.inner.x = value;
            }
            "y" => {
                self.inner.y = value;
            }
            _ => {}
        };
    }

    fn tostring(&self) -> String {
        format!("au2math.Vec2({}, {})", self.inner.x, self.inner.y)
    }
}
