public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationUpdateServiceSettingsRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var repositoryId: String
        public var serviceName: String
        public var autoTestRetriesEnabled: Bool?
        public var autoTestRetriesEnabledInherit: Bool?
        public var codeCoverageEnabled: Bool?
        public var codeCoverageEnabledInherit: Bool?
        public var earlyFlakeDetectionEnabled: Bool?
        public var earlyFlakeDetectionEnabledInherit: Bool?
        public var env: String?
        public var failedTestReplayEnabled: Bool?
        public var failedTestReplayEnabledInherit: Bool?
        public var prCommentsEnabled: Bool?
        public var testImpactAnalysisEnabled: Bool?
        public var testImpactAnalysisEnabledInherit: Bool?

        public init(
            repositoryId: String,
            serviceName: String,
            autoTestRetriesEnabled: Bool? = nil,
            autoTestRetriesEnabledInherit: Bool? = nil,
            codeCoverageEnabled: Bool? = nil,
            codeCoverageEnabledInherit: Bool? = nil,
            earlyFlakeDetectionEnabled: Bool? = nil,
            earlyFlakeDetectionEnabledInherit: Bool? = nil,
            env: String? = nil,
            failedTestReplayEnabled: Bool? = nil,
            failedTestReplayEnabledInherit: Bool? = nil,
            prCommentsEnabled: Bool? = nil,
            testImpactAnalysisEnabled: Bool? = nil,
            testImpactAnalysisEnabledInherit: Bool? = nil
        ) {
            self.repositoryId = repositoryId
            self.serviceName = serviceName
            self.autoTestRetriesEnabled = autoTestRetriesEnabled
            self.autoTestRetriesEnabledInherit = autoTestRetriesEnabledInherit
            self.codeCoverageEnabled = codeCoverageEnabled
            self.codeCoverageEnabledInherit = codeCoverageEnabledInherit
            self.earlyFlakeDetectionEnabled = earlyFlakeDetectionEnabled
            self.earlyFlakeDetectionEnabledInherit = earlyFlakeDetectionEnabledInherit
            self.env = env
            self.failedTestReplayEnabled = failedTestReplayEnabled
            self.failedTestReplayEnabledInherit = failedTestReplayEnabledInherit
            self.prCommentsEnabled = prCommentsEnabled
            self.testImpactAnalysisEnabled = testImpactAnalysisEnabled
            self.testImpactAnalysisEnabledInherit = testImpactAnalysisEnabledInherit
        }
    }
}
