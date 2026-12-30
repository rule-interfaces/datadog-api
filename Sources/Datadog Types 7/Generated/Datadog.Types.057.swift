public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleQueryPayloadData: Hashable, Sendable, JSON.Coded {
        public var ddsource: String?
        public var ddtags: String?
        public var hostname: String?
        public var message: String?
        public var service: String?
        @Rest
        public var additional: [String: JSON]

        public init(ddsource: String? = nil, ddtags: String? = nil, hostname: String? = nil, message: String? = nil, service: String? = nil, additional: [String: JSON] = [:]) {
            self.ddsource = ddsource
            self.ddtags = ddtags
            self.hostname = hostname
            self.message = message
            self.service = service
            self.additional = additional
        }
    }
}
