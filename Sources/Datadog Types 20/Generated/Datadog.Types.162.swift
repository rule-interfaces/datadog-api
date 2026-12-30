public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemVariantResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemVariantAttributes
        public var id: String
        public let type: Datadog.DemVariantResponseData.TypeValue

        public init(attributes: Datadog.DemVariantAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .variants
        }

        private init(attributes: Datadog.DemVariantAttributes, id: String, type: Datadog.DemVariantResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DemVariantResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemVariantResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variants
    }
}
