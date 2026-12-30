import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleSequenceDetectionStepTransition: Hashable, Sendable, JSON.Coded {
        public var child: String?
        @Named("evaluationWindow")
        public var evaluationWindow: Int32?
        public var parent: String?

        public init(child: String? = nil, evaluationWindow: Int32? = nil, parent: String? = nil) {
            self.child = child
            self.evaluationWindow = evaluationWindow
            self.parent = parent
        }
    }
}
