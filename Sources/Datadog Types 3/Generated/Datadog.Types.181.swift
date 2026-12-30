public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.Status
        public var title: String
        public var type: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.TypeValue
        public var message: String?
        public var metricId: String?
        public var skippedReason: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.SkippedReason?

        public init(
            status: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.Status,
            title: String,
            type: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.TypeValue,
            message: String? = nil,
            metricId: String? = nil,
            skippedReason: Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.SkippedReason? = nil
        ) {
            self.status = status
            self.title = title
            self.type = type
            self.message = message
            self.metricId = metricId
            self.skippedReason = skippedReason
        }
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.SkippedReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_ASSIGNMENTS": .noAssignments
            case "NO_DIMENSIONAL_DATA": .noDimensionalData
            case "NO_METRIC_DATA": .noMetricData
            case "ZERO_VARIANCE": .zeroVariance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noAssignments: "NO_ASSIGNMENTS"
        case .noDimensionalData: "NO_DIMENSIONAL_DATA"
        case .noMetricData: "NO_METRIC_DATA"
        case .zeroVariance: "ZERO_VARIANCE"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASS": .pass
            case "FAIL": .fail
            case "WARN": .warn
            case "ERROR": .error
            case "SKIPPED": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "PASS"
        case .fail: "FAIL"
        case .warn: "WARN"
        case .error: "ERROR"
        case .skipped: "SKIPPED"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPERIMENT_HAS_ASSIGNMENTS": .experimentHasAssignments
            case "METRIC_HAS_DATA": .metricHasData
            case "ASSIGNMENT_IMBALANCE": .assignmentImbalance
            case "METRIC_WINSORIZE_ZERO": .metricWinsorizeZero
            case "PRE_EXPERIMENT_IMBALANCE": .preExperimentImbalance
            case "MIXED_ASSIGNMENTS": .mixedAssignments
            case "DIMENSIONAL_ASSIGNMENT_IMBALANCE": .dimensionalAssignmentImbalance
            case "FLAG_HAS_EVALUATIONS": .flagHasEvaluations
            case "IMPLAUSIBLE_PRIOR": .implausiblePrior
            case "DIMENSIONAL_DEGRADATION": .dimensionalDegradation
            case "PIPELINE_STATUS": .pipelineStatus
            case "MAPPED_ANALYSIS_CONFIGURATION": .mappedAnalysisConfiguration
            case "MAPPED_ANALYSIS_COVERAGE": .mappedAnalysisCoverage
            case "MAPPED_ANALYSIS_COLLISIONS": .mappedAnalysisCollisions
            case "MAPPED_ANALYSIS_FANOUT": .mappedAnalysisFanout
            case "MAPPED_ANALYSIS_CHANGE": .mappedAnalysisChange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .experimentHasAssignments: "EXPERIMENT_HAS_ASSIGNMENTS"
        case .metricHasData: "METRIC_HAS_DATA"
        case .assignmentImbalance: "ASSIGNMENT_IMBALANCE"
        case .metricWinsorizeZero: "METRIC_WINSORIZE_ZERO"
        case .preExperimentImbalance: "PRE_EXPERIMENT_IMBALANCE"
        case .mixedAssignments: "MIXED_ASSIGNMENTS"
        case .dimensionalAssignmentImbalance: "DIMENSIONAL_ASSIGNMENT_IMBALANCE"
        case .flagHasEvaluations: "FLAG_HAS_EVALUATIONS"
        case .implausiblePrior: "IMPLAUSIBLE_PRIOR"
        case .dimensionalDegradation: "DIMENSIONAL_DEGRADATION"
        case .pipelineStatus: "PIPELINE_STATUS"
        case .mappedAnalysisConfiguration: "MAPPED_ANALYSIS_CONFIGURATION"
        case .mappedAnalysisCoverage: "MAPPED_ANALYSIS_COVERAGE"
        case .mappedAnalysisCollisions: "MAPPED_ANALYSIS_COLLISIONS"
        case .mappedAnalysisFanout: "MAPPED_ANALYSIS_FANOUT"
        case .mappedAnalysisChange: "MAPPED_ANALYSIS_CHANGE"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems {
    public enum SkippedReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noAssignments
        case noDimensionalData
        case noMetricData
        case zeroVariance
        case other(String)
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case fail
        case warn
        case error
        case skipped
        case other(String)
    }
}

extension Datadog.ExperimentsExperimentDiagnosticsV2DTODataAttributesDiagnosticsItems {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case experimentHasAssignments
        case metricHasData
        case assignmentImbalance
        case metricWinsorizeZero
        case preExperimentImbalance
        case mixedAssignments
        case dimensionalAssignmentImbalance
        case flagHasEvaluations
        case implausiblePrior
        case dimensionalDegradation
        case pipelineStatus
        case mappedAnalysisConfiguration
        case mappedAnalysisCoverage
        case mappedAnalysisCollisions
        case mappedAnalysisFanout
        case mappedAnalysisChange
        case other(String)
    }
}
