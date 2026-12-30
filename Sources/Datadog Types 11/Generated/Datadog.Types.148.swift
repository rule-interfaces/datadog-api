public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure: Hashable, Sendable, JSON.Coded {
        public var mode: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure.Mode
        public var fraction: Double?
        public var steps: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesTrafficExposureStepsItems]?

        public init(
            mode: Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure.Mode,
            fraction: Double? = nil,
            steps: [Datadog.ExperimentsCreateExperimentV2RequestDataAttributesTrafficExposureStepsItems]? = nil
        ) {
            self.mode = mode
            self.fraction = fraction
            self.steps = steps
        }
    }
}

extension Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATIC": .`static`
            case "STEPS": .steps
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "STATIC"
        case .steps: "STEPS"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsPatchExperimentV2ResponseDataAttributesTrafficExposure {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case steps
        case other(String)
    }
}
