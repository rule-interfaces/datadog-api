public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultBucketKeys: Hashable, Sendable, JSON.Coded {
        public var afterStepScreenshot: String?
        public var afterTurnScreenshot: String?
        public var artifacts: String?
        public var beforeStepScreenshot: String?
        public var beforeTurnScreenshot: String?
        public var crashReport: String?
        public var deviceLogs: String?
        public var emailMessages: [String]?
        public var screenshot: String?
        public var snapshot: String?
        public var source: String?

        public init(
            afterStepScreenshot: String? = nil,
            afterTurnScreenshot: String? = nil,
            artifacts: String? = nil,
            beforeStepScreenshot: String? = nil,
            beforeTurnScreenshot: String? = nil,
            crashReport: String? = nil,
            deviceLogs: String? = nil,
            emailMessages: [String]? = nil,
            screenshot: String? = nil,
            snapshot: String? = nil,
            source: String? = nil
        ) {
            self.afterStepScreenshot = afterStepScreenshot
            self.afterTurnScreenshot = afterTurnScreenshot
            self.artifacts = artifacts
            self.beforeStepScreenshot = beforeStepScreenshot
            self.beforeTurnScreenshot = beforeTurnScreenshot
            self.crashReport = crashReport
            self.deviceLogs = deviceLogs
            self.emailMessages = emailMessages
            self.screenshot = screenshot
            self.snapshot = snapshot
            self.source = source
        }
    }
}
