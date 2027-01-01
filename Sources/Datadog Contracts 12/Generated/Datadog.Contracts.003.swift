public import Datadog_Types
public import Datadog_Types_10
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignalConvert: SignalConvert.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert.RequestValues.CallAsFunction) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert: HTTP.Interface {}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/siem-historical-detections/jobs/signal_convert"
        HTTP.Body.json(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ConvertJobResultsToSignalsData?

        public init(data: Datadog.ConvertJobResultsToSignalsData? = nil) {
            self.data = data
        }
    }
}
