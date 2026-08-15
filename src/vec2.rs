use std::ops::Neg;

use aviutl2::module::{IntoScriptModuleReturnValue, ScriptModuleUserData, script_module_callback};
use aviutl2::{AnyResult, anyhow};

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

    pub fn from_angle(angle: f64) -> Self {
        Inner::from_angle(angle).into()
    }

    fn component(&self, c: u8) -> Option<f64> {
        match c {
            b'x' => Some(self.inner.x),
            b'y' => Some(self.inner.y),
            _ => None,
        }
    }

    fn swizzle2(&self, key: &str) -> Option<Self> {
        let bytes = key.as_bytes();

        if bytes.len() != 2 {
            return None;
        }

        Some(Self::new(
            self.component(bytes[0])?,
            self.component(bytes[1])?,
        ))
    }
}

impl From<Inner> for Vec2 {
    fn from(value: Inner) -> Self {
        Self { inner: value }
    }
}

fn sign(x: f64) -> f64 {
    if x == 0.0 { 0.0 } else { x.signum() }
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
            "abs" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.abs()).into()
                })
                .into_return_values()
            }
            "sign" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::new(sign(inner.x), sign(inner.y)).into()
                })
                .into_return_values()
            }
            "length" => {
                let inner = self.inner;
                script_module_callback!(move || -> f64 { inner.length() }).into_return_values()
            }
            "length_squared" => {
                let inner = self.inner;
                script_module_callback!(move || -> f64 { inner.length_squared() })
                    .into_return_values()
            }
            "normalize" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.normalize()).into()
                })
                .into_return_values()
            }
            "normalize_or_zero" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.normalize_or_zero()).into()
                })
                .into_return_values()
            }
            "round" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.round()).into()
                })
                .into_return_values()
            }
            "floor" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.floor()).into()
                })
                .into_return_values()
            }
            "ceil" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.ceil()).into()
                })
                .into_return_values()
            }
            "trunc" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.trunc()).into()
                })
                .into_return_values()
            }
            "saturate" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.saturate()).into()
                })
                .into_return_values()
            }
            "exp" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.exp()).into()
                })
                .into_return_values()
            }
            "exp2" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.exp2()).into()
                })
                .into_return_values()
            }
            "ln" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.ln()).into()
                })
                .into_return_values()
            }
            "log10" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::new(inner.x.log10(), inner.y.log10()).into()
                })
                .into_return_values()
            }
            "log2" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.log2()).into()
                })
                .into_return_values()
            }
            "sqrt" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.sqrt()).into()
                })
                .into_return_values()
            }
            "radians" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::new(inner.x.to_radians(), inner.y.to_radians()).into()
                })
                .into_return_values()
            }
            "degrees" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::new(inner.x.to_degrees(), inner.y.to_degrees()).into()
                })
                .into_return_values()
            }
            "sin" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.sin()).into()
                })
                .into_return_values()
            }
            "cos" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::from(inner.cos()).into()
                })
                .into_return_values()
            }
            "tan" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::new(inner.x.tan(), inner.y.tan()).into()
                })
                .into_return_values()
            }
            "asin" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::new(inner.x.asin(), inner.y.asin()).into()
                })
                .into_return_values()
            }
            "acos" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::new(inner.x.acos(), inner.y.acos()).into()
                })
                .into_return_values()
            }
            "atan" => {
                let inner = self.inner;
                script_module_callback!(move || -> ScriptModuleUserData<Self> {
                    Self::new(inner.x.atan(), inner.y.atan()).into()
                })
                .into_return_values()
            }
            "unpack" => {
                let inner = self.inner;
                script_module_callback!(move || -> (f64, f64) { (inner.x, inner.y) })
                    .into_return_values()
            }
            _ => {
                if let Some(v) = self.swizzle2(&key) {
                    ScriptModuleUserData::new(v).into_return_values()
                } else {
                    ().into_return_values()
                }
            }
        }
    }

    fn newindex(&mut self, _this: (), key: String, value: f64) -> AnyResult<()> {
        match key.as_str() {
            "x" => {
                self.inner.x = value;
            }
            "y" => {
                self.inner.y = value;
            }
            _ => {
                return Err(anyhow::anyhow!("Vec2 does not have '{key}'"));
            }
        };
        Ok(())
    }

    fn tostring(&self) -> String {
        format!("au2math.Vec2({}, {})", self.inner.x, self.inner.y)
    }
}
