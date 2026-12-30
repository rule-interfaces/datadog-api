public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateExposureSQLModelV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsUpdateExposureSQLModelV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateExposureSQLModelV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsUpdateExposureSQLModelV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .exposureSqlModels
        }

        private init(attributes: Datadog.ExperimentsUpdateExposureSQLModelV2RequestDataAttributes, type: Datadog.ExperimentsCreateExposureSQLModelV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsCreateExposureSQLModelV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateExposureSQLModelV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exposureSqlModels = "exposure-sql-models"
    }
}
