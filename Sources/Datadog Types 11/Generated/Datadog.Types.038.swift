public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAstRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GetAstRequestDataAttributes
        public let type: Datadog.GetAstRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.GetAstRequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .getAstRequest
        }

        private init(attributes: Datadog.GetAstRequestDataAttributes, type: Datadog.GetAstRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.GetAstRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GetAstRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getAstRequest = "get_ast_request"
    }
}
