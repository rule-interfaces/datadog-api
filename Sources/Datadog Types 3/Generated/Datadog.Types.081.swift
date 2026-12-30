public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolResponseDataAttributesAssignmentSourceDefaultPropertiesItems: Hashable, Sendable, JSON.Coded {
        public var columnName: String?
        public var columnType: String?
        public var name: String?

        public init(columnName: String? = nil, columnType: String? = nil, name: String? = nil) {
            self.columnName = columnName
            self.columnType = columnType
            self.name = name
        }
    }
}
