public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct MicrosoftTeamsConfigurationReference: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MicrosoftTeamsConfigurationReferenceData?

        public init(data: Datadog.MicrosoftTeamsConfigurationReferenceData? = nil) {
            self.data = data
        }
    }
}
