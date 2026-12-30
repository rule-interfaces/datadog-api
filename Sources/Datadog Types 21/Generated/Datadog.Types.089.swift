public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryRequestResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRecoveryRequestData

        public init(data: Datadog.RUMRecoveryRequestData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveSessionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMArchiveSession]
        public var meta: Datadog.RUMArchiveSessionsMeta

        public init(data: [Datadog.RUMArchiveSession], meta: Datadog.RUMArchiveSessionsMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
