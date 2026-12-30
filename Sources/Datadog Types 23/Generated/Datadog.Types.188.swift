public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsVariantResultsV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ExperimentsVariantResultsV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsVariantResultsV2DTODataAttributes?

        public init(id: String, attributes: Datadog.ExperimentsVariantResultsV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .experimentVariantResults
        }

        private init(id: String, type: Datadog.ExperimentsVariantResultsV2DTOData.TypeValue, attributes: Datadog.ExperimentsVariantResultsV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsVariantResultsV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsVariantResultsV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentVariantResults = "experiment-variant-results"
    }
}
