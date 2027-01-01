public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityAgent: SecurityAgent.Interface, Sendable {
        public protocol Interface {
            var globalKnowledge: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.GlobalKnowledge { get }
            var investigations: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Investigations { get }
            var outreachPolicy: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.OutreachPolicy { get }
            var situationalKnowledge: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.SituationalKnowledge { get }
            var skills: DatadogContracts11.V2.SecurityMonitoring.SecurityAgent.Skills { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.SecurityAgent: HTTP.Interface {}
