"""Run local beta checks and assemble a non-publishing report."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import time

ROOT = Path(__file__).resolve().parents[2]
BUILD = ROOT / 'build'
REPORT = BUILD / 'beta-report.json'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--full', action='store_true', help='Run all Flutter tests and build a fresh web candidate')
    options = parser.parse_args()
    BUILD.mkdir(exist_ok=True)
    run = Path(tempfile.mkdtemp(prefix='beta-', dir=BUILD))
    sdk = os.environ.get('FLUTTER_ROOT')
    if sdk:
        executable = 'dart.exe' if os.name == 'nt' else 'dart'
        cache = Path(sdk) / 'bin/cache'
        dart = str(cache / 'dart-sdk/bin' / executable)
        flutter = [dart, str(cache / 'flutter_tools.snapshot')]
    else:
        dart = shutil.which('dart') or 'dart'
        flutter = [shutil.which('flutter') or 'flutter']
    checks = []
    report = {'scope': 'full' if options.full else 'focused', 'checks': checks,
              'startedUtc': time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()),
              'releaseApproved': False, 'completed': False}

    def save():
        temporary = run / 'report.tmp'
        temporary.write_text(json.dumps(report, indent=2), encoding='utf-8')
        temporary.replace(REPORT)

    def check(label, command):
        print(label, flush=True)
        started = time.monotonic()
        log = run / f'{len(checks)}.log'
        with log.open('wb') as output:
            try:
                result = subprocess.run(command, cwd=ROOT, stdout=output, stderr=subprocess.STDOUT, timeout=1200)
                status = 'passed' if result.returncode == 0 else 'failed'
            except (OSError, subprocess.TimeoutExpired) as error:
                output.write(str(error).encode())
                status = 'blocked'
        checks.append({'name': label, 'status': status, 'seconds': round(time.monotonic() - started, 2)})
        print(status, log.relative_to(ROOT), flush=True)
        save()
        return status == 'passed'

    save()
    tests = ['test/app_smoke_test.dart', 'test/ui_refresh_test.dart',
             'test/science/science_tutor_test.dart', 'test/science/science_review_test.dart',
             'test/science/science_lesson_player_test.dart', 'test/norie_offline_study_test.dart',
             'test/norie_save_failure_test.dart', 'test/norie_sync_projection_test.dart',
             'test/norie_cloud_sync_race_test.dart', 'test/norie_delete_account_test.dart']
    check('All Flutter tests' if options.full else 'Learner journeys, offline and recovery',
          flutter + ['test', '--no-pub', '--reporter', 'expanded', '--concurrency=4'] + ([] if options.full else tests))
    check('Account deletion simulation', ['deno', 'test', '--no-lock', 'supabase/functions/delete-account/deletion_test.ts'])
    readiness = run / 'readiness.json'
    if check('Store manifest structure', [dart, 'tool/store_readiness.dart', 'store/readiness.json',
                                          '--check-schema', '--json-report', str(readiness)]):
        report['blockers'] = json.loads(readiness.read_text(encoding='utf-8'))['blockers']
    if options.full:
        check('Flutter analysis', flutter + ['analyze', '--no-pub'])
        check('Source asset budget', [sys.executable, 'scripts/release/asset_budget.py', '--fail-on-growth',
                                      '--json-output', str(run / 'assets.json')])
        web = run / 'web'
        if check('Release web', flutter + ['build', 'web', '--release', '--no-pub', '--no-wasm-dry-run',
                                           '--no-web-resources-cdn', '--base-href', '/NorieLearningApp/',
                                           '--output', str(web)]):
            report['webSha256'] = hashlib.sha256((web / 'main.dart.js').read_bytes()).hexdigest()
            print('Web candidate:', web.relative_to(ROOT))
    report['completed'] = True
    save()
    return int(any(item['status'] != 'passed' for item in checks))


if __name__ == '__main__':
    sys.exit(main())