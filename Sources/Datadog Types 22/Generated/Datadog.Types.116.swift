public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardEvaluateDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AIGuardEvaluateAttributesResponse
        public var id: String
        public let type: Datadog.AIGuardEvaluateDataResponse.TypeValue

        public init(attributes: Datadog.AIGuardEvaluateAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .evaluations
        }

        private init(attributes: Datadog.AIGuardEvaluateAttributesResponse, id: String, type: Datadog.AIGuardEvaluateDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AIGuardEvaluateDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AIGuardEvaluateDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case evaluations
    }
}
