use crate::types::info::Info;
use crate::types::state::State;

#[derive(Default, Debug, Clone, PartialEq, serde::Serialize, serde::Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct StateInfo {
    pub state: State,
    pub info: Info,
}
