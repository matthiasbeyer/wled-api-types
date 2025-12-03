use crate::types::none_function;

/// Not Done, broken, dont use
#[derive(Default, Debug, Clone, PartialEq, serde::Serialize, serde::Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Live {
    /// Not Done, broken, dont use
    #[serde(skip_serializing_if = "Option::is_none")]
    #[serde(default = "none_function")]
    pub leds: Option<Vec<String>>,

    /// Not Done, broken, dont use
    #[serde(skip_serializing_if = "Option::is_none")]
    #[serde(default = "none_function")]
    pub n: Option<i64>,
}
