public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseInsight: Hashable, Sendable, JSON.Coded {
        public var ref: String
        public var resourceId: String
        public var type: Datadog.CaseInsight.TypeValue

        public init(ref: String, resourceId: String, type: Datadog.CaseInsight.TypeValue) {
            self.ref = ref
            self.resourceId = resourceId
            self.type = type
        }
    }
}

extension Datadog.CaseInsight.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SECURITY_SIGNAL": .securitySignal
            case "MONITOR": .monitor
            case "EVENT_CORRELATION": .eventCorrelation
            case "ERROR_TRACKING": .errorTracking
            case "CLOUD_COST_RECOMMENDATION": .cloudCostRecommendation
            case "INCIDENT": .incident
            case "SENSITIVE_DATA_SCANNER_ISSUE": .sensitiveDataScannerIssue
            case "EVENT": .event
            case "WATCHDOG_STORY": .watchdogStory
            case "WIDGET": .widget
            case "SECURITY_FINDING": .securityFinding
            case "INSIGHT_SCORECARD_CAMPAIGN": .insightScorecardCampaign
            case "RESOURCE_POLICY": .resourcePolicy
            case "APM_RECOMMENDATION": .apmRecommendation
            case "SCM_URL": .scmUrl
            case "PROFILING_DOWNSIZING_EXPERIMENT": .profilingDownsizingExperiment
            case "EXTERNAL_URL": .externalUrl
            case "GOVERNANCE": .governance
            case "DD_DEFAULT": .ddDefault
            case "REMEDIATION_GROUP": .remediationGroup
            case "RUM_RECOMMENDATION": .rumRecommendation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .securitySignal: "SECURITY_SIGNAL"
        case .monitor: "MONITOR"
        case .eventCorrelation: "EVENT_CORRELATION"
        case .errorTracking: "ERROR_TRACKING"
        case .cloudCostRecommendation: "CLOUD_COST_RECOMMENDATION"
        case .incident: "INCIDENT"
        case .sensitiveDataScannerIssue: "SENSITIVE_DATA_SCANNER_ISSUE"
        case .event: "EVENT"
        case .watchdogStory: "WATCHDOG_STORY"
        case .widget: "WIDGET"
        case .securityFinding: "SECURITY_FINDING"
        case .insightScorecardCampaign: "INSIGHT_SCORECARD_CAMPAIGN"
        case .resourcePolicy: "RESOURCE_POLICY"
        case .apmRecommendation: "APM_RECOMMENDATION"
        case .scmUrl: "SCM_URL"
        case .profilingDownsizingExperiment: "PROFILING_DOWNSIZING_EXPERIMENT"
        case .externalUrl: "EXTERNAL_URL"
        case .governance: "GOVERNANCE"
        case .ddDefault: "DD_DEFAULT"
        case .remediationGroup: "REMEDIATION_GROUP"
        case .rumRecommendation: "RUM_RECOMMENDATION"
        case .other(let value): value
        }
    }
}

extension Datadog.CaseInsight {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case securitySignal
        case monitor
        case eventCorrelation
        case errorTracking
        case cloudCostRecommendation
        case incident
        case sensitiveDataScannerIssue
        case event
        case watchdogStory
        case widget
        case securityFinding
        case insightScorecardCampaign
        case resourcePolicy
        case apmRecommendation
        case scmUrl
        case profilingDownsizingExperiment
        case externalUrl
        case governance
        case ddDefault
        case remediationGroup
        case rumRecommendation
        case other(String)
    }
}
