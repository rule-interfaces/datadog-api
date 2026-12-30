public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetingRule: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.Condition]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            conditions: [Datadog.Condition],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.conditions = conditions
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
        }
    }
}
