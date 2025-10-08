extends Node
var serial := GdSerial.new()
var connected := false

signal read(value: int)

func _ready() -> void:
	for port in serial.list_ports().values():
		var port_name = port["port_name"]
		
		# Check if it's likely an Arduino
		if is_arduino_port(port_name):
			print("Trying Arduino on: ", port_name)
			if await connect_to_arduino(port_name):
				connected = true
				print("Connected to Arduino on: ", port_name)
				break
	
	if not connected:
		print("No Arduino found!")

func is_arduino_port(port_name: String) -> bool:
	# Check for common Arduino port names
	if port_name.contains("ttyACM") or port_name.contains("ttyUSB"):
		return true  # Linux
	if port_name.contains("usbmodem") or port_name.contains("usbserial"):
		return true  # macOS
	if port_name.begins_with("COM"):
		return true  # Windows
	return false

func connect_to_arduino(port_name: String) -> bool:
	serial.set_port(port_name)
	serial.set_baud_rate(9600)
	serial.set_timeout(1000)
	
	if serial.open():
		# Wait for Arduino to reset after opening serial connection
		await get_tree().create_timer(2.0).timeout
		return true
	
	return false

func _process(_delta: float) -> void:
	if not connected:
		return
	
	# Check if data is available
	if serial.bytes_available() > 0:
		var data = serial.readline()
		print(data)
		read.emit(int(data))

func _exit_tree() -> void:
	if serial.is_open():
		serial.close()
