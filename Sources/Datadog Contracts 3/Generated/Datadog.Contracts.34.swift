public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityAgent: SecurityAgent.Interface, Sendable {
        public protocol Interface {
            var globalKnowledge: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge { get }
            var investigations: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Investigations { get }
            var outreachPolicy: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy { get }
            var situationalKnowledge: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge { get }
            var skills: DatadogContracts3.V2.SecurityMonitoring.SecurityAgent.Skills { get }
        }
    }
}

extension DatadogContracts3.V2.SecurityMonitoring.SecurityAgent: HTTP.Interface {}
