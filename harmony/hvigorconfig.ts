import { appTasks, OhosHvigorPlugin, ohosPlugin, HvigorConfig, getConfig } from '@ohos/hvigor-ohos-plugin';

export default {
  system: appTasks,
  plugins: [ohosPlugin()]
} as HvigorConfig
