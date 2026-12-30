public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAstResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetAstResponseData

        public init(data: Datadog.GetAstResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceUpdate: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.MaintenanceUpdateData?

        public init(data: Datadog.MaintenanceUpdateData? = nil) {
            self.data = data
        }
    }
}
