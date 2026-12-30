public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyRum: Hashable, Sendable, JSON.Coded {
        public var rumSteps: [Datadog.DemRumStep]
        public var filter: String?
        public var variants: [Datadog.DemVariant]?

        public init(rumSteps: [Datadog.DemRumStep], filter: String? = nil, variants: [Datadog.DemVariant]? = nil) {
            self.rumSteps = rumSteps
            self.filter = filter
            self.variants = variants
        }
    }
}
