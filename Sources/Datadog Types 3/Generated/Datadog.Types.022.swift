public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateExposureSQLModelV2ResponseMeta: Hashable, Sendable, JSON.Coded {
        public var removedPropertyNames: [String]?
        public var removedSubjectTypeIds: [String]?

        public init(removedPropertyNames: [String]? = nil, removedSubjectTypeIds: [String]? = nil) {
            self.removedPropertyNames = removedPropertyNames
            self.removedSubjectTypeIds = removedSubjectTypeIds
        }
    }
}
