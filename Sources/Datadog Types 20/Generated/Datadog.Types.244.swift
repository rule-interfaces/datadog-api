public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingIngestionSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var skippedErrors: [Datadog.ErrorTrackingSkippedErrors]
        public var trackedErrors: [Datadog.ErrorTrackingTrackedErrors]

        public init(skippedErrors: [Datadog.ErrorTrackingSkippedErrors], trackedErrors: [Datadog.ErrorTrackingTrackedErrors]) {
            self.skippedErrors = skippedErrors
            self.trackedErrors = trackedErrors
        }
    }
}
