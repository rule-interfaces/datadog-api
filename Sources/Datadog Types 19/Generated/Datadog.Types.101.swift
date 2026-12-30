import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1SyntheticsTestOptions: Hashable, Sendable, JSON.Coded {
        public var acceptSelfSigned: Bool?
        public var allowInsecure: Bool?
        public var bitsAiAutoInvestigate: Bool?
        @Named("blockedRequestPatterns")
        public var blockedRequestPatterns: [String]?
        @Named("captureNetworkPayloads")
        public var captureNetworkPayloads: Bool?
        @Named("checkCertificateRevocation")
        public var checkCertificateRevocation: Bool?
        public var ci: Datadog.SyntheticsTestCiOptions?
        public var deviceIds: [String]?
        @Named("disableAiaIntermediateFetching")
        public var disableAiaIntermediateFetching: Bool?
        @Named("disableCors")
        public var disableCors: Bool?
        @Named("disableCsp")
        public var disableCsp: Bool?
        @Named("enableProfiling")
        public var enableProfiling: Bool?
        @Named("enableSecurityTesting")
        public var enableSecurityTesting: Bool?
        public var followRedirects: Bool?
        @Named("httpVersion")
        public var httpVersion: Datadog.V1SyntheticsTestOptions.HttpVersion?
        @Named("ignoreServerCertificateError")
        public var ignoreServerCertificateError: Bool?
        public var ignoreCertificateValidation: Bool?
        @Named("initialNavigationTimeout")
        public var initialNavigationTimeout: Int64?
        public var minFailureDuration: Int64?
        public var minLocationFailed: Int64?
        public var monitorName: String?
        public var monitorOptions: Datadog.SyntheticsTestOptionsMonitorOptions?
        public var monitorPriority: Int32?
        @Named("noScreenshot")
        public var noScreenshot: Bool?
        public var restrictedRoles: [String]?
        public var retry: Datadog.SyntheticsTestOptionsRetry?
        @Named("rumSettings")
        public var rumSettings: Datadog.SyntheticsBrowserTestRumSettings?
        public var scheduling: Datadog.SyntheticsTestOptionsScheduling?
        public var tickEvery: Int64?

        public init(
            acceptSelfSigned: Bool? = nil,
            allowInsecure: Bool? = nil,
            bitsAiAutoInvestigate: Bool? = nil,
            blockedRequestPatterns: [String]? = nil,
            captureNetworkPayloads: Bool? = nil,
            checkCertificateRevocation: Bool? = nil,
            ci: Datadog.SyntheticsTestCiOptions? = nil,
            deviceIds: [String]? = nil,
            disableAiaIntermediateFetching: Bool? = nil,
            disableCors: Bool? = nil,
            disableCsp: Bool? = nil,
            enableProfiling: Bool? = nil,
            enableSecurityTesting: Bool? = nil,
            followRedirects: Bool? = nil,
            httpVersion: Datadog.V1SyntheticsTestOptions.HttpVersion? = nil,
            ignoreServerCertificateError: Bool? = nil,
            ignoreCertificateValidation: Bool? = nil,
            initialNavigationTimeout: Int64? = nil,
            minFailureDuration: Int64? = nil,
            minLocationFailed: Int64? = nil,
            monitorName: String? = nil,
            monitorOptions: Datadog.SyntheticsTestOptionsMonitorOptions? = nil,
            monitorPriority: Int32? = nil,
            noScreenshot: Bool? = nil,
            restrictedRoles: [String]? = nil,
            retry: Datadog.SyntheticsTestOptionsRetry? = nil,
            rumSettings: Datadog.SyntheticsBrowserTestRumSettings? = nil,
            scheduling: Datadog.SyntheticsTestOptionsScheduling? = nil,
            tickEvery: Int64? = nil
        ) {
            self.acceptSelfSigned = acceptSelfSigned
            self.allowInsecure = allowInsecure
            self.bitsAiAutoInvestigate = bitsAiAutoInvestigate
            self.blockedRequestPatterns = blockedRequestPatterns
            self.captureNetworkPayloads = captureNetworkPayloads
            self.checkCertificateRevocation = checkCertificateRevocation
            self.ci = ci
            self.deviceIds = deviceIds
            self.disableAiaIntermediateFetching = disableAiaIntermediateFetching
            self.disableCors = disableCors
            self.disableCsp = disableCsp
            self.enableProfiling = enableProfiling
            self.enableSecurityTesting = enableSecurityTesting
            self.followRedirects = followRedirects
            self.httpVersion = httpVersion
            self.ignoreServerCertificateError = ignoreServerCertificateError
            self.ignoreCertificateValidation = ignoreCertificateValidation
            self.initialNavigationTimeout = initialNavigationTimeout
            self.minFailureDuration = minFailureDuration
            self.minLocationFailed = minLocationFailed
            self.monitorName = monitorName
            self.monitorOptions = monitorOptions
            self.monitorPriority = monitorPriority
            self.noScreenshot = noScreenshot
            self.restrictedRoles = restrictedRoles
            self.retry = retry
            self.rumSettings = rumSettings
            self.scheduling = scheduling
            self.tickEvery = tickEvery
        }
    }
}

extension Datadog.V1SyntheticsTestOptions.HttpVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http1": .http1
            case "http2": .http2
            case "any": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http1: "http1"
        case .http2: "http2"
        case .any: "any"
        case .other(let value): value
        }
    }
}

extension Datadog.V1SyntheticsTestOptions {
    public enum HttpVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http1
        case http2
        case any
        case other(String)
    }
}
