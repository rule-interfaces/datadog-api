public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.Role?

        public init(data: Datadog.Role? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RoleUpdateResponseData?

        public init(data: Datadog.RoleUpdateResponseData? = nil) {
            self.data = data
        }
    }
}
