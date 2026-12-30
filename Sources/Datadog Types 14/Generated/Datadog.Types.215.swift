public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFilterTargetingRule: Hashable, Sendable, JSON.Coded {
        public var conditions: [Datadog.SavedFilterCondition]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(conditions: [Datadog.SavedFilterCondition], id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.conditions = conditions
            self.id = id
        }
    }
}
