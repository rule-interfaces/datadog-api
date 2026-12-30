public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentDiagnosticsV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var diagnostics: [Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems]
        public var state: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributes.State
        public var evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var result: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributes.Result?

        public init(
            diagnostics: [Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems],
            state: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributes.State,
            evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            result: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributes.Result? = nil
        ) {
            self.diagnostics = diagnostics
            self.state = state
            self.evaluatedAt = evaluatedAt
            self.result = result
        }
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributes.Result {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASS": .pass
            case "FAIL": .fail
            case "WARN": .warn
            case "NO_DATA": .noData
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "PASS"
        case .fail: "FAIL"
        case .warn: "WARN"
        case .noData: "NO_DATA"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_STARTED": .notStarted
            case "RUNNING": .running
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notStarted: "NOT_STARTED"
        case .running: "RUNNING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributes {
    public enum Result: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case warn
        case noData
        case other(String)
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notStarted
        case running
        case completed
        case failed
        case other(String)
    }
}
