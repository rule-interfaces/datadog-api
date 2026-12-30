public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRuleResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: Datadog.DeploymentRuleResponseDataAttributesCreatedBy
        public var dryRun: Bool
        public var gateId: String
        public var name: String
        public var options: Datadog.DeploymentRulesOptions
        public var type: Datadog.DeploymentRuleResponseDataAttributes.TypeValue
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Datadog.DeploymentRuleResponseDataAttributesUpdatedBy?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Datadog.DeploymentRuleResponseDataAttributesCreatedBy,
            dryRun: Bool,
            gateId: String,
            name: String,
            options: Datadog.DeploymentRulesOptions,
            type: Datadog.DeploymentRuleResponseDataAttributes.TypeValue,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Datadog.DeploymentRuleResponseDataAttributesUpdatedBy? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.dryRun = dryRun
            self.gateId = gateId
            self.name = name
            self.options = options
            self.type = type
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Datadog.DeploymentRuleResponseDataAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "faulty_deployment_detection": .faultyDeploymentDetection
            case "monitor": .monitor
            case "bits_deployment_analysis": .bitsDeploymentAnalysis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .faultyDeploymentDetection: "faulty_deployment_detection"
        case .monitor: "monitor"
        case .bitsDeploymentAnalysis: "bits_deployment_analysis"
        case .other(let value): value
        }
    }
}

extension Datadog.DeploymentRuleResponseDataAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case faultyDeploymentDetection
        case monitor
        case bitsDeploymentAnalysis
        case other(String)
    }
}
