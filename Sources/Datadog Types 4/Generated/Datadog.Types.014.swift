public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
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
    public struct LogsListRequestTime: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var timezone: String?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, timezone: String? = nil) {
            self.from = from
            self.to = to
            self.timezone = timezone
        }
    }
}
