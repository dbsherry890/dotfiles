import subprocess


def kube_context(pl, segment_info, prod_pattern='prod'):
    """Active kubectl context (hidden when POWERLINE_KUBE=0/off); highlighted as critical when its name contains prod_pattern."""
    if segment_info['environ'].get('POWERLINE_KUBE', '1').lower() in ('0', 'off', 'false', 'no'):
        return None
    try:
        ctx = subprocess.run(
            ['kubectl', 'config', 'current-context'],
            capture_output=True, text=True, timeout=2,
            env=dict(segment_info['environ']),
        ).stdout.strip()
    except (OSError, subprocess.SubprocessError):
        return None
    if not ctx:
        return None
    group = 'kube_context:prod' if prod_pattern in ctx else 'kube_context'
    return [{
        'contents': '\u2638 ' + ctx,
        'highlight_groups': [group, 'information:additional'],
    }]


kube_context.powerline_requires_segment_info = True
