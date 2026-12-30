public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabFacetKeysData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ModelLabFacetKeysAttributes
        public var id: String
        public let type: Datadog.ModelLabFacetKeysData.TypeValue

        public init(attributes: Datadog.ModelLabFacetKeysAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .facetKeys
        }

        private init(attributes: Datadog.ModelLabFacetKeysAttributes, id: String, type: Datadog.ModelLabFacetKeysData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ModelLabFacetKeysData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ModelLabFacetKeysData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case facetKeys = "facet_keys"
    }
}
