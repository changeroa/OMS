export default {
  async fetch(request, env) {
    const { results } = await env.DB.prepare("select datetime('now') as now").all();
    return Response.json({ ok: true, db: results[0] });
  },
};
