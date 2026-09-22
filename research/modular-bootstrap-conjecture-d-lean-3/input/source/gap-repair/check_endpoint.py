#!/usr/bin/env python3
"""Bounded checks for the endpoint research note.

These are exact finite algebra/geometry checks, floating modular sanity
checks with analytic truncation bounds, and replays of selected existing
parameter certificates. They do not evaluate the endpoint recursion or
formally verify any imported analytic theorem.
"""

from __future__ import annotations

import cmath
from collections import Counter
from fractions import Fraction as F
import hashlib
import importlib.util
import json
import math
from pathlib import Path
import sys

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
EXACT = ROOT / "research/conjecture-d/exact-levels"
GROUPS: dict[str, int] = {}


def check(group, statement):
    if not statement:
        raise AssertionError(group)
    GROUPS[group] = GROUPS.get(group, 0) + 1


def lattice(cutoff, factor=1, include_origin=True):
    radius = math.isqrt((2 * cutoff).numerator // (2 * cutoff).denominator)
    result = Counter()
    for p in range(-radius, radius + 1):
        for r in range(-radius, radius + 1):
            e, spin = F(p * p + r * r, 2), p * r
            if e <= cutoff and (include_origin or e != 0):
                result[e, spin] += factor
    return result


def mobius(n):
    value, divisor, sign = n, 2, 1
    while divisor * divisor <= value:
        if value % divisor == 0:
            value //= divisor
            sign = -sign
            if value % divisor == 0:
                return 0
            while value % divisor == 0:
                value //= divisor
        divisor += 1
    if value > 1:
        sign = -sign
    return sign


def totient(n):
    return sum(math.gcd(r, n) == 1 for r in range(1, n + 1))


def theta(z, cutoff=18):
    terms = [
        cmath.exp(-math.pi * z.imag * (p * p + r * r)
                  + 2j * math.pi * z.real * p * r)
        for p in range(-cutoff, cutoff + 1)
        for r in range(-cutoff, cutoff + 1)
    ]
    return math.sqrt(z.imag) * complex(
        math.fsum(t.real for t in terms), math.fsum(t.imag for t in terms)
    )


def theta_truncation_bound(y, cutoff=18):
    # |theta - theta_N| <= sqrt(y) * 2 A(y) B_N(y), where
    # A(y) <= 1 + 1/sqrt(y), B_N(y) <= exp(-pi*y*N^2)/(pi*y*N).
    return (2 * math.sqrt(y) * (1 + 1 / math.sqrt(y))
            * math.exp(-math.pi * y * cutoff * cutoff)
            / (math.pi * y * cutoff))


def source_hashes():
    names = [
        "notes/recursive-torus-spectrum/recursive-torus-spectrum.tex",
        "paper/sections/02-setup.tex",
        "research/conjecture-d/exact-levels/2026-09-15-other-kappa/theory.md",
        "research/conjecture-d/exact-levels/2026-09-15-other-kappa/domain.py",
        "research/conjecture-d/exact-levels/2026-09-15-protected-low-window/theory/truncated-reserve.md",
        "research/conjecture-d/exact-levels/2026-09-15-adopted-spectrum/README.md",
    ]
    return {
        name: hashlib.sha256((ROOT / name).read_bytes()).hexdigest()
        for name in names
    }


def main():
    T, U, B = 10, 2048, 4100
    check("fixed_initial_geometry", U >= 16 * (T + 1))
    check("fixed_initial_geometry", B == 2 * U + 4)
    check("fixed_initial_geometry", 2 * T + 1 == 21)
    check("fixed_initial_geometry", 16 * F(22, 7) ** 2 * (T + 1) < U)
    # e^2 > sum_{r=0}^3 2^r/r! > 6 proves log(6) < 2.
    check("fixed_initial_geometry",
          sum(F(2 ** r, math.factorial(r)) for r in range(4)) > 6)
    for m in range(T + 1):
        for V in (F(U), F(2 * U + 1, 2), F(U + 1)):
            # Squared-coordinate checks at the upper-half left endpoint.
            left_e = m + (V - m) / 4
            check("upper_half_geometry", left_e >= V / 4)
            check("upper_half_geometry", (V - m) / 4 >= 1)
            check("upper_half_geometry", left_e > T + 1)
            check("upper_half_geometry", 2 * V + 2 <= B <= 2 * V + 4)

    for a in (F(100, 31), F(10000, 31), F(200 * 2 ** 48)):
        for p in range(-4, 5):
            for r in range(-4, 5):
                h = a / 2 + F((p + r) ** 2, 4)
                hbar = a / 2 + F((p - r) ** 2, 4)
                e, spin = F(p * p + r * r, 2), p * r
                check("character_reinterpretation", h + hbar == a + e)
                check("character_reinterpretation", h - hbar == spin)
                check("character_reinterpretation", h >= a / 2 and hbar >= a / 2)
                check("character_reinterpretation", h > 0 and hbar > 0)
                check("character_reinterpretation", e >= abs(spin))
                check("character_reinterpretation",
                      (e == 0) == (p == 0 and r == 0))
        c = 12 * a + 1
        check("gap_identities", a / c == F(1, 12) - F(1, 12) / c)
        check("gap_identities",
              (a + F(1, 2)) / c == F(1, 12) + F(5, 12) / c)
        check("gap_identities",
              (a + 2) / c == F(1, 12) + F(23, 12) / c)

    for denominator in range(1, 49):
        phi, mu = totient(denominator), mobius(denominator)
        # Energy polynomials E = alpha*a + beta for the four vacuum seeds.
        seeds = [(1, -1, 0, phi), (-1, -1, 1, mu),
                 (-1, -1, 1, mu), (1, -1, 2, phi)]
        coeff_a = sum(-8 * coefficient * alpha * ramanujan
                      for coefficient, alpha, beta, ramanujan in seeds)
        coeff_const = sum(-8 * coefficient * beta * ramanujan
                          for coefficient, alpha, beta, ramanujan in seeds)
        check("scalar_linear_coefficient", coeff_a == 16 * (phi - mu))
        check("scalar_linear_coefficient", coeff_const == -16 * (phi - mu))
    check("scalar_linear_coefficient", totient(1) - mobius(1) == 0)

    theta_small = lattice(F(2))
    check("lattice_prefix", theta_small == Counter({
        (F(0), 0): 1,
        (F(1, 2), 0): 4,
        (F(1), -1): 2,
        (F(1), 1): 2,
        (F(2), 0): 4,
    }))
    direct_first = lattice(F(1, 2), factor=6, include_origin=False)
    check("lattice_prefix", direct_first == Counter({(F(1, 2), 0): 24}))

    modular_checks = []
    for z in (0.23 + 0.81j, 0.9 + 0.31j, -0.47 + 1.9j, 0.5 + 0.5j):
        values = [z, z + 1, -1 / z]
        base = theta(z)
        errors = [abs(theta(w) - base) for w in values[1:]]
        check("floating_modularity_sanity", max(errors) < 2e-12)
        tails = [theta_truncation_bound(w.imag) for w in values]
        check("theta_tail_bounds", max(tails) < 1e-50)
        modular_checks.append({
            "tau": [z.real, z.imag],
            "absolute_T_error": errors[0],
            "absolute_S_error": errors[1],
            "max_analytic_truncation_bound": max(tails),
            "scope": "floating sanity check; roundoff is not rigorously enclosed",
        })

    path = EXACT / "2026-09-15-other-kappa/domain.py"
    spec = importlib.util.spec_from_file_location("_endpoint_existing_domain", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    parameter_checks = []
    K0 = 62 * 2 ** 48
    for multiple in (1, 2, 7):
        K = multiple * K0
        kappa = F(31, 50 * K)
        result = module.certify(kappa, K, precision_bits=96, max_precision_bits=384)
        check("existing_fixed_b_parameter_certificates",
              result["numerical_conditions_certified"] is True)
        check("existing_fixed_b_parameter_certificates",
              F(result["parameters"]["b"]) == 2)
        check("existing_fixed_b_parameter_certificates",
              all(row["status"] == "pass" for row in result["checks"].values()))
        parameter_checks.append({
            "K": str(K), "kappa": str(kappa),
            "a": result["parameters"]["a"],
            "b": result["parameters"]["b"],
            "status": result["status"],
            "check_count": result["check_count"],
            "unmet_sufficient_checks": result["unmet_sufficient_checks"],
            "unresolved_checks": result["unresolved_checks"],
            "scope": "existing positive-kappa b=2 family; no endpoint spectrum evaluated",
            "certificate_sha256": hashlib.sha256(
                json.dumps(result, sort_keys=True).encode()).hexdigest(),
        })

    report = {
        "date": "2026-09-16",
        "status": "bounded_checks_passed",
        "scope": "finite algebra and geometry, floating modular sanity checks, existing parameter certificates",
        "new_recursion_computed": False,
        "new_numerical_K_cutoff_certified": False,
        "imported_analytic_theorems_formally_verified": False,
        "check_count": sum(GROUPS.values()),
        "check_groups": GROUPS,
        "direct_endpoint_first_level": {
            "shifted_energy": "1/2", "spin": 0, "multiplicity": 24,
            "basis": "retained 6 Theta lattice plus the proved recursive node support e>=1",
        },
        "threshold_addition_origin": {
            "shifted_energy": "0", "spin": 0, "multiplicity": 1,
        },
        "floating_modularity": modular_checks,
        "existing_fixed_b_parameter_checks": parameter_checks,
        "source_sha256": source_hashes(),
        "research_sha256": {
            name: hashlib.sha256((HERE / name).read_bytes()).hexdigest()
            for name in ("README.md", "direct-recursion.md", "check_endpoint.py")
        },
    }
    (HERE / "checks.json").write_text(
        json.dumps(report, indent=2, ensure_ascii=False) + "\n"
    )
    print(json.dumps({
        "status": report["status"],
        "check_count": report["check_count"],
        "check_groups": GROUPS,
        "existing_fixed_b_parameter_checks": [
            {"K": r["K"], "kappa": r["kappa"], "status": r["status"]}
            for r in parameter_checks
        ],
        "max_floating_modular_error": max(
            max(r["absolute_T_error"], r["absolute_S_error"])
            for r in modular_checks
        ),
        "output": str(HERE / "checks.json"),
    }, indent=2))


if __name__ == "__main__":
    main()
