"""Fail closed on sockets and model calls; the outer container also has no network."""
import sys

STATE = {'model_api_attempts': 0, 'blocked_socket_attempts': 0, 'nl_fixture_calls': 0}
_INSTALLED = False


def install():
    global _INSTALLED
    if _INSTALLED:
        return
    def hook(event, args):
        if event in ('socket.connect', 'socket.getaddrinfo', 'socket.bind'):
            STATE['blocked_socket_attempts'] += 1
            raise PermissionError('Offline audit prohibits networking: ' + event)
    sys.addaudithook(hook)
    _INSTALLED = True


def block_models():
    import litellm
    def denied(*args, **kwargs):
        STATE['model_api_attempts'] += 1
        raise RuntimeError('A model call was attempted in the zero-API audit')
    for name in ('completion', 'acompletion', 'responses', 'embedding', 'aembedding'):
        if hasattr(litellm, name):
            setattr(litellm, name, denied)
