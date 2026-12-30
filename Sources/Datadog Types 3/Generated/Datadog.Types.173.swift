public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricSQLModelV2DTODataAttributesSubjectTypesItems: Hashable, Sendable, JSON.Coded {
        public var columnName: String?
        public var subjectTypeId: String?
        public var uniqueSubjectCountMeasureId: String?

        public init(columnName: String? = nil, subjectTypeId: String? = nil, uniqueSubjectCountMeasureId: String? = nil) {
            self.columnName = columnName
            self.subjectTypeId = subjectTypeId
            self.uniqueSubjectCountMeasureId = uniqueSubjectCountMeasureId
        }
    }
}
