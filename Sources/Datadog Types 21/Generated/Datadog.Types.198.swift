public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAstResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GetAstResponseDataAttributes
        public var id: String
        public let type: Datadog.GetAstResponseData.TypeValue

        public init(attributes: Datadog.GetAstResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .getAstResponse
        }

        private init(attributes: Datadog.GetAstResponseDataAttributes, id: String, type: Datadog.GetAstResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GetAstResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GetAstResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getAstResponse = "get_ast_response"
    }
}
