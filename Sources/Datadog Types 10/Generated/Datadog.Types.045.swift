public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateVariantData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateVariant
        public let type: Datadog.CreateVariantData.TypeValue

        public init(attributes: Datadog.CreateVariant) {
            self.attributes = attributes
            self.type = .variants
        }

        private init(attributes: Datadog.CreateVariant, type: Datadog.CreateVariantData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateVariantData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateVariantData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case variants
    }
}
