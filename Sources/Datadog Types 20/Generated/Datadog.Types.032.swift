public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemVariantRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemVariantAttributes
        public let type: Datadog.DemVariantRequestData.TypeValue

        public init(attributes: Datadog.DemVariantAttributes) {
            self.attributes = attributes
            self.type = .variants
        }

        private init(attributes: Datadog.DemVariantAttributes, type: Datadog.DemVariantRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DemVariantRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemVariantRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variants
    }
}
