# This lab's own checks. check.py runs this file in its own globals, so
# wants(), kubectl(), kubectl_result() and get() are available here.
import json

LAST_APPLIED = 'kubectl.kubernetes.io/last-applied-configuration'


def scout_pods():
    items = json.loads(kubectl('-n', NAMESPACE, 'get', 'pods', '-l', 'app=scout', '-o', 'json'))['items']
    return {item['metadata']['name'] for item in items if not item['metadata'].get('deletionTimestamp')}


if wants('pod-replaced'):
    start = get('configmap', 'scout-start')['data']['pods'].split()
    assert len(start) == 3, 'The ConfigMap scout-start must keep the three original pod names'
    pods = scout_pods()
    assert set(start) - pods, 'Delete one of the original scout pods listed in scout-start'
    assert pods - set(start), 'The Deployment has not started a replacement pod yet'
if wants('desired-four'):
    deployment = get('deployment', 'scout')
    assert deployment['spec'].get('replicas') == 4, 'The scout Deployment must want 4 replicas'
    applied = deployment['metadata'].get('annotations', {}).get(LAST_APPLIED)
    assert applied, 'Apply the manifest with kubectl apply; the Deployment has no last-applied configuration'
    assert json.loads(applied).get('spec', {}).get('replicas') == 4, 'The last applied manifest must set replicas: 4'
if wants('bare-pod-gone'):
    result = kubectl_result('-n', NAMESPACE, 'get', 'pod', 'drifter')
    assert result.returncode != 0 and 'NotFound' in result.stderr, 'Delete the bare pod drifter'
