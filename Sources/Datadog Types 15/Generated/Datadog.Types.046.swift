public import Datadog_Types_1
public import Datadog_Types_8
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketCreationRuleReorderResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TicketCreationRuleReorderItem]

        public init(data: [Datadog.TicketCreationRuleReorderItem]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiCustomRuleRevisionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiCustomRuleRevisionResponseData]

        public init(data: [Datadog.AiCustomRuleRevisionResponseData]) {
            self.data = data
        }
    }
}
