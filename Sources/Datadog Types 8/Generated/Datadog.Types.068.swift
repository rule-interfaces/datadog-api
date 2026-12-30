public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationServiceSettingsAttributes: Hashable, Sendable, JSON.Coded {
        public var autoTestRetriesEnabled: Bool?
        public var autoTestRetriesEnabledIsOverridden: Bool?
        public var codeCoverageEnabled: Bool?
        public var codeCoverageEnabledIsOverridden: Bool?
        public var earlyFlakeDetectionEnabled: Bool?
        public var earlyFlakeDetectionEnabledIsOverridden: Bool?
        public var env: String?
        public var failedTestReplayEnabled: Bool?
        public var failedTestReplayEnabledIsOverridden: Bool?
        public var prCommentsEnabled: Bool?
        public var repositoryId: String?
        public var serviceName: String?
        public var testImpactAnalysisEnabled: Bool?
        public var testImpactAnalysisEnabledIsOverridden: Bool?

        public init(
            autoTestRetriesEnabled: Bool? = nil,
            autoTestRetriesEnabledIsOverridden: Bool? = nil,
            codeCoverageEnabled: Bool? = nil,
            codeCoverageEnabledIsOverridden: Bool? = nil,
            earlyFlakeDetectionEnabled: Bool? = nil,
            earlyFlakeDetectionEnabledIsOverridden: Bool? = nil,
            env: String? = nil,
            failedTestReplayEnabled: Bool? = nil,
            failedTestReplayEnabledIsOverridden: Bool? = nil,
            prCommentsEnabled: Bool? = nil,
            repositoryId: String? = nil,
            serviceName: String? = nil,
            testImpactAnalysisEnabled: Bool? = nil,
            testImpactAnalysisEnabledIsOverridden: Bool? = nil
        ) {
            self.autoTestRetriesEnabled = autoTestRetriesEnabled
            self.autoTestRetriesEnabledIsOverridden = autoTestRetriesEnabledIsOverridden
            self.codeCoverageEnabled = codeCoverageEnabled
            self.codeCoverageEnabledIsOverridden = codeCoverageEnabledIsOverridden
            self.earlyFlakeDetectionEnabled = earlyFlakeDetectionEnabled
            self.earlyFlakeDetectionEnabledIsOverridden = earlyFlakeDetectionEnabledIsOverridden
            self.env = env
            self.failedTestReplayEnabled = failedTestReplayEnabled
            self.failedTestReplayEnabledIsOverridden = failedTestReplayEnabledIsOverridden
            self.prCommentsEnabled = prCommentsEnabled
            self.repositoryId = repositoryId
            self.serviceName = serviceName
            self.testImpactAnalysisEnabled = testImpactAnalysisEnabled
            self.testImpactAnalysisEnabledIsOverridden = testImpactAnalysisEnabledIsOverridden
        }
    }
}
