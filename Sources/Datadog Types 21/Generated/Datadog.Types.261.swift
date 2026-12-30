public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSampleAttributes: Hashable, Sendable, JSON.Coded {
        public var errorStack: Datadog.IssueSampleErrorStack
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var applicationId: String?
        public var biases: [Datadog.IssueSampleAttributes.Biases]?
        public var buildId: String?
        public var bundleVersion: String?
        public var dataSource: Datadog.IssueSampleAttributes.DataSource?
        public var debugId: String?
        public var debugInfoCaptured: Bool?
        public var errorSourceType: String?
        public var event: JSON?
        public var gitCommitSha: String?
        public var gitRepositoryId: String?
        public var gitRepositoryUrl: String?
        public var hasSessionReplay: Bool?
        public var language: String?
        public var links: [Datadog.IssueSampleFrameLink]?
        public var osName: String?
        public var service: String?
        public var sessionId: String?
        public var sessionReplayUrl: String?
        public var snapshotId: String?
        public var spanId: String?
        public var traceId: String?
        public var variant: String?
        public var version: String?
        public var viewId: String?

        public init(
            errorStack: Datadog.IssueSampleErrorStack,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            applicationId: String? = nil,
            biases: [Datadog.IssueSampleAttributes.Biases]? = nil,
            buildId: String? = nil,
            bundleVersion: String? = nil,
            dataSource: Datadog.IssueSampleAttributes.DataSource? = nil,
            debugId: String? = nil,
            debugInfoCaptured: Bool? = nil,
            errorSourceType: String? = nil,
            event: JSON? = nil,
            gitCommitSha: String? = nil,
            gitRepositoryId: String? = nil,
            gitRepositoryUrl: String? = nil,
            hasSessionReplay: Bool? = nil,
            language: String? = nil,
            links: [Datadog.IssueSampleFrameLink]? = nil,
            osName: String? = nil,
            service: String? = nil,
            sessionId: String? = nil,
            sessionReplayUrl: String? = nil,
            snapshotId: String? = nil,
            spanId: String? = nil,
            traceId: String? = nil,
            variant: String? = nil,
            version: String? = nil,
            viewId: String? = nil
        ) {
            self.errorStack = errorStack
            self.timestamp = timestamp
            self.applicationId = applicationId
            self.biases = biases
            self.buildId = buildId
            self.bundleVersion = bundleVersion
            self.dataSource = dataSource
            self.debugId = debugId
            self.debugInfoCaptured = debugInfoCaptured
            self.errorSourceType = errorSourceType
            self.event = event
            self.gitCommitSha = gitCommitSha
            self.gitRepositoryId = gitRepositoryId
            self.gitRepositoryUrl = gitRepositoryUrl
            self.hasSessionReplay = hasSessionReplay
            self.language = language
            self.links = links
            self.osName = osName
            self.service = service
            self.sessionId = sessionId
            self.sessionReplayUrl = sessionReplayUrl
            self.snapshotId = snapshotId
            self.spanId = spanId
            self.traceId = traceId
            self.variant = variant
            self.version = version
            self.viewId = viewId
        }
    }
}

extension Datadog.IssueSampleAttributes.Biases {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "latest": .latest
            case "git_metadata": .gitMetadata
            case "trace": .trace
            case "session_replay": .sessionReplay
            case "exception_replay": .exceptionReplay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .latest: "latest"
        case .gitMetadata: "git_metadata"
        case .trace: "trace"
        case .sessionReplay: "session_replay"
        case .exceptionReplay: "exception_replay"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueSampleAttributes.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APM": .apm
            case "LOGS": .logs
            case "RUM": .rum
            case "LLMOBS": .llmobs
            case "SYNTHETICS": .synthetics
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apm: "APM"
        case .logs: "LOGS"
        case .rum: "RUM"
        case .llmobs: "LLMOBS"
        case .synthetics: "SYNTHETICS"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Datadog.IssueSampleAttributes {
    public enum Biases: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case latest
        case gitMetadata
        case trace
        case sessionReplay
        case exceptionReplay
        case other(String)
    }
}

extension Datadog.IssueSampleAttributes {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apm
        case logs
        case rum
        case llmobs
        case synthetics
        case none
        case other(String)
    }
}
