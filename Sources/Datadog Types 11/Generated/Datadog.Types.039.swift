import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPRanges: Hashable, Sendable, JSON.Coded {
        public var agents: Datadog.IPPrefixesAgents?
        public var api: Datadog.IPPrefixesAPI?
        public var apm: Datadog.IPPrefixesAPM?
        public var global: Datadog.IPPrefixesGlobal?
        public var logs: Datadog.IPPrefixesLogs?
        public var modified: String?
        public var orchestrator: Datadog.IPPrefixesOrchestrator?
        public var process: Datadog.IPPrefixesProcess?
        @Named("remote-configuration")
        public var remoteConfiguration: Datadog.IPPrefixesRemoteConfiguration?
        public var synthetics: Datadog.IPPrefixesSynthetics?
        @Named("synthetics-private-locations")
        public var syntheticsPrivateLocations: Datadog.IPPrefixesSyntheticsPrivateLocations?
        public var version: Int64?
        public var webhooks: Datadog.IPPrefixesWebhooks?

        public init(
            agents: Datadog.IPPrefixesAgents? = nil,
            api: Datadog.IPPrefixesAPI? = nil,
            apm: Datadog.IPPrefixesAPM? = nil,
            global: Datadog.IPPrefixesGlobal? = nil,
            logs: Datadog.IPPrefixesLogs? = nil,
            modified: String? = nil,
            orchestrator: Datadog.IPPrefixesOrchestrator? = nil,
            process: Datadog.IPPrefixesProcess? = nil,
            remoteConfiguration: Datadog.IPPrefixesRemoteConfiguration? = nil,
            synthetics: Datadog.IPPrefixesSynthetics? = nil,
            syntheticsPrivateLocations: Datadog.IPPrefixesSyntheticsPrivateLocations? = nil,
            version: Int64? = nil,
            webhooks: Datadog.IPPrefixesWebhooks? = nil
        ) {
            self.agents = agents
            self.api = api
            self.apm = apm
            self.global = global
            self.logs = logs
            self.modified = modified
            self.orchestrator = orchestrator
            self.process = process
            self.remoteConfiguration = remoteConfiguration
            self.synthetics = synthetics
            self.syntheticsPrivateLocations = syntheticsPrivateLocations
            self.version = version
            self.webhooks = webhooks
        }
    }
}
