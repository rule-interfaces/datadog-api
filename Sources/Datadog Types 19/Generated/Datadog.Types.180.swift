import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserTestResultData: Hashable, Sendable, JSON.Coded {
        @Named("browserType")
        public var browserType: String?
        @Named("browserVersion")
        public var browserVersion: String?
        public var device: Datadog.SyntheticsDevice?
        public var duration: Double?
        public var error: String?
        public var failure: Datadog.SyntheticsBrowserTestResultFailure?
        public var passed: Bool?
        @Named("receivedEmailCount")
        public var receivedEmailCount: Int64?
        @Named("startUrl")
        public var startUrl: String?
        @Named("stepDetails")
        public var stepDetails: [Datadog.SyntheticsStepDetail]?
        @Named("thumbnailsBucketKey")
        public var thumbnailsBucketKey: Bool?
        @Named("timeToInteractive")
        public var timeToInteractive: Double?

        public init(
            browserType: String? = nil,
            browserVersion: String? = nil,
            device: Datadog.SyntheticsDevice? = nil,
            duration: Double? = nil,
            error: String? = nil,
            failure: Datadog.SyntheticsBrowserTestResultFailure? = nil,
            passed: Bool? = nil,
            receivedEmailCount: Int64? = nil,
            startUrl: String? = nil,
            stepDetails: [Datadog.SyntheticsStepDetail]? = nil,
            thumbnailsBucketKey: Bool? = nil,
            timeToInteractive: Double? = nil
        ) {
            self.browserType = browserType
            self.browserVersion = browserVersion
            self.device = device
            self.duration = duration
            self.error = error
            self.failure = failure
            self.passed = passed
            self.receivedEmailCount = receivedEmailCount
            self.startUrl = startUrl
            self.stepDetails = stepDetails
            self.thumbnailsBucketKey = thumbnailsBucketKey
            self.timeToInteractive = timeToInteractive
        }
    }
}
