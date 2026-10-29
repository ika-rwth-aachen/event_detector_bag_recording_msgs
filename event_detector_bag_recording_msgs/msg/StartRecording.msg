# This message requests the recording of buffered data into a ROS 2 bag file.
# It is consumed by the event_detector_bag_recording plugin:
# https://github.com/ika-rwth-aachen/event_detector_bag_recording

# topics to record; only topics buffered by the event detector can be recorded
string[] topics

# time window of data to record; the start time may lie in the past (buffered
# data) and the end time in the future (data still to be buffered)
builtin_interfaces/Time start_time
builtin_interfaces/Time end_time

# unique ID of the recording; requests with an already active ID are ignored
string recording_id

# name of the rule that triggered the recording
string rule

# names of the scenario participants involved in the event
string[] scenario_participants
