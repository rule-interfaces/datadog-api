public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditV2WarningDTO: Hashable, Sendable, JSON.Coded {
        public let code: Datadog.ExperimentsBanditV2WarningDTO.Code
        public var detail: String

        public init(detail: String) {
            self.detail = detail
            self.code = .datadogFlagConfigurationOmitted
        }

        private init(code: Datadog.ExperimentsBanditV2WarningDTO.Code, detail: String) {
            self.code = code
            self.detail = detail
        }
    }
}

extension Datadog.ExperimentsBanditV2WarningDTO.Code {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsBanditV2WarningDTO {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogFlagConfigurationOmitted = "datadog_flag_configuration_omitted"
    }
}
