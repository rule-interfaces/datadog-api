public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct RUMOperationJourneyRUM: Hashable, Sendable, JSON.Coded {
        public var rumSteps: [Datadog.RUMOperationJourneyStep]?

        public init(rumSteps: [Datadog.RUMOperationJourneyStep]? = nil) {
            self.rumSteps = rumSteps
        }
    }
}
