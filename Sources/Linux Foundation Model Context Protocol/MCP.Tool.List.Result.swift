public import IETF_RFC_8259

extension LinuxFoundation.ModelContextProtocol.Tool.List {
    @frozen public struct Result: Sendable, Hashable {
        public var tools: [LinuxFoundation.ModelContextProtocol.Tool]
        public var nextCursor: String?

        public init(tools: [LinuxFoundation.ModelContextProtocol.Tool], nextCursor: String? = nil) {
            self.tools = tools
            self.nextCursor = nextCursor
        }
    }
}

extension LinuxFoundation.ModelContextProtocol.Tool.List.Result {
    public var value: IETF.RFC.`8259`.Value {
        var members: [(key: String, value: IETF.RFC.`8259`.Value)] = []
        members.reserveCapacity(2)
        members.append(("tools", .array(IETF.RFC.`8259`.Array(tools.map(\.value)))))
        if let nextCursor { members.append(("nextCursor", .string(nextCursor))) }
        return .object(IETF.RFC.`8259`.Object(members))
    }
}
