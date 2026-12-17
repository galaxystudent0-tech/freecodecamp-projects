export function authorizeModification(req, res, next) {
  const { role, id } = req.user || {};
  const isParent = role === "parent";
  const isChildOwnList =
    role === "child" && String(req.params.userId) === String(id);

  if (!isParent && !isChildOwnList) {
    return res.status(403).json({ error: "Access denied" });
  }
  next();
}
