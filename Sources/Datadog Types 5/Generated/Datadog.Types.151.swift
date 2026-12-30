public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var customTags: String?

        public init(customTags: String? = nil) {
            self.customTags = customTags
        }
    }
}
