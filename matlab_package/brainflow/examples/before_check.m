b = int32(BoardIds.SYNTHETIC_BOARD); p = int32(BrainFlowPresets.DEFAULT_PRESET);
s = BoardShim(b, BrainFlowInputParams());
calls = {@() s.is_prepared(), @() s.get_board_data(-1, p), @() BoardShim.get_gyro_channels(b, p), @() BoardShim.get_accel_channels(b, p)};
s.prepare_session();
for i = 1:numel(calls)
    try; r = calls{i}(); fprintf('RESULT %s -> ok %s\n', func2str(calls{i}), mat2str(r));
    catch e; fprintf('RESULT %s -> ERROR %s\n', func2str(calls{i}), e.message); end
end
s.release_session();
