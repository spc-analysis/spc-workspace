# Auto-generated Repo Map

Сводная карта воркспейса. Подробности по репозиториям —
в `<repo>/.opencode/state/REPO_MAP.md`.

## spc-core

### Python & R Signatures
```
spc-core/src/spc_core/base.py:28:class BaseControlChart(ABC):
spc-core/src/spc_core/coefficients/formulas.py:52:def c4(n: int) -> float:
spc-core/src/spc_core/coefficients/formulas.py:71:class Moments:
spc-core/src/spc_core/coefficients/formulas.py:82:def range_moments(
spc-core/src/spc_core/coefficients/formulas.py:132:def median_sigma(
spc-core/src/spc_core/coefficients/formulas.py:143:def table_row(
spc-core/src/spc_core/coefficients/formulas.py:180:def coefficients(n: int, *, seed: int = DEFAULT_SEED) -> dict[str, float]:
spc-core/src/spc_core/coefficients/registry.py:62:def _table() -> dict[str, dict[str, float]]:
spc-core/src/spc_core/coefficients/registry.py:70:def available_sizes() -> list[int]:
spc-core/src/spc_core/coefficients/registry.py:75:def coefficient(n: int, name: str) -> float:
spc-core/src/spc_core/coefficients/registry.py:104:def row(n: int) -> dict[str, float]:
spc-core/src/spc_core/coefficients/registry.py:112:def validate() -> list[str]:
spc-core/src/spc_core/empirical.py:30:def _as_finite_array(values) -> np.ndarray:
spc-core/src/spc_core/empirical.py:38:def empirical_cdf(values) -> tuple[np.ndarray, np.ndarray]:
spc-core/src/spc_core/empirical.py:51:def empirical_cdf_at(
spc-core/src/spc_core/empirical.py:82:def empirical_exceedance_probability(
spc-core/src/spc_core/empirical.py:94:def empirical_p0(
spc-core/src/spc_core/foundations.py:73:class ControlLimits:
spc-core/src/spc_core/foundations.py:120:def k_sigma_limits(mu: float, sigma: float, k: float = 3.0) -> ControlLimits:
spc-core/src/spc_core/foundations.py:155:def _normal_quantile(far: float) -> float:
spc-core/src/spc_core/foundations.py:160:def _normal_cdf(far: float) -> float:
spc-core/src/spc_core/foundations.py:165:def _check_far(name: str, value: float) -> None:
spc-core/src/spc_core/foundations.py:170:def probability_limits(
spc-core/src/spc_core/foundations.py:298:def control_limits(
spc-core/src/spc_core/foundations.py:334:def variable_sample_limits(
spc-core/src/spc_core/foundations.py:414:def standardized_limits(k: float = 3.0) -> ControlLimits:
spc-core/src/spc_core/foundations.py:431:def standardized_statistics(
spc-core/src/spc_core/foundations.py:462:def effect_size(mu_1: float, mu_0: float, sigma_0: float) -> float:
spc-core/src/spc_core/foundations.py:473:def false_alarm_rate(
spc-core/src/spc_core/foundations.py:550:def _dist_scale(dist, center: float) -> float:
spc-core/src/spc_core/foundations.py:561:def _implied_sigma(limits: ControlLimits) -> float:
spc-core/src/spc_core/foundations.py:570:def signal_probability(
spc-core/src/spc_core/foundations.py:619:class RunLengthDistribution:
spc-core/src/spc_core/foundations.py:729:def geometric_run_length(
spc-core/src/spc_core/foundations.py:811:def _geometric_percentile(p: float, q: float) -> int:
spc-core/src/spc_core/foundations.py:825:def false_alarm_probability(far: float, subgroups: int) -> float:
spc-core/src/spc_core/foundations.py:856:def oc_curve(
spc-core/src/spc_core/foundations.py:913:def oc_curve_normal(
spc-core/src/spc_core/foundations.py:968:def chart_performance(
spc-core/src/spc_core/plotting.py:24:def add_control_lines(ax, cl: float, ucl: float, lcl: float,
spc-core/src/spc_core/plotting.py:33:def add_zones(ax, cl: float, ucl: float, lcl: float):
spc-core/src/spc_core/plotting.py:54:def add_values_on_points(ax, x_values: np.ndarray, y_values: np.ndarray,
spc-core/src/spc_core/plotting.py:68:def plot_run_length(
spc-core/src/spc_core/rules.py:69:def sigma_from_limits(cl: float, ucl: float, lcl: float) -> float:
spc-core/src/spc_core/rules.py:94:def zone_of(value: float, cl: float, sigma: float) -> str:
spc-core/src/spc_core/rules.py:126:def _violation(index: int, values: Sequence[float], rule_id: int, detail: str) -> RuleViolation:
spc-core/src/spc_core/rules.py:137:def check_rules(
spc-core/src/spc_core/rules.py:313:def _sorted(violations: list[RuleViolation]) -> list[RuleViolation]:
spc-core/src/spc_core/statistics.py:54:def sign_counts(values, target_value: float) -> tuple[int, int, int]:
spc-core/src/spc_core/statistics.py:78:def sign_statistic(values, target_value: float) -> int:
spc-core/src/spc_core/statistics.py:98:def signed_rank_details(values, target_value: float) -> dict[str, float]:
spc-core/src/spc_core/statistics.py:160:def signed_rank_statistic(values, target_value: float) -> float:
spc-core/src/spc_core/style.py:139:def apply_minimal_latex_style(
spc-core/src/spc_core/style.py:220:def math_text(text: str) -> str:
spc-core/src/spc_core/style.py:234:def hline(
spc-core/src/spc_core/style.py:276:def annotate_values(
spc-core/src/spc_core/style.py:338:def data_legend(
spc-core/src/spc_core/style.py:392:def despine(
```

## spc-attribute

### Python & R Signatures
```
spc-attribute/src/spc_attribute/charts/attribute_charts.py:97:def _as_float_array(values: Sequence[float], name: str) -> np.ndarray:
spc-attribute/src/spc_attribute/charts/attribute_charts.py:107:def _parse_counts(
spc-attribute/src/spc_attribute/charts/attribute_charts.py:182:class _AttributeChart(BaseControlChart):
spc-attribute/src/spc_attribute/charts/attribute_charts.py:467:class PChart(_AttributeChart):
spc-attribute/src/spc_attribute/charts/attribute_charts.py:529:class NpChart(_AttributeChart):
spc-attribute/src/spc_attribute/charts/attribute_charts.py:598:class CChart(_AttributeChart):
spc-attribute/src/spc_attribute/charts/attribute_charts.py:668:class UChart(_AttributeChart):
```

## spc-rl-design

### Python & R Signatures
```
spc-rl-design/src/spc_rl_design/design.py:75:class DesignMethodInfo:
spc-rl-design/src/spc_rl_design/design.py:194:def normalize_design_method(method: str) -> str:
spc-rl-design/src/spc_rl_design/design.py:221:def design_method_info(chart: str, method: str) -> DesignMethodInfo:
spc-rl-design/src/spc_rl_design/design.py:246:def validate_design_method(chart: str, method: str) -> str:
spc-rl-design/src/spc_rl_design/design.py:255:def simulation_error(sample: Sequence[float] | None) -> float:
spc-rl-design/src/spc_rl_design/run_length.py:85:def _sign_step_distribution_probability(
spc-rl-design/src/spc_rl_design/run_length.py:101:def sign_step_distribution(
spc-rl-design/src/spc_rl_design/run_length.py:130:def signed_rank_step_distribution(n: int) -> tuple[np.ndarray, np.ndarray]:
spc-rl-design/src/spc_rl_design/run_length.py:179:class RunLengthResult:
spc-rl-design/src/spc_rl_design/run_length.py:254:def _percentile_from_cdf(cdf: np.ndarray, q: float) -> int:
spc-rl-design/src/spc_rl_design/run_length.py:266:def _normalize_state(value: float) -> float:
spc-rl-design/src/spc_rl_design/run_length.py:272:def _on_half_grid(step_values: Sequence[float], k: float) -> bool:
spc-rl-design/src/spc_rl_design/run_length.py:285:def _prepare_step_distribution(
spc-rl-design/src/spc_rl_design/run_length.py:323:def _has_absorbing_transition(
spc-rl-design/src/spc_rl_design/run_length.py:343:def _reachable_upper_states(
spc-rl-design/src/spc_rl_design/run_length.py:376:def _reachable_two_sided_states(
spc-rl-design/src/spc_rl_design/run_length.py:419:def _transition_matrix_upper(
spc-rl-design/src/spc_rl_design/run_length.py:462:def _transition_matrix_two_sided(
spc-rl-design/src/spc_rl_design/run_length.py:524:def _arl_terms(
spc-rl-design/src/spc_rl_design/run_length.py:581:def _matrix_arl(matrix: np.ndarray) -> float:
spc-rl-design/src/spc_rl_design/run_length.py:587:def _run_length_characteristics(
spc-rl-design/src/spc_rl_design/run_length.py:640:def _build_chain(
spc-rl-design/src/spc_rl_design/run_length.py:661:def _cusum_arl(
spc-rl-design/src/spc_rl_design/run_length.py:688:def cusum_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:762:def cusum_sign_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:801:def cusum_signed_rank_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:841:def renewal_cusum_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:997:def _empirical_run_length_result(
spc-rl-design/src/spc_rl_design/run_length.py:1049:def simulate_cusum_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:1151:def simulate_cusum_sign_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:1171:def simulate_cusum_signed_rank_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:1196:class EwmaRunLengthResult:
spc-rl-design/src/spc_rl_design/run_length.py:1281:def _ewma_steady_limits(lam: float, L: float, sigma: float) -> float:
spc-rl-design/src/spc_rl_design/run_length.py:1290:def _ewma_state_layout(
spc-rl-design/src/spc_rl_design/run_length.py:1333:def _ewma_transition_matrix(
spc-rl-design/src/spc_rl_design/run_length.py:1390:def _ewma_chain(
spc-rl-design/src/spc_rl_design/run_length.py:1443:def ewma_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:1535:def ewma_sign_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:1567:def ewma_signed_rank_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:1593:def _simulated_run_lengths_cusum(
spc-rl-design/src/spc_rl_design/run_length.py:1670:def _step_table(
spc-rl-design/src/spc_rl_design/run_length.py:1689:def _arl_curve(
spc-rl-design/src/spc_rl_design/run_length.py:1872:def simulate_arl_curve_cusum(
spc-rl-design/src/spc_rl_design/run_length.py:1896:def simulate_arl_curve_ewma(
spc-rl-design/src/spc_rl_design/run_length.py:1920:def simulate_cusum_arl(
spc-rl-design/src/spc_rl_design/run_length.py:1981:def _simulated_run_lengths_ewma(
spc-rl-design/src/spc_rl_design/run_length.py:2049:def simulate_ewma_arl(
spc-rl-design/src/spc_rl_design/run_length.py:2099:def _empirical_ewma_result(
spc-rl-design/src/spc_rl_design/run_length.py:2154:def simulate_ewma_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:2259:def simulate_ewma_sign_run_length(
spc-rl-design/src/spc_rl_design/run_length.py:2291:def simulate_ewma_signed_rank_run_length(
spc-rl-design/src/spc_rl_design/run_length_design.py:86:def _needs_refine(
spc-rl-design/src/spc_rl_design/run_length_design.py:105:def _validate_refine(arl_tol: float, max_refine: int | None = None) -> None:
spc-rl-design/src/spc_rl_design/run_length_design.py:172:class StandardizedDistribution:
spc-rl-design/src/spc_rl_design/run_length_design.py:215:def _cdf_array(
spc-rl-design/src/spc_rl_design/run_length_design.py:223:def _pdf_array(
spc-rl-design/src/spc_rl_design/run_length_design.py:233:def _standardized(distribution: str) -> StandardizedDistribution:
spc-rl-design/src/spc_rl_design/run_length_design.py:263:def sign_step_distribution_shift(
spc-rl-design/src/spc_rl_design/run_length_design.py:318:def signed_rank_step_distribution_exact(
spc-rl-design/src/spc_rl_design/run_length_design.py:451:def signed_rank_step_distribution_shift(
spc-rl-design/src/spc_rl_design/run_length_design.py:543:def _oc_row(delta: float, result: Any) -> dict[str, float]:
spc-rl-design/src/spc_rl_design/run_length_design.py:554:def _oc_frame(
spc-rl-design/src/spc_rl_design/run_length_design.py:565:def oc_curve(
spc-rl-design/src/spc_rl_design/run_length_design.py:637:def _moments(
spc-rl-design/src/spc_rl_design/run_length_design.py:649:def _siegmund_one_side(
spc-rl-design/src/spc_rl_design/run_length_design.py:666:def siegmund_arl(
spc-rl-design/src/spc_rl_design/run_length_design.py:720:def wald_arl(
spc-rl-design/src/spc_rl_design/run_length_design.py:768:def compare_arl_methods(
spc-rl-design/src/spc_rl_design/run_length_design.py:814:def _cached_arl_core(
spc-rl-design/src/spc_rl_design/run_length_design.py:827:def cached_arl(
spc-rl-design/src/spc_rl_design/run_length_design.py:877:def run_length_cache_info():
spc-rl-design/src/spc_rl_design/run_length_design.py:882:def clear_run_length_cache() -> None:
spc-rl-design/src/spc_rl_design/run_length_design.py:892:class ArlEstimate:
spc-rl-design/src/spc_rl_design/run_length_design.py:916:def _engine_for(method: str, chart: str = 'cusum') -> str:
spc-rl-design/src/spc_rl_design/run_length_design.py:921:def estimate_cusum_arl(
spc-rl-design/src/spc_rl_design/run_length_design.py:974:def estimate_ewma_arl(
spc-rl-design/src/spc_rl_design/run_length_design.py:1047:def _relative_error(arl: float, target_arl: float) -> float:
spc-rl-design/src/spc_rl_design/run_length_design.py:1053:class DesignResult:
spc-rl-design/src/spc_rl_design/run_length_design.py:1124:def _lattice_step(
spc-rl-design/src/spc_rl_design/run_length_design.py:1147:def _values_step(
spc-rl-design/src/spc_rl_design/run_length_design.py:1173:class _CusumHSearch:
spc-rl-design/src/spc_rl_design/run_length_design.py:1369:def design_cusum_h(
spc-rl-design/src/spc_rl_design/run_length_design.py:1534:def design_cusum_sign_h(
spc-rl-design/src/spc_rl_design/run_length_design.py:1560:def design_cusum_signed_rank_h(
spc-rl-design/src/spc_rl_design/run_length_design.py:1582:def _design_cusum_statistic_h(
spc-rl-design/src/spc_rl_design/run_length_design.py:1613:def _normalize_statistic(statistic: str, *, min_n: int | None = None) -> str:
spc-rl-design/src/spc_rl_design/run_length_design.py:1631:def _validate_ic_rule(ic_rule: str) -> None:
spc-rl-design/src/spc_rl_design/run_length_design.py:1640:def _step_distribution(
spc-rl-design/src/spc_rl_design/run_length_design.py:1667:def _ic_step_distribution(
spc-rl-design/src/spc_rl_design/run_length_design.py:1679:def _normalize_deltas(
spc-rl-design/src/spc_rl_design/run_length_design.py:1715:def resolve_shift(
spc-rl-design/src/spc_rl_design/run_length_design.py:1774:def _validate_real_scale(
spc-rl-design/src/spc_rl_design/run_length_design.py:1799:def _resolve_design_shift(
spc-rl-design/src/spc_rl_design/run_length_design.py:1824:def reference_k(
spc-rl-design/src/spc_rl_design/run_length_design.py:1884:class DesignKHResult:
spc-rl-design/src/spc_rl_design/run_length_design.py:1992:def _ooc_arl(
spc-rl-design/src/spc_rl_design/run_length_design.py:2020:class _CusumKHSearch:
spc-rl-design/src/spc_rl_design/run_length_design.py:2179:def design_cusum_kh(
spc-rl-design/src/spc_rl_design/run_length_design.py:2440:def design_cusum_sign_kh(
spc-rl-design/src/spc_rl_design/run_length_design.py:2460:def _design_cusum_statistic_kh(
spc-rl-design/src/spc_rl_design/run_length_design.py:2478:def design_cusum_signed_rank_kh(
spc-rl-design/src/spc_rl_design/run_length_design.py:2500:class EwmaDesignResult:
spc-rl-design/src/spc_rl_design/run_length_design.py:2576:class EwmaDesignLambdaResult:
spc-rl-design/src/spc_rl_design/run_length_design.py:2686:def _ewma_sigma(statistic: str, n: int, p: float = 0.5) -> float:
spc-rl-design/src/spc_rl_design/run_length_design.py:2695:def _ewma_center(statistic: str, n: int, p: float = 0.5) -> float:
spc-rl-design/src/spc_rl_design/run_length_design.py:2702:def ewma_arl(
spc-rl-design/src/spc_rl_design/run_length_design.py:2735:class _EwmaLSearch:
spc-rl-design/src/spc_rl_design/run_length_design.py:2896:def design_ewma_l(
spc-rl-design/src/spc_rl_design/run_length_design.py:3066:def design_ewma_lambda_l(
spc-rl-design/src/spc_rl_design/run_length_design.py:3287:def ewma_oc_curve(
spc-rl-design/src/spc_rl_design/shewhart_design.py:49:class ShewhartDesignResult:
spc-rl-design/src/spc_rl_design/shewhart_design.py:110:def _sign_reachable(n: int) -> np.ndarray:
spc-rl-design/src/spc_rl_design/shewhart_design.py:115:def _sign_tail(n: int, a: int, p: float = 0.5) -> float:
spc-rl-design/src/spc_rl_design/shewhart_design.py:138:def _signed_rank_distribution(n: int) -> dict[int, float]:
spc-rl-design/src/spc_rl_design/shewhart_design.py:151:def _signed_rank_tail(n: int, a: int) -> float:
spc-rl-design/src/spc_rl_design/shewhart_design.py:161:def _simulate_sign(
spc-rl-design/src/spc_rl_design/shewhart_design.py:171:def _simulate_signed_rank(
spc-rl-design/src/spc_rl_design/shewhart_design.py:182:def _empirical_tail(sample: np.ndarray, a: int) -> tuple[float, float]:
spc-rl-design/src/spc_rl_design/shewhart_design.py:194:def _design_a(
spc-rl-design/src/spc_rl_design/shewhart_design.py:316:def design_shewhart_sign_a(
spc-rl-design/src/spc_rl_design/shewhart_design.py:385:def design_shewhart_signed_rank_a(
```

