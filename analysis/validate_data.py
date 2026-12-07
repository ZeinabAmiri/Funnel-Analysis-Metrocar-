#!/usr/bin/env python3
"""Validate published Metrocar aggregate exports. Python 3, standard library only."""
from pathlib import Path
from collections import defaultdict
import csv

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "processed"


def records(filename):
    with (DATA / filename).open(encoding="utf-8-sig", newline="") as handle:
        yield from csv.DictReader(handle)


def validate():
    funnel = list(records("funnel_stages.csv"))
    assert len(funnel) == 7, "The funnel should have exactly seven ordered stages"
    expected = {r["funnel_name"]: int(r["value"]) for r in funnel}
    segments = defaultdict(lambda: {"users": 0, "rides": 0})
    for r in records("funnel_by_platform_age_date.csv"):
        stage = r["funnel_name"]
        segments[stage]["users"] += int(r["user_count"])
        segments[stage]["rides"] += int(r["ride_count"])
    for stage, count in expected.items():
        assert segments[stage]["users"] == count, (stage, count, segments[stage]["users"])
    assert expected["downloaded_app"] == 23608
    assert expected["signups"] == 17623
    assert expected["ride_requested"] == 12406
    assert segments["ride_requested"]["rides"] == 385477
    assert segments["user_completed"]["rides"] == 223652
    assert segments["payment_approved"]["rides"] == 212628
    hourly = list(records("ride_requests_by_hour_of_day.csv"))
    assert len(hourly) == 24
    assert sum(int(x["request_count"]) for x in hourly) == 385477
    print("PASS: funnel-stage totals match segmentation; ride event totals reconcile;")
    print("      all 24 hourly bins sum to 385,477 ride requests.")
    for stage, count in expected.items():
        print(f"{stage:22} {count:>8,}  {100*count/23608:5.1f}% of downloads (mixed-grain proxy)")


if __name__ == "__main__":
    validate()
