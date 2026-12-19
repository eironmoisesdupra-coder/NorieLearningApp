import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../core/theme/norie_theme.dart';
import '../domain/science_extension.dart';

class ScienceCase extends StatelessWidget {
  const ScienceCase(
      {super.key,
      required this.lessonId,
      required this.study,
      required this.accent});
  final String lessonId;
  final ScienceExtension study;
  final Color accent;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Divider(height: 32),
          Text('Apply it · ${study.title}',
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 17, color: accent)),
          const SizedBox(height: 8),
          Text(study.skill),
          const SizedBox(height: 10),
          for (final (label, value) in study.evidence)
            Container(
              margin: const EdgeInsets.only(bottom: 5),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: accent.withValues(alpha: .08),
                  borderRadius: BorderRadius.circular(10)),
              child: Wrap(
                  spacing: 10,
                  runSpacing: 3,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    Text(label, style: TextStyle(color: accent)),
                    Text(value)
                  ]),
            ),
          const SizedBox(height: 8),
          Text(study.reasoning,
              style: const TextStyle(height: 1.5, fontSize: 16)),
          if (study.investigation case final example?) ...[
            const SizedBox(height: 16),
            Text(example.question,
                style: TextStyle(color: accent, fontWeight: FontWeight.w800)),
            for (final (index, step) in example.steps.indexed)
              Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text('${index + 1}. $step',
                      style: const TextStyle(height: 1.45))),
            const SizedBox(height: 8),
            Text('Watch out: ${example.caution}',
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
          for (final model in ScienceModel.values)
            if (model.lessonId == lessonId) ScienceSimulation(model: model),
        ],
      );
}

enum ScienceModel {
  mass(
      'Chemistry',
      'chem1.atomic.mass',
      'Mix two isotopes',
      'Heavy isotope abundance (%)',
      0,
      100,
      'Mean atomic mass (u)',
      'A model element has isotopes of exactly 20 u and 22 u. Convert the heavy percentage to a fraction. The light fraction is the remainder. Multiply each mass by its fraction, then add.',
      'At 30% heavy, 0.70 × 20 + 0.30 × 22 = 20.60 u. A sample mean need not equal the mass of any single atom.'),
  mixture(
      'Chemistry',
      'chem2.gases.mixtures',
      'Split a gas pressure',
      'Helium mole percentage',
      0,
      100,
      'Helium partial pressure (kPa)',
      'A dry ideal helium and neon mixture has total pressure 120 kPa. Multiply the helium mole fraction by the total pressure. What pressure remains for neon?',
      'At 25% helium, helium contributes 0.25 × 120 = 30 kPa. Neon contributes the remaining 90 kPa. Use mole fraction, not mass fraction.'),
  pairs(
      'Biology',
      'bio4.evolution.frequencies',
      'Predict heterozygote frequency',
      'Frequency of allele A (%)',
      0,
      100,
      'Expected Aa (%)',
      'Assume random pairing of alleles at one diploid locus with alleles A and a. Convert the slider percentage to p. The other frequency is q = 1 − p. The two orders Aa and aA give 2pq.',
      'At 20% A, 2 × 0.2 × 0.8 = 0.32, or 32%. At 50% A the curve peaks at 50% Aa. With either allele absent there can be no heterozygotes.'),
  density(
      'Biology',
      'bio4.ecology.populations',
      'Compare habitat densities',
      'Occupied area (ha)',
      1,
      20,
      'Trees per hectare',
      'A survey counts 240 trees. Keep the count fixed and change the occupied area. Divide the count by hectares to compare density.',
      'At 12 ha the density is 20 trees per hectare. At 6 ha it is 40. A higher density need not mean more trees; check the area too.'),
  clocks(
      'Physics',
      'physics4.modern.relativity',
      'Compare two clocks',
      'Speed (% of light speed)',
      0,
      99,
      'Lab interval (s)',
      'Two ticks are 6 s apart on a moving clock. How far apart are the same events in the lab frame? Convert speed to a fraction of light speed, square it, subtract from 1 and divide 6 by the square root of that result.',
      'At 80%, the divisor is √(1 − 0.64) = 0.60. The lab measures 10 s. The clock still measures 6 s locally. Light travel delays are not included.'),
  photon(
      'Physics',
      'physics4.modern.quantum',
      'Find the emission threshold',
      'Wavelength (nm)',
      200,
      800,
      'Photon energy (eV)',
      'A metal needs 2.50 eV to release an electron. Divide 1240 eV·nm by wavelength in nm. Which wavelengths supply enough energy in a single photon?',
      'At 400 nm, 3.10 eV leaves up to 0.60 eV of kinetic energy. At 600 nm, 2.07 eV falls short. The threshold is about 496 nm, independent of beam intensity in this model.'),
  air(
      'Earth & Space',
      'earth3.air.layers',
      'Climb through the lower atmosphere',
      'Altitude (km)',
      0,
      24,
      'Air pressure (hPa)',
      'Use a simplified atmosphere with sea-level pressure 1013 hPa. Pressure falls by a factor of e every 8 km: multiply 1013 by exp(−altitude / 8). Compare 8 km and 16 km.',
      'At 8 km about 373 hPa remains; at 16 km about 137 hPa remains. Less air lies above you. Real temperature changes with altitude, so this constant-scale-height model cannot locate the tropopause.'),
  gradient(
      'Earth & Space',
      'earth3.air.winds',
      'Compare isobar spacing',
      'Distance between isobars (km)',
      50,
      500,
      'Pressure change (hPa per 100 km)',
      'Two isobars are labelled 1012 and 1004 hPa. Divide their pressure difference by their perpendicular separation and multiply by 100 to compare equal distances.',
      'At 200 km the change is 4 hPa per 100 km. At 100 km it doubles to 8. A steeper gradient gives a stronger push toward low pressure at equal density. Rotation and friction also affect the wind.'),
  gas(
      'Chemistry',
      'chem2.gases.laws',
      'Compress an ideal gas',
      'Volume (L)',
      1,
      10,
      'Pressure (kPa)',
      'A sealed sample at constant temperature has P × V = 100 kPa·L. What happens if you double the volume?',
      'Doubling the volume halves the pressure. The amount of gas and temperature stay fixed.'),
  buffer(
      'Chemistry',
      'chem3.acidbase.buffers',
      'Balance a buffer',
      'Base / acid ratio',
      .1,
      10,
      'Approximate pH',
      'For a dilute buffer with pKa = 5, pH ≈ 5 + log₁₀([A⁻]/[HA]). Try ratios of 0.1, 1 and 10.',
      'Ten times the ratio raises pH by one unit. Both partners must still be present in appreciable amounts.'),
  lever(
      'Biology',
      'bio1.movement.levers',
      'Balance a forearm',
      'Load distance (cm)',
      4,
      40,
      'Muscle force (N)',
      'A 10 N load and a muscle pull act perpendicular to a horizontal arm. The muscle moment arm is 4 cm. Ignore arm weight.',
      'Balance moments: force × 4 cm = 10 N × distance. Moving the load inward reduces the required pull.'),
  energy(
      'Biology',
      'bio4.ecology.cycles',
      'Follow food-chain energy',
      'Efficiency per transfer (%)',
      1,
      30,
      'Second consumer (kJ)',
      'Plants produce 10,000 kJ of biomass. Use the same efficiency for two transfers: 10,000 × (efficiency / 100)².',
      'At 10% the first consumer gains 1,000 kJ and the second gains 100 kJ. Actual efficiencies vary between transfers.'),
  fall(
      'Physics',
      'physics1.motion.fall',
      'Explore free fall',
      'Elapsed time (s)',
      0,
      5,
      'Distance fallen (m)',
      'Model a drop from rest before impact. Ignore air resistance. With g = 9.8 m/s², distance = 4.9 × time².',
      'Doubling time quadruples distance because the object speeds up. The slope of this graph is its downward speed.'),
  current(
      'Physics',
      'physics3.electric.current',
      'Change circuit resistance',
      'Resistance (Ω)',
      1,
      12,
      'Current (A)',
      'An ideal 6 V supply holds voltage constant across one ohmic resistor. Current = 6 V / resistance.',
      'At 3 Ω the current is 2 A. Doubling resistance to 6 Ω lowers the current to 1 A.'),
  dating(
      'Earth & Space',
      'earth2.time.dating',
      'Read a decay clock',
      'Half-lives elapsed',
      0,
      6,
      'Parent remaining (%)',
      'Assume a closed sample and a known initial parent amount. Expected fraction remaining = (½) raised to the number of half-lives.',
      'Each interval halves what remains, not the original amount. Two half-lives leave 25%; three leave 12.5%.'),
  stars(
      'Earth & Space',
      'earth4.stars.hr',
      'Compare stellar brightness',
      'Radius (solar radii)',
      1,
      10,
      'Luminosity (solar units)',
      'Hold surface temperature equal to the Sun’s. Luminosity depends on emitting area, so L in solar units equals the square of the radius in solar units.',
      'At twice the radius the star emits four times the power. Apparent brightness also depends on distance.'),
  compressibility(
      'Chemistry',
      'chem2.gases.laws',
      'Compare real and ideal volumes',
      'Observed volume (L)',
      4,
      6,
      'Compressibility factor Z',
      'Compare hypothetical samples at the same pressure, temperature and amount. The ideal prediction is 5.0 L. Divide each observed volume by 5.0 L. Where does Z cross 1?',
      'At 4.6 L, Z = 0.92, or 8% below the ideal volume. At 5.4 L, Z = 1.08. A ratio alone cannot identify why the gas deviates.'),
  seedlings(
      'Biology',
      'bio4.ecology.philippines',
      'Measure a decline in seedlings',
      'Seedlings counted later',
      0,
      80,
      'Decline (%)',
      'The same plots held 80 seedlings before a local loss of seed dispersers. Subtract the later count from 80 and divide by 80. Which count represents a 60% decline?',
      'At 32 seedlings, 48 are missing relative to the original count. That is a 60% decline, not 40%. Compare rainfall and undisturbed plots before drawing conclusions about the cause.'),
  spread(
      'Physics',
      'physics1.tools.measurement',
      'Estimate repeatability',
      'Longest time (s)',
      9.6,
      10.6,
      'Half-range (s)',
      'The shortest reading of a 10.0 s reference interval is 9.6 s. Subtract it from the longest reading and halve the difference. Can the spread be zero even with a timing error?',
      'At 9.8 s the half-range is 0.10 s. If all readings are 9.6 s, the spread is zero but every reading is 0.4 s short. Repeatability does not guarantee accuracy.'),
  rainfall(
      'Earth & Space',
      'earth3.weather.philippines',
      'Compare July rainfall with normal',
      'July rainfall (mm)',
      120,
      240,
      'Above normal (%)',
      'A fictional Philippine station has a July normal of 120 mm. For months at or above normal, subtract 120 mm from the total, divide by 120 mm and multiply by 100. What total is 50% above normal?',
      'At 180 mm the excess is 60 mm, half the normal. At 240 mm the excess is 100%, not 200%. To judge rarity you also need historical variability.');

  const ScienceModel(this.field, this.lessonId, this.title, this.input,
      this.low, this.high, this.output, this.prompt, this.takeaway);
  final String field, lessonId, title, input, output, prompt, takeaway;
  final double low, high;

  double get upperBound =>
      this == pairs ? 50 : math.max(evaluate(low), evaluate(high));

  double evaluate(double x) => switch (this) {
        compressibility => x / 5,
        seedlings => (80 - x) * 100 / 80,
        spread => (x - 9.6) / 2,
        rainfall => (x - 120) * 100 / 120,
        mass => 20 + .02 * x,
        mixture => 1.2 * x,
        pairs => 2 * x * (1 - x / 100),
        density => 240 / x,
        clocks => 6 / math.sqrt(1 - x * x / 10000),
        photon => 1240 / x,
        air => 1013 * math.exp(-x / 8),
        gradient => 800 / x,
        gas => 100 / x,
        buffer => 5 + math.log(x) / math.ln10,
        lever => 10 * x / 4,
        energy || stars => x * x,
        fall => 4.9 * x * x,
        current => 6 / x,
        dating => 100 * math.pow(.5, x).toDouble(),
      };
}

class ScienceSimulation extends StatefulWidget {
  const ScienceSimulation({super.key, required this.model});
  final ScienceModel model;
  @override
  State<ScienceSimulation> createState() => _ScienceSimulationState();
}

class _ScienceSimulationState extends State<ScienceSimulation> {
  late double _x = widget.model.low;
  @override
  Widget build(BuildContext context) {
    final m = widget.model;
    final x = _x.toStringAsFixed(1);
    final y = m.evaluate(_x).toStringAsFixed(2);
    return Card(
        child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(m.title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(m.prompt, style: const TextStyle(height: 1.45)),
                const SizedBox(height: 14),
                Text('${m.output}: $y',
                    style: const TextStyle(
                        color: NorieColors.cyan,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
                Text('Vertical scale: 0 to ${m.upperBound.toStringAsFixed(1)}'),
                const SizedBox(height: 8),
                ExcludeSemantics(
                    child: CustomPaint(
                        size: const Size(double.infinity, 120),
                        painter: _Curve(m, _x))),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [Text('${m.low}'), Text('${m.high}')]),
                Text('${m.input}: $x', textAlign: TextAlign.center),
                Slider(
                    min: m.low,
                    max: m.high,
                    value: _x,
                    label: x,
                    divisions: ((m.high - m.low) *
                            (const {
                              ScienceModel.buffer,
                              ScienceModel.fall,
                              ScienceModel.spread,
                              ScienceModel.compressibility
                            }.contains(m)
                                ? 10
                                : 1))
                        .round(),
                    semanticFormatterCallback: (v) =>
                        '${m.input}: ${v.toStringAsFixed(1)}, ${m.output}: ${m.evaluate(v).toStringAsFixed(2)}',
                    onChanged: (v) => setState(() => _x = v)),
                Text(m.takeaway, style: const TextStyle(height: 1.4)),
              ],
            )));
  }
}

class _Curve extends CustomPainter {
  const _Curve(this.model, this.x);
  final ScienceModel model;
  final double x;

  @override
  void paint(Canvas canvas, Size size) {
    final top = model.upperBound;
    final span = model.high - model.low;
    Offset point(double v) => Offset(
        5 + (size.width - 10) * (v - model.low) / span,
        5 + (size.height - 10) * (1 - model.evaluate(v) / top));
    final paint = Paint()..color = NorieColors.textSecondary;
    final dot = point(x);
    canvas.drawLine(const Offset(5, 5), Offset(5, size.height - 5), paint);
    canvas.drawLine(Offset(5, size.height - 5),
        Offset(size.width - 5, size.height - 5), paint);
    canvas.drawLine(dot, Offset(dot.dx, size.height - 5), paint);
    canvas.drawLine(dot, Offset(5, dot.dy), paint);
    final curve = Path();
    for (var i = 0; i <= 120; i++) {
      final p = point(model.low + span * i / 120);
      if (i == 0) {
        curve.moveTo(p.dx, p.dy);
      } else {
        curve.lineTo(p.dx, p.dy);
      }
    }
    canvas.drawPath(
        curve,
        paint
          ..color = NorieColors.cyan
          ..strokeWidth = 2.5
          ..style = PaintingStyle.stroke);
    canvas.drawCircle(
        dot,
        5,
        paint
          ..style = PaintingStyle.fill
          ..color = NorieColors.orange);
  }

  @override
  bool shouldRepaint(_Curve oldDelegate) =>
      oldDelegate.model != model || oldDelegate.x != x;
}
