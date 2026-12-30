import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActiveBillingDimensionsBody: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ActiveBillingDimensionsBody.TypeValue.billingDimensions)
        public let type: Datadog.ActiveBillingDimensionsBody.TypeValue
        public var attributes: Datadog.ActiveBillingDimensionsAttributes?
        public var id: String?

        public init(attributes: Datadog.ActiveBillingDimensionsAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .billingDimensions
        }

        private init(type: Datadog.ActiveBillingDimensionsBody.TypeValue, attributes: Datadog.ActiveBillingDimensionsAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ActiveBillingDimensionsBody.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ActiveBillingDimensionsBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case billingDimensions = "billing_dimensions"
    }
}
