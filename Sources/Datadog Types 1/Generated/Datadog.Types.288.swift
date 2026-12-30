public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeEventCustomAttributesImpactedResourcesItems: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Datadog.ChangeEventCustomAttributesImpactedResourcesItems.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .service
        }

        private init(name: String, type: Datadog.ChangeEventCustomAttributesImpactedResourcesItems.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.ChangeEventCustomAttributesImpactedResourcesItems.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ChangeEventCustomAttributesImpactedResourcesItems {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case service
    }
}
