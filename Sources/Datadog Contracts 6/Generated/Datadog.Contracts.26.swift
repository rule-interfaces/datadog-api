public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Cost.Budget {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Csv: Csv.Interface, Sendable {
        public protocol Interface {
            var validate: DatadogContracts6.V2.Cost.Budget.Csv.Validate { get }
        }
    }
}

extension DatadogContracts6.V2.Cost.Budget.Csv: HTTP.Interface {}
