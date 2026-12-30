public import Coder
public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchBanditV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregationWindowSeconds: Int64?
        public var bayesianPrior: Datadog.ExperimentsBanditBayesianPriorInputV2?
        public var datadogFlagConfiguration: Datadog.ExperimentsBanditFlagConfigurationInputV2?
        public var description: String?
        public var exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lookbackSeconds: Int64?
        public var metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var refreshScheduleId: String?
        public var scheduledEndAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tags: [String]?
        public var teams: [String]?
        public var variants: [Datadog.ExperimentsBanditVariantInputV2]?
        public var warmupSeconds: Int64?

        public init(
            aggregationWindowSeconds: Int64? = nil,
            bayesianPrior: Datadog.ExperimentsBanditBayesianPriorInputV2? = nil,
            datadogFlagConfiguration: Datadog.ExperimentsBanditFlagConfigurationInputV2? = nil,
            description: String? = nil,
            exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lookbackSeconds: Int64? = nil,
            metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            refreshScheduleId: String? = nil,
            scheduledEndAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tags: [String]? = nil,
            teams: [String]? = nil,
            variants: [Datadog.ExperimentsBanditVariantInputV2]? = nil,
            warmupSeconds: Int64? = nil
        ) {
            self.aggregationWindowSeconds = aggregationWindowSeconds
            self.bayesianPrior = bayesianPrior
            self.datadogFlagConfiguration = datadogFlagConfiguration
            self.description = description
            self.exposureSqlModelId = exposureSqlModelId
            self.lookbackSeconds = lookbackSeconds
            self.metricId = metricId
            self.name = name
            self.refreshScheduleId = refreshScheduleId
            self.scheduledEndAt = scheduledEndAt
            self.subjectTypeId = subjectTypeId
            self.tags = tags
            self.teams = teams
            self.variants = variants
            self.warmupSeconds = warmupSeconds
        }
    }
}
