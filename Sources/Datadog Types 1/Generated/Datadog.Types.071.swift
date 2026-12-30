public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttachServiceNowTicketRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var servicenowTicketUrl: String

        public init(servicenowTicketUrl: String) {
            self.servicenowTicketUrl = servicenowTicketUrl
        }
    }
}
