public import Datadog_Types_1
public import Datadog_Types_19
public import JSON

extension Datadog {
    public enum TopologyMapWidgetDefinition: Hashable, Sendable, JSON.Coded {
        indirect case topologyMapWidgetDefinitionDataStreams(Datadog.TopologyMapWidgetDefinitionDataStreams)
        indirect case topologyMapWidgetDefinitionServiceMap(Datadog.TopologyMapWidgetDefinitionServiceMap)
        indirect case topologyMapWidgetDefinitionCustom(Datadog.TopologyMapWidgetDefinitionCustom)
        case other(JSON)
    }
}

extension Datadog.TopologyMapWidgetDefinition {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("topology_map") {
                    do throws(JSON.Error) {
                        return .topologyMapWidgetDefinitionCustom(try Datadog.TopologyMapWidgetDefinitionCustom.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("topology_map") {
                    do throws(JSON.Error) {
                        return .topologyMapWidgetDefinitionDataStreams(try Datadog.TopologyMapWidgetDefinitionDataStreams.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("topology_map") {
                    return .topologyMapWidgetDefinitionServiceMap(try Datadog.TopologyMapWidgetDefinitionServiceMap.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .topologyMapWidgetDefinitionDataStreams(let value): try Datadog.TopologyMapWidgetDefinitionDataStreams.coder.json(value)
                case .topologyMapWidgetDefinitionServiceMap(let value): try Datadog.TopologyMapWidgetDefinitionServiceMap.coder.json(value)
                case .topologyMapWidgetDefinitionCustom(let value): try Datadog.TopologyMapWidgetDefinitionCustom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
