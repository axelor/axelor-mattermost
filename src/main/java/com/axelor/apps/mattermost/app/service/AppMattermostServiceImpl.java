package com.axelor.apps.mattermost.app.service;

import com.axelor.apps.app.db.AppMattermost;
import com.axelor.db.Query;

public class AppMattermostServiceImpl implements AppMattermostService {
  @Override
  public AppMattermost getAppMattermost() {
    return Query.of(AppMattermost.class).cacheable().fetchOne();
  }

  @Override
  public AppMattermost getAppMattermostNoFlush() {
    return Query.of(AppMattermost.class).cacheable().autoFlush(false).fetchOne();
  }
}
