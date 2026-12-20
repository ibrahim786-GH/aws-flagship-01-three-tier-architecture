# Run locally, only against your own lab ALB or lab hostname.
import sys, time, urllib.request
from concurrent.futures import ThreadPoolExecutor
url = sys.argv[1].rstrip('/') + '/health'
seconds = 480

def get():
    try:
        with urllib.request.urlopen(url, timeout=3) as r:
            return r.status
    except Exception:
        return 0

end = time.monotonic() + seconds
sent = ok = 0
with ThreadPoolExecutor(max_workers=3) as pool:
    while time.monotonic() < end:
        start = time.monotonic()
        results = list(pool.map(lambda _: get(), range(3)))
        sent += len(results)
        ok += results.count(200)
        if sent % 30 == 0:
            print(f'{sent} requests; {ok} HTTP 200', flush=True)
        time.sleep(max(0, 1-(time.monotonic()-start)))
print(f'Finished: {ok}/{sent} HTTP 200')
