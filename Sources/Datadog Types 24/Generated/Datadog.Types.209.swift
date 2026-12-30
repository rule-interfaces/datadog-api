public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResultV2Data: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TableResultV2Data.TypeValue
        public var attributes: Datadog.TableResultV2DataAttributes?
        public var id: String?

        public init(attributes: Datadog.TableResultV2DataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .referenceTable
        }

        private init(type: Datadog.TableResultV2Data.TypeValue, attributes: Datadog.TableResultV2DataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.TableResultV2Data.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TableResultV2Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case referenceTable = "reference_table"
    }
}
