public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationLineageProcess: Hashable, Sendable, JSON.Coded {
        public var isAlertProcess: Bool
        public var processId: String
        public var commandLine: String?
        public var imagePath: String?
        public var parentProcessId: String?
        public var parentStartTime: String?
        public var pid: Int64?
        public var startTime: String?
        public var step: String?
        public var verdict: Datadog.SecurityAgentInvestigationLineageProcess.Verdict?

        public init(
            isAlertProcess: Bool,
            processId: String,
            commandLine: String? = nil,
            imagePath: String? = nil,
            parentProcessId: String? = nil,
            parentStartTime: String? = nil,
            pid: Int64? = nil,
            startTime: String? = nil,
            step: String? = nil,
            verdict: Datadog.SecurityAgentInvestigationLineageProcess.Verdict? = nil
        ) {
            self.isAlertProcess = isAlertProcess
            self.processId = processId
            self.commandLine = commandLine
            self.imagePath = imagePath
            self.parentProcessId = parentProcessId
            self.parentStartTime = parentStartTime
            self.pid = pid
            self.startTime = startTime
            self.step = step
            self.verdict = verdict
        }
    }
}

extension Datadog.SecurityAgentInvestigationLineageProcess.Verdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "benign": .benign
            case "suspicious": .suspicious
            case "uninvestigated": .uninvestigated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .benign: "benign"
        case .suspicious: "suspicious"
        case .uninvestigated: "uninvestigated"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityAgentInvestigationLineageProcess {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case benign
        case suspicious
        case uninvestigated
        case other(String)
    }
}
