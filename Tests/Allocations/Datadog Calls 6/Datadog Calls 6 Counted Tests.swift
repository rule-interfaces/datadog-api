#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Datadog_Calls_6
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Whether monitors can be deleted`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            }
            let path = Datadog.Path(Datadog.API(over: network))
            let monitors: Datadog.Joined<Int64> = [1, 2]
            Self.record("Datadog.Path.V1.Monitor.CanDelete.get(monitorIds:)", expected: 6) {
                do throws(Datadog.Failure) { Benchmark.consume(try await path.v1.monitor.canDelete.get(monitorIds: monitors)) } catch {}
            }
        }
    }
#endif
