public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetTracerAttributes: Hashable, Sendable, JSON.Coded {
        public var env: String?
        public var hostname: String?
        public var language: String?
        public var languageVersion: String?
        public var remoteConfigStatus: String?
        public var runtimeIds: [String]?
        public var service: String?
        public var serviceHostname: String?
        public var serviceVersion: String?
        public var tracerVersion: String?

        public init(
            env: String? = nil,
            hostname: String? = nil,
            language: String? = nil,
            languageVersion: String? = nil,
            remoteConfigStatus: String? = nil,
            runtimeIds: [String]? = nil,
            service: String? = nil,
            serviceHostname: String? = nil,
            serviceVersion: String? = nil,
            tracerVersion: String? = nil
        ) {
            self.env = env
            self.hostname = hostname
            self.language = language
            self.languageVersion = languageVersion
            self.remoteConfigStatus = remoteConfigStatus
            self.runtimeIds = runtimeIds
            self.service = service
            self.serviceHostname = serviceHostname
            self.serviceVersion = serviceVersion
            self.tracerVersion = tracerVersion
        }
    }
}
