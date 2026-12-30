public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExposureSQLModelV2RequestDataAttributesSubjectTypesItems: Hashable, Sendable, JSON.Coded {
        public var columnName: String
        public var subjectTypeId: String

        public init(columnName: String, subjectTypeId: String) {
            self.columnName = columnName
            self.subjectTypeId = subjectTypeId
        }
    }
}
