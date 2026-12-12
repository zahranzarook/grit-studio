import json
import os
import subprocess
from pathlib import Path

import pytest

from conftest import BACKEND, FIXTURES, serve_engine

MCP_PYTHON = BACKEND / "gritaudio_mcp" / "venv" / ("Scripts/python.exe" if os.name == "nt" else "bin/python")
CHECKS = [
    "lists its tools", "gritaudio_status", "gritaudio_local_models_status", "gritaudio_list_voices kokoro", "gritaudio_list_voices elevenlabs without a key",
    "gritaudio_generate_speech kokoro", "gritaudio_generate_music elevenlabs not set up", "gritaudio_generate_music acestep not set up",
    "gritaudio_generate_sound_effect without a key", "gritaudio_import_audio", "gritaudio_speech_regions", "gritaudio_transcribe_media",
    "gritaudio_transcribe_with_speakers without a key", "gritaudio_regenerate_words pocket", "gritaudio_dub_media local es",
    "gritaudio_separate_speech_music_ambience", "gritaudio_analyze_media", "gritaudio_list_media", "gritaudio_list_effects", "gritaudio_apply_effect",
    "gritaudio_debleed", "gritaudio_debleed refuses the recording as its own reference", "gritaudio_export_media", "gritaudio_list_inputs", "gritaudio_record", "gritaudio_cloud_status",
    "gritaudio_cloud_list_files not connected", "gritaudio_cloud_import not connected", "gritaudio_cloud_save not connected",
    "gritaudio_list_sessions", "gritaudio_get_session", "gritaudio_render_session mix", "gritaudio_render_session surround51", "gritaudio_render_session adm",
    "gritaudio_render_session a range as AIFF, normalized", "gritaudio_render_session refuses a range for ADM",
    "gritaudio_open_session_tools without a window", "gritaudio_run_commands without a window",
]


@pytest.fixture(scope="module")
def probe(tmp_path_factory):
    if not MCP_PYTHON.exists():
        pytest.skip("needs the MCP server's venv (backend/oc_install makes it)")
    import httpx

    out = tmp_path_factory.mktemp("mcp")
    with serve_engine("engine-mcp.log") as url:
        key = httpx.post(url + "/api/window/key", headers={"x-gritaudio-local": "1"}, timeout=30).json()["key"]
        window = {"x-gritaudio-local": "1", "x-gritaudio-window-key": key}
        assert httpx.post(url + "/api/agents/outside", json={"outside": "allow"}, headers=window, timeout=30).json() == {"outside": "allow"}
        try:
            done = subprocess.run([str(MCP_PYTHON), str(Path(__file__).with_name("mcp_probe.py")), url, str(FIXTURES / "jfk.wav"), str(BACKEND), str(out), key], capture_output=True, text=True, timeout=1800)
        finally:
            httpx.post(url + "/api/agents/outside", json={"outside": "ask"}, headers=window, timeout=30)
    assert done.returncode == 0 and done.stdout.strip(), done.stderr[-1500:]
    return json.loads(done.stdout.strip().splitlines()[-1]), out


@pytest.mark.parametrize("check", CHECKS)
def test_each_tool_works_or_says_what_is_missing(probe, check):
    results, _ = probe
    assert check in results, f"the probe never ran {check}"
    if results[check].get("skip"):
        pytest.skip(results[check]["skip"])
    assert results[check]["ok"], results[check]["detail"]


def test_the_probe_ran_nothing_this_list_does_not_know(probe):
    results, _ = probe
    assert sorted(set(results) - set(CHECKS)) == []


def test_the_adm_rendered_through_the_mcp_server_plays_in_the_ebu_renderer(probe, tmp_path):
    import test_adm

    _, out = probe
    y = test_adm._render(tmp_path, (out / "render_adm.wav").read_bytes())
    assert test_adm._shares(y, 500, 0.0, 0.3)["M+030"] > 95 and test_adm._shares(y, 500, 2.2, 2.9)["M-030"] > 99
    assert test_adm._shares(y, 700)["M+000"] > 99
