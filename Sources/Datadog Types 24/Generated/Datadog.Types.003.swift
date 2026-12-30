public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardEvaluateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AIGuardEvaluateRequestDataAttributes
        public let type: Datadog.AIGuardEvaluateRequestData.TypeValue

        public init(attributes: Datadog.AIGuardEvaluateRequestDataAttributes) {
            self.attributes = attributes
            self.type = .evaluations
        }

        private init(attributes: Datadog.AIGuardEvaluateRequestDataAttributes, type: Datadog.AIGuardEvaluateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AIGuardEvaluateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AIGuardEvaluateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evaluations
    }
}
