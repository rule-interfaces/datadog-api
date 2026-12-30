public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsFastTestResultDetail: Hashable, Sendable, JSON.Coded {
        public var assertions: [Datadog.SyntheticsTestResultAssertionResult]?
        public var callType: String?
        public var cert: Datadog.SyntheticsTestResultCertificate?
        public var duration: Double?
        public var failure: Datadog.SyntheticsTestResultFailure?
        public var finishedAt: Int64?
        public var id: String?
        public var isFastRetry: Bool?
        public var request: Datadog.SyntheticsTestResultRequestInfo?
        public var resolvedIp: String?
        public var response: Datadog.SyntheticsTestResultResponseInfo?
        public var runType: Datadog.SyntheticsFastTestResultDetail.RunType?
        public var startedAt: Int64?
        public var status: String?
        public var steps: [Datadog.SyntheticsTestResultStep]?
        public var timings: JSON?
        public var traceroute: [Datadog.SyntheticsTestResultTracerouteHop]?
        public var triggeredAt: Int64?
        public var tunnel: Bool?

        @inline(never)
        public init(
            assertions: [Datadog.SyntheticsTestResultAssertionResult]? = nil,
            callType: String? = nil,
            cert: Datadog.SyntheticsTestResultCertificate? = nil,
            duration: Double? = nil,
            failure: Datadog.SyntheticsTestResultFailure? = nil,
            finishedAt: Int64? = nil,
            id: String? = nil,
            isFastRetry: Bool? = nil,
            request: Datadog.SyntheticsTestResultRequestInfo? = nil,
            resolvedIp: String? = nil,
            response: Datadog.SyntheticsTestResultResponseInfo? = nil,
            runType: Datadog.SyntheticsFastTestResultDetail.RunType? = nil,
            startedAt: Int64? = nil,
            status: String? = nil,
            steps: [Datadog.SyntheticsTestResultStep]? = nil,
            timings: JSON? = nil,
            traceroute: [Datadog.SyntheticsTestResultTracerouteHop]? = nil,
            triggeredAt: Int64? = nil,
            tunnel: Bool? = nil
        ) {
            self.assertions = assertions
            self.callType = callType
            self.cert = cert
            self.duration = duration
            self.failure = failure
            self.finishedAt = finishedAt
            self.id = id
            self.isFastRetry = isFastRetry
            self.request = request
            self.resolvedIp = resolvedIp
            self.response = response
            self.runType = runType
            self.startedAt = startedAt
            self.status = status
            self.steps = steps
            self.timings = timings
            self.traceroute = traceroute
            self.triggeredAt = triggeredAt
            self.tunnel = tunnel
        }
    }
}

extension Datadog.SyntheticsFastTestResultDetail.RunType {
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

extension Datadog.SyntheticsFastTestResultDetail {
    public enum RunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case fast
        case ci
        case triggered
        case other(String)
    }
}
