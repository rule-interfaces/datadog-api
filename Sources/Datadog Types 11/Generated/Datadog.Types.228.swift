public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct GoogleMeetConfigurationReference: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GoogleMeetConfigurationReferenceData?

        public init(data: Datadog.GoogleMeetConfigurationReferenceData? = nil) {
            self.data = data
        }
    }
}
