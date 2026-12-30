public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTriggerCITestsResponse: Hashable, Sendable, JSON.Coded {
        public var batchId: String?
        public var locations: [Datadog.SyntheticsTriggerCITestLocation]?
        public var results: [Datadog.SyntheticsTriggerCITestRunResult]?
        public var triggeredCheckIds: [String]?

        public init(
            batchId: String? = nil,
            locations: [Datadog.SyntheticsTriggerCITestLocation]? = nil,
            results: [Datadog.SyntheticsTriggerCITestRunResult]? = nil,
            triggeredCheckIds: [String]? = nil
        ) {
            self.batchId = batchId
            self.locations = locations
            self.results = results
            self.triggeredCheckIds = triggeredCheckIds
        }
    }
}
