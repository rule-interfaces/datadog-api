public import Datadog_Types
public import Datadog_Types_18
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts18.V2.Scorecard.Outcomes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts18.V2.Scorecard.Outcomes.Batch.Request.Create) async throws(Datadog.Failure) -> Datadog.OutcomesBatchResponse
        }
    }
}

extension DatadogContracts18.V2.Scorecard.Outcomes.Batch: HTTP.Interface {}

extension DatadogContracts18.V2.Scorecard.Outcomes.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/scorecard/outcomes/batch"
        HTTP.Body.json(DatadogContracts18.V2.Scorecard.Outcomes.Batch.Request.Create.self)
    }
}

extension DatadogContracts18.V2.Scorecard.Outcomes.Batch {
    public enum Request {}
}

extension DatadogContracts18.V2.Scorecard.Outcomes.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OutcomesBatchRequestData?

        public init(data: Datadog.OutcomesBatchRequestData? = nil) {
            self.data = data
        }
    }
}
