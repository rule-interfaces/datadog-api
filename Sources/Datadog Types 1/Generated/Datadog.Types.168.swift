import Coder_Macros
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityServiceAttributes: Hashable, Sendable, JSON.Coded {
        public var agentVersions: [String]
        public var appType: String
        public var asmThreatCompatible: Bool
        public var backendWafEventCount: Int64
        public var businessLogic: [String]
        public var color: String
        public var env: String
        public var eventCount: Int64
        public var eventTrend: [Int64]
        public var hasAppsecEnabled: Bool
        public var hits: Int64
        public var iastProductActivation: Bool
        public var iastProductCompatibility: String
        public var iastProductCompatibilityReasons: [String]
        public var languages: [String]
        public var lastIngestedSpans: Int64
        public var rcCapabilities: [String]
        public var recommendedBusinessLogic: [String]
        public var riskProductActivation: Bool
        public var riskProductCompatibility: String
        public var riskProductCompatibilityReasons: [String]
        public var rulesVersion: [String]
        public var service: String
        public var signalCount: Int64
        public var signalTrend: [Int64]
        public var source: [String]
        public var teams: [String]
        public var tracerVersions: [String]
        @Named("vm-activation")
        public var vmActivation: String
        public var vulnCriticalCount: Int64
        public var vulnHighCount: Int64
        public var withoutFilterServices: Int64

        public init(
            agentVersions: [String],
            appType: String,
            asmThreatCompatible: Bool,
            backendWafEventCount: Int64,
            businessLogic: [String],
            color: String,
            env: String,
            eventCount: Int64,
            eventTrend: [Int64],
            hasAppsecEnabled: Bool,
            hits: Int64,
            iastProductActivation: Bool,
            iastProductCompatibility: String,
            iastProductCompatibilityReasons: [String],
            languages: [String],
            lastIngestedSpans: Int64,
            rcCapabilities: [String],
            recommendedBusinessLogic: [String],
            riskProductActivation: Bool,
            riskProductCompatibility: String,
            riskProductCompatibilityReasons: [String],
            rulesVersion: [String],
            service: String,
            signalCount: Int64,
            signalTrend: [Int64],
            source: [String],
            teams: [String],
            tracerVersions: [String],
            vmActivation: String,
            vulnCriticalCount: Int64,
            vulnHighCount: Int64,
            withoutFilterServices: Int64
        ) {
            self.agentVersions = agentVersions
            self.appType = appType
            self.asmThreatCompatible = asmThreatCompatible
            self.backendWafEventCount = backendWafEventCount
            self.businessLogic = businessLogic
            self.color = color
            self.env = env
            self.eventCount = eventCount
            self.eventTrend = eventTrend
            self.hasAppsecEnabled = hasAppsecEnabled
            self.hits = hits
            self.iastProductActivation = iastProductActivation
            self.iastProductCompatibility = iastProductCompatibility
            self.iastProductCompatibilityReasons = iastProductCompatibilityReasons
            self.languages = languages
            self.lastIngestedSpans = lastIngestedSpans
            self.rcCapabilities = rcCapabilities
            self.recommendedBusinessLogic = recommendedBusinessLogic
            self.riskProductActivation = riskProductActivation
            self.riskProductCompatibility = riskProductCompatibility
            self.riskProductCompatibilityReasons = riskProductCompatibilityReasons
            self.rulesVersion = rulesVersion
            self.service = service
            self.signalCount = signalCount
            self.signalTrend = signalTrend
            self.source = source
            self.teams = teams
            self.tracerVersions = tracerVersions
            self.vmActivation = vmActivation
            self.vulnCriticalCount = vulnCriticalCount
            self.vulnHighCount = vulnHighCount
            self.withoutFilterServices = withoutFilterServices
        }
    }
}
