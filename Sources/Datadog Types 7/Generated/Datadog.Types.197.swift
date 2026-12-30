public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleAggregatedDnsResponseDataAttributesMetricsItems: Hashable, Sendable, JSON.Coded {
        public var key: Datadog.SingleAggregatedDnsResponseDataAttributesMetricsItems.Key?
        public var value: Int64?

        public init(key: Datadog.SingleAggregatedDnsResponseDataAttributesMetricsItems.Key? = nil, value: Int64? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension Datadog.SingleAggregatedDnsResponseDataAttributesMetricsItems.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns_total_requests": .dnsTotalRequests
            case "dns_failures": .dnsFailures
            case "dns_successful_responses": .dnsSuccessfulResponses
            case "dns_failed_responses": .dnsFailedResponses
            case "dns_timeouts": .dnsTimeouts
            case "dns_responses.nxdomain": .dnsResponsesNxdomain
            case "dns_responses.servfail": .dnsResponsesServfail
            case "dns_responses.other": .dnsResponsesOther
            case "dns_success_latency_percentile": .dnsSuccessLatencyPercentile
            case "dns_failure_latency_percentile": .dnsFailureLatencyPercentile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dnsTotalRequests: "dns_total_requests"
        case .dnsFailures: "dns_failures"
        case .dnsSuccessfulResponses: "dns_successful_responses"
        case .dnsFailedResponses: "dns_failed_responses"
        case .dnsTimeouts: "dns_timeouts"
        case .dnsResponsesNxdomain: "dns_responses.nxdomain"
        case .dnsResponsesServfail: "dns_responses.servfail"
        case .dnsResponsesOther: "dns_responses.other"
        case .dnsSuccessLatencyPercentile: "dns_success_latency_percentile"
        case .dnsFailureLatencyPercentile: "dns_failure_latency_percentile"
        case .other(let value): value
        }
    }
}

extension Datadog.SingleAggregatedDnsResponseDataAttributesMetricsItems {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dnsTotalRequests
        case dnsFailures
        case dnsSuccessfulResponses
        case dnsFailedResponses
        case dnsTimeouts
        case dnsResponsesNxdomain
        case dnsResponsesServfail
        case dnsResponsesOther
        case dnsSuccessLatencyPercentile
        case dnsFailureLatencyPercentile
        case other(String)
    }
}
