public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageBillableSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var usage: [Datadog.UsageBillableSummaryHour]?

        public init(usage: [Datadog.UsageBillableSummaryHour]? = nil) {
            self.usage = usage
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardEvaluateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var messages: [Datadog.AIGuardMessage]
        public var meta: Datadog.AIGuardMeta?

        public init(messages: [Datadog.AIGuardMessage], meta: Datadog.AIGuardMeta? = nil) {
            self.messages = messages
            self.meta = meta
        }
    }
}
