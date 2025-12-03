pub mod cfg;
pub mod effects;
pub mod info;
pub mod live;
pub mod net;
pub mod nodes;
pub mod palettes;
pub mod state;
pub mod state_info;

pub fn none_function<T>() -> Option<T> {
    None
}
