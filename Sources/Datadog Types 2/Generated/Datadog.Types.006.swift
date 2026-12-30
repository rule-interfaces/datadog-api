public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationRequestMeta: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardListDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var deletedDashboardListId: Int64?

        public init(deletedDashboardListId: Int64? = nil) {
            self.deletedDashboardListId = deletedDashboardListId
        }
    }
}
