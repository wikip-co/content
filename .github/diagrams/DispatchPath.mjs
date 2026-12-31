export const state = ({stage}) => ({
  "start": "Evaluate push",
  "no": "Ignore push",
  "yes": "Main and Markdown",
  "work": "Prepare content SHA",
  "check": "Invoke site API",
  "done": "Dispatch accepted",
  "failed": "Cancel earlier run"
})[stage];
export const group = ({stage}) => stage === "done" ? "Complete" :
  ["no","failed"].includes(stage) ? "Other path" : "In progress";
export const colors = {"In progress":"blue","Other path":"orange",Complete:"teal"};
export const step = (action, from, to) => ({
  Superseded: "New workflow run",
  Gate: to.matchesFilter ? "matchesFilter" : "otherwise",
  Work: "proceed", Check: "check result",
  Finish: to.checked ? "pass" : "fail", Stop: "end",
})[action];
