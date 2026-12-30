public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultVariables: Hashable, Sendable, JSON.Coded {
        public var config: [Datadog.SyntheticsTestResultVariable]?
        public var extracted: [Datadog.SyntheticsTestResultVariable]?

        public init(config: [Datadog.SyntheticsTestResultVariable]? = nil, extracted: [Datadog.SyntheticsTestResultVariable]? = nil) {
            self.config = config
            self.extracted = extracted
        }
    }
}
