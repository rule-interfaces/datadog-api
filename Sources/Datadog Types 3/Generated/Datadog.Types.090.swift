public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentV2RequestDataAttributesStructuredMetadataItems: Hashable, Sendable, JSON.Coded {
        public var fieldKey: String
        public var enumValues: [String]?
        public var freetextValue: String?

        public init(fieldKey: String, enumValues: [String]? = nil, freetextValue: String? = nil) {
            self.fieldKey = fieldKey
            self.enumValues = enumValues
            self.freetextValue = freetextValue
        }
    }
}
