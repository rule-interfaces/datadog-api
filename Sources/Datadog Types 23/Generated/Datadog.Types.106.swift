public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleTemplateArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RoleTemplateData]

        public init(data: [Datadog.RoleTemplateData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RoleCreateResponseData?

        public init(data: Datadog.RoleCreateResponseData? = nil) {
            self.data = data
        }
    }
}
