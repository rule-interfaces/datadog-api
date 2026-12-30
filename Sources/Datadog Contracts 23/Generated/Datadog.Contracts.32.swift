public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts23.V1.Synthetics.Ci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func get(batchId: String) async throws(Datadog.Failure) -> Datadog.SyntheticsBatchDetails
        }
    }
}

extension DatadogContracts23.V1.Synthetics.Ci.Batch: HTTP.Interface {}

extension DatadogContracts23.V1.Synthetics.Ci.Batch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/synthetics/ci/batch"
        \.batchId
    }
}
