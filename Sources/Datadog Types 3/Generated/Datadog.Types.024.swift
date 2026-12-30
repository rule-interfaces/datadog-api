public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateMetricSQLModelV2ResponseMeta: Hashable, Sendable, JSON.Coded {
        public var deletedMeasures: [String]?
        public var deletedProperties: [String]?
        public var deletedSubjectTypes: [String]?

        public init(deletedMeasures: [String]? = nil, deletedProperties: [String]? = nil, deletedSubjectTypes: [String]? = nil) {
            self.deletedMeasures = deletedMeasures
            self.deletedProperties = deletedProperties
            self.deletedSubjectTypes = deletedSubjectTypes
        }
    }
}
