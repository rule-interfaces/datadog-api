public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExperimentProtocolRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCreateExperimentProtocolRequestDataAttributes
        public let type: Datadog.ExperimentsCreateExperimentProtocolRequestData.TypeValue

        public init(attributes: Datadog.ExperimentsCreateExperimentProtocolRequestDataAttributes) {
            self.attributes = attributes
            self.type = .protocols
        }

        private init(attributes: Datadog.ExperimentsCreateExperimentProtocolRequestDataAttributes, type: Datadog.ExperimentsCreateExperimentProtocolRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ExperimentsCreateExperimentProtocolRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateExperimentProtocolRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protocols
    }
}
