public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultStep: Hashable, Sendable, JSON.Coded {
        public var allowFailure: Bool?
        public var apiTest: JSON?
        public var assertionResult: Datadog.SyntheticsTestResultStepAssertionResult?
        public var assertions: [Datadog.SyntheticsTestResultAssertionResult]?
        public var blockedRequestsUrls: [String]?
        public var bounds: Datadog.SyntheticsTestResultBounds?
        public var browserErrors: [Datadog.SyntheticsTestResultBrowserError]?
        public var bucketKeys: Datadog.SyntheticsTestResultBucketKeys?
        public var cdnResources: [Datadog.SyntheticsTestResultCdnResource]?
        public var clickType: String?
        public var compressedJsonDescriptor: String?
        public var config: JSON?
        public var description: String?
        public var duration: Double?
        public var elementDescription: String?
        public var elementUpdates: Datadog.SyntheticsTestResultStepElementUpdates?
        public var extractedValue: Datadog.SyntheticsTestResultVariable?
        public var failure: Datadog.SyntheticsTestResultFailure?
        public var httpResults: [Datadog.SyntheticsTestResultAssertionResult]?
        public var id: String?
        public var isCritical: Bool?
        public var javascriptCustomAssertionCode: Bool?
        public var locateElementDuration: Double?
        public var name: String?
        public var request: Datadog.SyntheticsTestResultRequestInfo?
        public var response: Datadog.SyntheticsTestResultResponseInfo?
        public var retries: [Datadog.SyntheticsTestResultStep]?
        public var retryCount: Int64?
        public var rumContext: Datadog.SyntheticsTestResultRumContext?
        public var startedAt: Int64?
        public var status: String?
        public var subStep: Datadog.SyntheticsTestResultSubStep?
        public var subTest: Datadog.SyntheticsTestResultSubTest?
        public var subtype: String?
        public var tabs: [Datadog.SyntheticsTestResultTab]?
        public var timings: JSON?
        public var tunnel: Bool?
        public var type: String?
        public var url: String?
        public var value: JSON?
        public var variables: Datadog.SyntheticsTestResultVariables?
        public var vitalsMetrics: [Datadog.SyntheticsTestResultVitalsMetrics]?
        public var warnings: [Datadog.SyntheticsTestResultWarning]?

        @inline(never)
        public init(
            allowFailure: Bool? = nil,
            apiTest: JSON? = nil,
            assertionResult: Datadog.SyntheticsTestResultStepAssertionResult? = nil,
            assertions: [Datadog.SyntheticsTestResultAssertionResult]? = nil,
            blockedRequestsUrls: [String]? = nil,
            bounds: Datadog.SyntheticsTestResultBounds? = nil,
            browserErrors: [Datadog.SyntheticsTestResultBrowserError]? = nil,
            bucketKeys: Datadog.SyntheticsTestResultBucketKeys? = nil,
            cdnResources: [Datadog.SyntheticsTestResultCdnResource]? = nil,
            clickType: String? = nil,
            compressedJsonDescriptor: String? = nil,
            config: JSON? = nil,
            description: String? = nil,
            duration: Double? = nil,
            elementDescription: String? = nil,
            elementUpdates: Datadog.SyntheticsTestResultStepElementUpdates? = nil,
            extractedValue: Datadog.SyntheticsTestResultVariable? = nil,
            failure: Datadog.SyntheticsTestResultFailure? = nil,
            httpResults: [Datadog.SyntheticsTestResultAssertionResult]? = nil,
            id: String? = nil,
            isCritical: Bool? = nil,
            javascriptCustomAssertionCode: Bool? = nil,
            locateElementDuration: Double? = nil,
            name: String? = nil,
            request: Datadog.SyntheticsTestResultRequestInfo? = nil,
            response: Datadog.SyntheticsTestResultResponseInfo? = nil,
            retries: [Datadog.SyntheticsTestResultStep]? = nil,
            retryCount: Int64? = nil,
            rumContext: Datadog.SyntheticsTestResultRumContext? = nil,
            startedAt: Int64? = nil,
            status: String? = nil,
            subStep: Datadog.SyntheticsTestResultSubStep? = nil,
            subTest: Datadog.SyntheticsTestResultSubTest? = nil,
            subtype: String? = nil,
            tabs: [Datadog.SyntheticsTestResultTab]? = nil,
            timings: JSON? = nil,
            tunnel: Bool? = nil,
            type: String? = nil,
            url: String? = nil,
            value: JSON? = nil,
            variables: Datadog.SyntheticsTestResultVariables? = nil,
            vitalsMetrics: [Datadog.SyntheticsTestResultVitalsMetrics]? = nil,
            warnings: [Datadog.SyntheticsTestResultWarning]? = nil
        ) {
            self.allowFailure = allowFailure
            self.apiTest = apiTest
            self.assertionResult = assertionResult
            self.assertions = assertions
            self.blockedRequestsUrls = blockedRequestsUrls
            self.bounds = bounds
            self.browserErrors = browserErrors
            self.bucketKeys = bucketKeys
            self.cdnResources = cdnResources
            self.clickType = clickType
            self.compressedJsonDescriptor = compressedJsonDescriptor
            self.config = config
            self.description = description
            self.duration = duration
            self.elementDescription = elementDescription
            self.elementUpdates = elementUpdates
            self.extractedValue = extractedValue
            self.failure = failure
            self.httpResults = httpResults
            self.id = id
            self.isCritical = isCritical
            self.javascriptCustomAssertionCode = javascriptCustomAssertionCode
            self.locateElementDuration = locateElementDuration
            self.name = name
            self.request = request
            self.response = response
            self.retries = retries
            self.retryCount = retryCount
            self.rumContext = rumContext
            self.startedAt = startedAt
            self.status = status
            self.subStep = subStep
            self.subTest = subTest
            self.subtype = subtype
            self.tabs = tabs
            self.timings = timings
            self.tunnel = tunnel
            self.type = type
            self.url = url
            self.value = value
            self.variables = variables
            self.vitalsMetrics = vitalsMetrics
            self.warnings = warnings
        }
    }
}
