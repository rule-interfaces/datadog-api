import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDimensionsMappingBodyItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.BillingDimensionsMappingBodyItem.TypeValue.billingDimensions)
        public let type: Datadog.BillingDimensionsMappingBodyItem.TypeValue
        public var attributes: Datadog.BillingDimensionsMappingBodyItemAttributes?
        public var id: String?

        public init(attributes: Datadog.BillingDimensionsMappingBodyItemAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .billingDimensions
        }

        private init(type: Datadog.BillingDimensionsMappingBodyItem.TypeValue, attributes: Datadog.BillingDimensionsMappingBodyItemAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.BillingDimensionsMappingBodyItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.BillingDimensionsMappingBodyItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingDimensions = "billing_dimensions"
    }
}
