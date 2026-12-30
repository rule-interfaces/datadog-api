public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutVariantResultsV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ExperimentsHoldoutVariantResultsV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsHoldoutVariantResultsV2DTODataAttributes?

        public init(id: String, attributes: Datadog.ExperimentsHoldoutVariantResultsV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .holdoutVariantResults
        }

        private init(id: String, type: Datadog.ExperimentsHoldoutVariantResultsV2DTOData.TypeValue, attributes: Datadog.ExperimentsHoldoutVariantResultsV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsHoldoutVariantResultsV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsHoldoutVariantResultsV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case holdoutVariantResults = "holdout-variant-results"
    }
}
