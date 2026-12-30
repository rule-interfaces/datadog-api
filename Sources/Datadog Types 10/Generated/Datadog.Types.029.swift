public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagDescriptionUpsertRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CostTagDescriptionUpsertRequestDataAttributes
        public let type: Datadog.CostTagDescriptionUpsertRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.CostTagDescriptionUpsertRequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .costTagDescription
        }

        private init(attributes: Datadog.CostTagDescriptionUpsertRequestDataAttributes, type: Datadog.CostTagDescriptionUpsertRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.CostTagDescriptionUpsertRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostTagDescriptionUpsertRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costTagDescription = "cost_tag_description"
    }
}
