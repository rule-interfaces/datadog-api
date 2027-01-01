public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraAccountAttributes: Hashable, Sendable, JSON.Coded {
        public var consumerKey: String
        public var instanceUrl: String
        public var lastWebhookTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(consumerKey: String, instanceUrl: String, lastWebhookTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.consumerKey = consumerKey
            self.instanceUrl = instanceUrl
            self.lastWebhookTimestamp = lastWebhookTimestamp
        }
    }
}
