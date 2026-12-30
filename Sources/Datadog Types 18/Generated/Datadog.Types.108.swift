public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabFacetValuesData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ModelLabFacetValuesAttributes
        public var id: String
        public let type: Datadog.ModelLabFacetValuesData.TypeValue

        public init(attributes: Datadog.ModelLabFacetValuesAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .facetValues
        }

        private init(attributes: Datadog.ModelLabFacetValuesAttributes, id: String, type: Datadog.ModelLabFacetValuesData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ModelLabFacetValuesData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ModelLabFacetValuesData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case facetValues = "facet_values"
    }
}
