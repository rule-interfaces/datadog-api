public import Coder
public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_17
public import Datadog_Types_20
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts3.V2.Experiments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetricGroups: MetricGroups.Interface, Sendable {
        public protocol Interface {
            var fromCollection: DatadogContracts3.V2.Experiments.MetricGroups.FromCollection { get }
            func list(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentMetricGroupV2DTOArray
            func create(
                experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts3.V2.Experiments.MetricGroups.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentMetricGroupMutationV2
            func update(
                experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                metricGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts3.V2.Experiments.MetricGroups.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ExperimentsExperimentMetricGroupMutationV2
            func delete(experimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, metricGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts3.V2.Experiments.MetricGroups: HTTP.Interface {}

extension DatadogContracts3.V2.Experiments.MetricGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v2/experiments/bandits/{}",
            "api/v2/experiments/exposure-sql-models/{}",
            "api/v2/experiments/holdouts/{}",
            "api/v2/experiments/metric-collections/{}",
            "api/v2/experiments/metric-sql-models/{}",
            "api/v2/experiments/metrics/{}",
            "api/v2/experiments/protocols/{}",
            "api/v2/experiments/subject-types/{}"
        )
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "metric-groups"
    }
}

extension DatadogContracts3.V2.Experiments.MetricGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "metric-groups"
        HTTP.Body.json(DatadogContracts3.V2.Experiments.MetricGroups.Request.Create.self)
    }
}

extension DatadogContracts3.V2.Experiments.MetricGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("api/v2/experiments/holdouts/{}/analysis-plan")
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "metric-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts3.V2.Experiments.MetricGroups.Request.Update.self)
    }
}

extension DatadogContracts3.V2.Experiments.MetricGroups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/experiments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "metric-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts3.V2.Experiments.MetricGroups {
    public enum Request {}
}

extension DatadogContracts3.V2.Experiments.MetricGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsCreateExperimentMetricGroupV2RequestData

        public init(data: Datadog.ExperimentsCreateExperimentMetricGroupV2RequestData) {
            self.data = data
        }
    }
}

extension DatadogContracts3.V2.Experiments.MetricGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsPatchExperimentMetricGroupV2RequestData

        public init(data: Datadog.ExperimentsPatchExperimentMetricGroupV2RequestData) {
            self.data = data
        }
    }
}
