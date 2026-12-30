public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2CancelAttributes: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var status: String?

        public init(message: String? = nil, status: String? = nil) {
            self.message = message
            self.status = status
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetSchedulesV2Page: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?

        public init(totalCount: Int64? = nil) {
            self.totalCount = totalCount
        }
    }
}
