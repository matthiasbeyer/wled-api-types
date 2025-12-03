use serde;
use serde::Deserialize;
use serde::Serialize;

use crate::errors::WledJsonApiError;
use crate::structures::info::Info;
use crate::structures::state::State;

#[derive(Default, Debug, Clone, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct StateInfo {
    pub state: State,
    pub info: Info,
}

impl TryFrom<&str> for StateInfo {
    type Error = WledJsonApiError;
    fn try_from(str_in: &str) -> Result<StateInfo, WledJsonApiError> {
        serde_json::from_str(str_in).map_err(|e| WledJsonApiError::SerdeError(e))
    }
}
