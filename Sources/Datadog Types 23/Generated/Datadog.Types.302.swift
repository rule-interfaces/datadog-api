public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultDetail: Hashable, Sendable, JSON.Coded {
        public var assertions: [Datadog.SyntheticsTestResultAssertionResult]?
        public var bucketKeys: Datadog.SyntheticsTestResultBucketKeys?
        public var callType: String?
        public var cert: Datadog.SyntheticsTestResultCertificate?
        public var compressedJsonDescriptor: String?
        public var compressedSteps: String?
        public var connectionOutcome: String?
        public var dnsResolution: Datadog.SyntheticsTestResultDnsResolution?
        public var duration: Double?
        public var exitedOnStepSuccess: Bool?
        public var failure: Datadog.SyntheticsTestResultFailure?
        public var finishedAt: Int64?
        public var handshake: Datadog.SyntheticsTestResultHandshake?
        public var id: String?
        public var initialId: String?
        public var isFastRetry: Bool?
        public var isLastRetry: Bool?
        public var netpath: Datadog.SyntheticsTestResultNetpath?
        public var netstats: Datadog.SyntheticsTestResultNetstats?
        public var ocsp: Datadog.SyntheticsTestResultOCSPResponse?
        public var ping: Datadog.SyntheticsTestResultTracerouteHop?
        public var receivedEmailCount: Int64?
        public var receivedMessage: String?
        public var request: Datadog.SyntheticsTestResultRequestInfo?
        public var resolvedIp: String?
        public var response: Datadog.SyntheticsTestResultResponseInfo?
        public var runType: Datadog.SyntheticsTestResultDetail.RunType?
        public var sentMessage: String?
        public var startUrl: String?
        public var startedAt: Int64?
        public var status: Datadog.SyntheticsTestResultDetail.Status?
        public var steps: [Datadog.SyntheticsTestResultStep]?
        public var timeToInteractive: Int64?
        public var timings: JSON?
        public var trace: Datadog.SyntheticsTestResultTrace?
        public var traceroute: [Datadog.SyntheticsTestResultTracerouteHop]?
        public var triggeredAt: Int64?
        public var tunnel: Bool?
        public var turns: [Datadog.SyntheticsTestResultTurn]?
        public var unhealthy: Bool?
        public var variables: Datadog.SyntheticsTestResultVariables?

        @inline(never)
        public init(
            assertions: [Datadog.SyntheticsTestResultAssertionResult]? = nil,
            bucketKeys: Datadog.SyntheticsTestResultBucketKeys? = nil,
            callType: String? = nil,
            cert: Datadog.SyntheticsTestResultCertificate? = nil,
            compressedJsonDescriptor: String? = nil,
            compressedSteps: String? = nil,
            connectionOutcome: String? = nil,
            dnsResolution: Datadog.SyntheticsTestResultDnsResolution? = nil,
            duration: Double? = nil,
            exitedOnStepSuccess: Bool? = nil,
            failure: Datadog.SyntheticsTestResultFailure? = nil,
            finishedAt: Int64? = nil,
            handshake: Datadog.SyntheticsTestResultHandshake? = nil,
            id: String? = nil,
            initialId: String? = nil,
            isFastRetry: Bool? = nil,
            isLastRetry: Bool? = nil,
            netpath: Datadog.SyntheticsTestResultNetpath? = nil,
            netstats: Datadog.SyntheticsTestResultNetstats? = nil,
            ocsp: Datadog.SyntheticsTestResultOCSPResponse? = nil,
            ping: Datadog.SyntheticsTestResultTracerouteHop? = nil,
            receivedEmailCount: Int64? = nil,
            receivedMessage: String? = nil,
            request: Datadog.SyntheticsTestResultRequestInfo? = nil,
            resolvedIp: String? = nil,
            response: Datadog.SyntheticsTestResultResponseInfo? = nil,
            runType: Datadog.SyntheticsTestResultDetail.RunType? = nil,
            sentMessage: String? = nil,
            startUrl: String? = nil,
            startedAt: Int64? = nil,
            status: Datadog.SyntheticsTestResultDetail.Status? = nil,
            steps: [Datadog.SyntheticsTestResultStep]? = nil,
            timeToInteractive: Int64? = nil,
            timings: JSON? = nil,
            trace: Datadog.SyntheticsTestResultTrace? = nil,
            traceroute: [Datadog.SyntheticsTestResultTracerouteHop]? = nil,
            triggeredAt: Int64? = nil,
            tunnel: Bool? = nil,
            turns: [Datadog.SyntheticsTestResultTurn]? = nil,
            unhealthy: Bool? = nil,
            variables: Datadog.SyntheticsTestResultVariables? = nil
        ) {
            self.assertions = assertions
            self.bucketKeys = bucketKeys
            self.callType = callType
            self.cert = cert
            self.compressedJsonDescriptor = compressedJsonDescriptor
            self.compressedSteps = compressedSteps
            self.connectionOutcome = connectionOutcome
            self.dnsResolution = dnsResolution
            self.duration = duration
            self.exitedOnStepSuccess = exitedOnStepSuccess
            self.failure = failure
            self.finishedAt = finishedAt
            self.handshake = handshake
            self.id = id
            self.initialId = initialId
            self.isFastRetry = isFastRetry
            self.isLastRetry = isLastRetry
            self.netpath = netpath
            self.netstats = netstats
            self.ocsp = ocsp
            self.ping = ping
            self.receivedEmailCount = receivedEmailCount
            self.receivedMessage = receivedMessage
            self.request = request
            self.resolvedIp = resolvedIp
            self.response = response
            self.runType = runType
            self.sentMessage = sentMessage
            self.startUrl = startUrl
            self.startedAt = startedAt
            self.status = status
            self.steps = steps
            self.timeToInteractive = timeToInteractive
            self.timings = timings
            self.trace = trace
            self.traceroute = traceroute
            self.triggeredAt = triggeredAt
            self.tunnel = tunnel
            self.turns = turns
            self.unhealthy = unhealthy
            self.variables = variables
        }
    }
}

extension Datadog.SyntheticsTestResultDetail.RunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "fast": .fast
            case "ci": .ci
            case "triggered": .triggered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .fast: "fast"
        case .ci: "ci"
        case .triggered: "triggered"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestResultDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "passed": .passed
            case "failed": .failed
            case "no_data": .noData
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .passed: "passed"
        case .failed: "failed"
        case .noData: "no_data"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestResultDetail {
    public enum RunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case fast
        case ci
        case triggered
        case other(String)
    }
}

extension Datadog.SyntheticsTestResultDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passed
        case failed
        case noData
        case other(String)
    }
}
