public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var device: Datadog.SyntheticsTestResultDevice?
        public var executionInfo: Datadog.SyntheticsTestResultExecutionInfo?
        public var finishedAt: Int64?
        public var location: Datadog.SyntheticsTestResultLocation?
        public var runType: Datadog.SyntheticsTestResultSummaryAttributes.RunType?
        public var startedAt: Int64?
        public var status: Datadog.SyntheticsTestResultSummaryAttributes.Status?
        public var stepsInfo: Datadog.SyntheticsTestResultStepsInfo?
        public var testSubType: Datadog.SyntheticsTestResultSummaryAttributes.TestSubType?
        public var testType: Datadog.SyntheticsTestResultSummaryAttributes.TestType?

        public init(
            device: Datadog.SyntheticsTestResultDevice? = nil,
            executionInfo: Datadog.SyntheticsTestResultExecutionInfo? = nil,
            finishedAt: Int64? = nil,
            location: Datadog.SyntheticsTestResultLocation? = nil,
            runType: Datadog.SyntheticsTestResultSummaryAttributes.RunType? = nil,
            startedAt: Int64? = nil,
            status: Datadog.SyntheticsTestResultSummaryAttributes.Status? = nil,
            stepsInfo: Datadog.SyntheticsTestResultStepsInfo? = nil,
            testSubType: Datadog.SyntheticsTestResultSummaryAttributes.TestSubType? = nil,
            testType: Datadog.SyntheticsTestResultSummaryAttributes.TestType? = nil
        ) {
            self.device = device
            self.executionInfo = executionInfo
            self.finishedAt = finishedAt
            self.location = location
            self.runType = runType
            self.startedAt = startedAt
            self.status = status
            self.stepsInfo = stepsInfo
            self.testSubType = testSubType
            self.testType = testType
        }
    }
}

extension Datadog.SyntheticsTestResultSummaryAttributes.RunType {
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

extension Datadog.SyntheticsTestResultSummaryAttributes.Status {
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

extension Datadog.SyntheticsTestResultSummaryAttributes.TestSubType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "grpc": .grpc
            case "http": .http
            case "icmp": .icmp
            case "mcp": .mcp
            case "multi": .multi
            case "ssl": .ssl
            case "tcp": .tcp
            case "udp": .udp
            case "websocket": .websocket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .grpc: "grpc"
        case .http: "http"
        case .icmp: "icmp"
        case .mcp: "mcp"
        case .multi: "multi"
        case .ssl: "ssl"
        case .tcp: "tcp"
        case .udp: "udp"
        case .websocket: "websocket"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestResultSummaryAttributes.TestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "browser": .browser
            case "mobile": .mobile
            case "network": .network
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .browser: "browser"
        case .mobile: "mobile"
        case .network: "network"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsTestResultSummaryAttributes {
    public enum RunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case fast
        case ci
        case triggered
        case other(String)
    }
}

extension Datadog.SyntheticsTestResultSummaryAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passed
        case failed
        case noData
        case other(String)
    }
}

extension Datadog.SyntheticsTestResultSummaryAttributes {
    public enum TestSubType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case grpc
        case http
        case icmp
        case mcp
        case multi
        case ssl
        case tcp
        case udp
        case websocket
        case other(String)
    }
}

extension Datadog.SyntheticsTestResultSummaryAttributes {
    public enum TestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case browser
        case mobile
        case network
        case other(String)
    }
}
