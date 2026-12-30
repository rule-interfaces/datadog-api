public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1HTTPLogItem: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var ddsource: String?
        public var ddtags: String?
        public var hostname: String?
        public var service: String?
        @Rest
        public var additional: [String: String]

        public init(message: String, ddsource: String? = nil, ddtags: String? = nil, hostname: String? = nil, service: String? = nil, additional: [String: String] = [:]) {
            self.message = message
            self.ddsource = ddsource
            self.ddtags = ddtags
            self.hostname = hostname
            self.service = service
            self.additional = additional
        }
    }
}
