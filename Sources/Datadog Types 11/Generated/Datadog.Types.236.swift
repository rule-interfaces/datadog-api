public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingServiceNowTicket: Hashable, Sendable, JSON.Coded {
        public var result: Datadog.FindingServiceNowTicketResult?
        public var status: String?

        public init(result: Datadog.FindingServiceNowTicketResult? = nil, status: String? = nil) {
            self.result = result
            self.status = status
        }
    }
}
