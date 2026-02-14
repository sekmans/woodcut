
enum EdgeType {
  straight('Düz'),
  chamfer('Pahlı'),
  rounded('Oval'),
  liveEdge('Live Edge');

  final String label;
  const EdgeType(this.label);
}
