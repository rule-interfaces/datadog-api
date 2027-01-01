public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts3.V2.Experiments.Holdouts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var cancel: DatadogContracts3.V2.Experiments.Holdouts.Runs.Cancel { get }
        }
    }
}

extension DatadogContracts3.V2.Experiments.Holdouts.Runs: HTTP.Interface {}
