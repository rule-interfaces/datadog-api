public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestAttributes: Hashable, Sendable, JSON.Coded {
        public var attemptToFixId: String?
        public var codeowners: [String]?
        public var envs: [String]?
        public var firstFlakedBranch: String?
        public var firstFlakedSha: String?
        public var firstFlakedTs: Int64?
        public var flakyCategory: String?
        public var flakyState: Datadog.FlakyTestAttributes.FlakyState?
        public var history: [Datadog.FlakyTestHistory]?
        public var impactLevel: Datadog.FlakyTestAttributes.ImpactLevel?
        public var impactScore: Double?
        public var isSuspectedFlaky: Bool?
        public var lastFlakedBranch: String?
        public var lastFlakedSha: String?
        public var lastFlakedTs: Int64?
        public var module: String?
        public var name: String?
        public var pipelineStats: Datadog.FlakyTestPipelineStats?
        public var services: [String]?
        public var suite: String?
        public var testRunMetadata: Datadog.FlakyTestRunMetadata?
        public var testStats: Datadog.FlakyTestStats?

        public init(
            attemptToFixId: String? = nil,
            codeowners: [String]? = nil,
            envs: [String]? = nil,
            firstFlakedBranch: String? = nil,
            firstFlakedSha: String? = nil,
            firstFlakedTs: Int64? = nil,
            flakyCategory: String? = nil,
            flakyState: Datadog.FlakyTestAttributes.FlakyState? = nil,
            history: [Datadog.FlakyTestHistory]? = nil,
            impactLevel: Datadog.FlakyTestAttributes.ImpactLevel? = nil,
            impactScore: Double? = nil,
            isSuspectedFlaky: Bool? = nil,
            lastFlakedBranch: String? = nil,
            lastFlakedSha: String? = nil,
            lastFlakedTs: Int64? = nil,
            module: String? = nil,
            name: String? = nil,
            pipelineStats: Datadog.FlakyTestPipelineStats? = nil,
            services: [String]? = nil,
            suite: String? = nil,
            testRunMetadata: Datadog.FlakyTestRunMetadata? = nil,
            testStats: Datadog.FlakyTestStats? = nil
        ) {
            self.attemptToFixId = attemptToFixId
            self.codeowners = codeowners
            self.envs = envs
            self.firstFlakedBranch = firstFlakedBranch
            self.firstFlakedSha = firstFlakedSha
            self.firstFlakedTs = firstFlakedTs
            self.flakyCategory = flakyCategory
            self.flakyState = flakyState
            self.history = history
            self.impactLevel = impactLevel
            self.impactScore = impactScore
            self.isSuspectedFlaky = isSuspectedFlaky
            self.lastFlakedBranch = lastFlakedBranch
            self.lastFlakedSha = lastFlakedSha
            self.lastFlakedTs = lastFlakedTs
            self.module = module
            self.name = name
            self.pipelineStats = pipelineStats
            self.services = services
            self.suite = suite
            self.testRunMetadata = testRunMetadata
            self.testStats = testStats
        }
    }
}

extension Datadog.FlakyTestAttributes.FlakyState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "fixed": .fixed
            case "quarantined": .quarantined
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .fixed: "fixed"
        case .quarantined: "quarantined"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Datadog.FlakyTestAttributes.ImpactLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Datadog.FlakyTestAttributes {
    public enum FlakyState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case fixed
        case quarantined
        case disabled
        case other(String)
    }
}

extension Datadog.FlakyTestAttributes {
    public enum ImpactLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
