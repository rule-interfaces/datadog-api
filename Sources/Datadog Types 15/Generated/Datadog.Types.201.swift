public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ZoomConfigurationReference: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ZoomConfigurationReferenceData?

        public init(data: Datadog.ZoomConfigurationReferenceData? = nil) {
            self.data = data
        }
    }
}
