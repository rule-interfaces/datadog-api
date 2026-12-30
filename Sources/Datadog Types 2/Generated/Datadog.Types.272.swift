public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityContextRevision: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON
        public var firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(attributes: JSON, firstSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.attributes = attributes
            self.firstSeenAt = firstSeenAt
            self.lastSeenAt = lastSeenAt
        }
    }
}
