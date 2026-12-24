function __connect_bluetooth
    echo Connecting $argv[1]...
    bluetoothctl connect $1 >/dev/null 2>&1
end

function connect_airpods
    __connect_bluetooth 70:AE:2A:63:7F:F2
end

function connect_home_headset
    __connect_bluetooth 00:16:94:22:EB:98
end

function connect_ue_boom
    __connect_bluetooth C0:28:8D:82:EC:3D
end
