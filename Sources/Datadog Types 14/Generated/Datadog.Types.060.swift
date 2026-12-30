public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesValidateQueryRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RulesValidateQueryRequestData.TypeValue
        public var attributes: Datadog.RulesValidateQueryRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.RulesValidateQueryRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .validateQuery
        }

        private init(type: Datadog.RulesValidateQueryRequestData.TypeValue, attributes: Datadog.RulesValidateQueryRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.RulesValidateQueryRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RulesValidateQueryRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case validateQuery = "validate_query"
    }
}
