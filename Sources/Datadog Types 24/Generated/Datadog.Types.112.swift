public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalarFormulaRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ScalarFormulaRequestAttributes
        public let type: Datadog.ScalarFormulaRequest.TypeValue

        public init(attributes: Datadog.ScalarFormulaRequestAttributes) {
            self.attributes = attributes
            self.type = .scalarRequest
        }

        private init(attributes: Datadog.ScalarFormulaRequestAttributes, type: Datadog.ScalarFormulaRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ScalarFormulaRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScalarFormulaRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalarRequest = "scalar_request"
    }
}
