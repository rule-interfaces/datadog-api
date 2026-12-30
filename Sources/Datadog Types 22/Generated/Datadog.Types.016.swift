public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryCostUpsertRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ArbitraryCostUpsertRequestData.TypeValue
        public var attributes: Datadog.ArbitraryCostUpsertRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ArbitraryCostUpsertRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .upsertArbitraryRule
        }

        private init(type: Datadog.ArbitraryCostUpsertRequestData.TypeValue, attributes: Datadog.ArbitraryCostUpsertRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ArbitraryCostUpsertRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ArbitraryCostUpsertRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upsertArbitraryRule = "upsert_arbitrary_rule"
    }
}
