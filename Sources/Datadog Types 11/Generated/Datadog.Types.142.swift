public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchProtocolExposureScheduleInput: Hashable, Sendable, JSON.Coded {
        public var autostart: Bool?
        public var guardrailTriggeredAction: String?
        public var rolloutSteps: [Datadog.ExperimentsProtocolExposureStepInput]?
        public var selectionIntervalMs: Int64?
        public var strategy: String?

        public init(
            autostart: Bool? = nil,
            guardrailTriggeredAction: String? = nil,
            rolloutSteps: [Datadog.ExperimentsProtocolExposureStepInput]? = nil,
            selectionIntervalMs: Int64? = nil,
            strategy: String? = nil
        ) {
            self.autostart = autostart
            self.guardrailTriggeredAction = guardrailTriggeredAction
            self.rolloutSteps = rolloutSteps
            self.selectionIntervalMs = selectionIntervalMs
            self.strategy = strategy
        }
    }
}
