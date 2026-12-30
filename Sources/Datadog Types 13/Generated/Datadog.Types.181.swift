public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectColumnsConfigColumnsItems: Hashable, Sendable, JSON.Coded {
        public var sort: Datadog.ProjectColumnsConfigColumnsItemsSort?
        public var sortField: String?
        public var type: String?

        public init(sort: Datadog.ProjectColumnsConfigColumnsItemsSort? = nil, sortField: String? = nil, type: String? = nil) {
            self.sort = sort
            self.sortField = sortField
            self.type = type
        }
    }
}
