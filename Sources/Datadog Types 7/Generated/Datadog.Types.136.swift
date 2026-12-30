import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleSequenceDetectionStep: Hashable, Sendable, JSON.Coded {
        public var condition: String?
        @Named("evaluationWindow")
        public var evaluationWindow: Int32?
        public var name: String?

        public init(condition: String? = nil, evaluationWindow: Int32? = nil, name: String? = nil) {
            self.condition = condition
            self.evaluationWindow = evaluationWindow
            self.name = name
        }
    }
}
