public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityEntities: SecurityEntities.Interface, Sendable {
        public protocol Interface {
            var riskScores: DatadogContracts10.V2.SecurityEntities.RiskScores { get }
        }
    }
}

extension DatadogContracts10.V2.SecurityEntities: HTTP.Interface {}
