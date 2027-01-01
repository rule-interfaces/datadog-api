public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntakePayloadAccepted: Hashable, Sendable, JSON.Coded {
        public var errors: [String]?

        public init(errors: [String]? = nil) {
            self.errors = errors
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceRequestMeta: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(idempotencyKey: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
