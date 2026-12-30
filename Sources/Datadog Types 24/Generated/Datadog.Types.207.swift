import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScalarResponse: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ScalarResponse.TypeValue.scalarResponse)
        public let type: Datadog.ScalarResponse.TypeValue
        public var attributes: Datadog.ScalarFormulaResponseAtrributes?

        public init(attributes: Datadog.ScalarFormulaResponseAtrributes? = nil) {
            self.attributes = attributes
            self.type = .scalarResponse
        }

        private init(type: Datadog.ScalarResponse.TypeValue, attributes: Datadog.ScalarFormulaResponseAtrributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ScalarResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScalarResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scalarResponse = "scalar_response"
    }
}
