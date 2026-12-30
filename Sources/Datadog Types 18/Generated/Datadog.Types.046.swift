public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgGroupData

        public init(data: Datadog.OrgGroupData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Permission]?

        public init(data: [Datadog.Permission]? = nil) {
            self.data = data
        }
    }
}
