#!/usr/bin/env python3
"""Print the CVSS 3.1 base score and severity for a vector string."""
import math
import re
import sys

WEIGHTS = {
    'AV': {'N': 0.85, 'A': 0.62, 'L': 0.55, 'P': 0.2},
    'AC': {'L': 0.77, 'H': 0.44},
    'PR': {'N': 0.85, 'L': 0.62, 'H': 0.27},
    'UI': {'N': 0.85, 'R': 0.62},
    'S': {'U': 0, 'C': 1},
    'C': {'H': 0.56, 'L': 0.22, 'N': 0},
    'I': {'H': 0.56, 'L': 0.22, 'N': 0},
    'A': {'H': 0.56, 'L': 0.22, 'N': 0},
}
PR_SCOPE_CHANGED = {'N': 0.85, 'L': 0.68, 'H': 0.5}
PATTERN = '^CVSS:3.1/' + '/'.join(f'{m}:(?P<{m}>[{"".join(v)}])' for m, v in WEIGHTS.items()) + '$'


def roundup(value):
    """Rounding as defined in the CVSS 3.1 specification, appendix A."""
    number = round(value * 100000)
    return number / 100000 if number % 10000 == 0 else (math.floor(number / 10000) + 1) / 10


def base_score(vector):
    match = re.match(PATTERN, vector)
    if match is None:
        sys.exit('Invalid vector, expected: CVSS:3.1/AV:_/AC:_/PR:_/UI:_/S:_/C:_/I:_/A:_')
    metrics = match.groupdict()
    w = {name: WEIGHTS[name][value] for name, value in metrics.items()}
    changed = metrics['S'] == 'C'
    if changed:
        w['PR'] = PR_SCOPE_CHANGED[metrics['PR']]
    iss = 1 - (1 - w['C']) * (1 - w['I']) * (1 - w['A'])
    impact = 7.52 * (iss - 0.029) - 3.25 * (iss - 0.02) ** 15 if changed else 6.42 * iss
    if impact <= 0:
        return 0.0
    exploitability = 8.22 * w['AV'] * w['AC'] * w['PR'] * w['UI']
    return roundup(min((1.08 if changed else 1) * (impact + exploitability), 10))


if __name__ == '__main__':
    if len(sys.argv) != 2:
        sys.exit(f'Usage: {sys.argv[0]} <vector>')
    score = base_score(sys.argv[1])
    severity = next(name for limit, name in ((9, 'Critical'), (7, 'High'), (4, 'Medium'), (0.1, 'Low'), (0, 'None')) if score >= limit)
    print(f'{score} {severity}')
