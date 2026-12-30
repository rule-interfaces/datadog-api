public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExecutionPolicyAttributes
        public var id: String
        public let type: Datadog.ExecutionPolicyResponseData.TypeValue

        public init(attributes: Datadog.ExecutionPolicyAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .executionPolicy
        }

        private init(attributes: Datadog.ExecutionPolicyAttributes, id: String, type: Datadog.ExecutionPolicyResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ExecutionPolicyResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExecutionPolicyResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case executionPolicy = "execution_policy"
    }
}
