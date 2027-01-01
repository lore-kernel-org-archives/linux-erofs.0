Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545EE606A683
	for <linux-erofs@archiver.kernel.org>; Fri,  1 Jan 2027 13:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6MwL8KM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k14kp6kywz30C9;
	Sat, 02 Jan 2027 00:42:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798810978;
	cv=none; b=NrIKpi5tmnzrp6zpzzX6FMji4rXyEIF/9V/UKppWb5QYsCnWxmr9P2cXKjThsRVoPeeDe3N3pmZsXN/IhU2dv0Q3qhKYLHnz3rBYyW1+98au07xabuP4dm/XAZGpDBQFRUpsqbJrLhldzicKcbatFvoqKlyR3leYPqHGIJZIaBsdl0OttWaPQ0A112giUHztZPNGos8k/xyrLzQQjTjUWN3JricZRK4Yfof7M5ZkY1IUPydv/RLulGvB5DqVMOD4ZCnG4uQnFxqiy/saGNjD2PzNqgdeo5U2XH7xqkZo+g3r6Tz27YNehaZu6sb4/Ba6nmHx5k9GvlIblsilmAucMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798810978; c=relaxed/relaxed;
	bh=bu+gMkZhVQB/nApwRA9faxGksSnxWzNvpMISE2g8nW0=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=CDcd6D0H4HHfKiZRjP+bkDECfSeFJBEYfDrpJjBwHzvhkNgRJyv17uINM7nKPmY2CmT6l6t7YlRHNHQ1O5yMWuMXC/kFZL4vNZNnC/Bw1Ea4QJ2Qln3YPnoQ2HQk/FVJYJs2zqmWuwwnEH/vyxDt9ALkTMl+uhR88a2lf+0gn4kI2irZbPgJu/GQlGM0Z6m99y4+vmVNJ4qEqF555G8RaJsxk4UXrXcUzidKnvd8oBid/7mbYPfzttBDiyfOSdVc8SGjLmz2eypF6pBZAFZuebxTbP5fgxtHdLZKwmeNoxLlX03mKiTD+toSAk5KvKFj7UEPQssuxFgdsYdIApYIJQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6MwL8KM; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C6MwL8KM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k14kp0bysz2ySN
	for <linux-erofs@lists.ozlabs.org>; Sat, 02 Jan 2027 00:42:57 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A4E7260F40
	for <linux-erofs@lists.ozlabs.org>; Fri,  1 Jan 2027 13:42:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20F41F000CA;
	Fri,  1 Jan 2027 13:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798810975;
	bh=bu+gMkZhVQB/nApwRA9faxGksSnxWzNvpMISE2g8nW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C6MwL8KMuWORXZZgKnAuZ79YPJ0wKrQXpWUjZgFp+3ZULhrSa1Ssy45LHhVLgnIEE
	 X4i2oKqyXpY1Pd08OrjOxkur5pebfgMX4XF5l1+UwqmOFm+yqeBl4lko7VllxfRkNl
	 vorCKyjtOrXFaxyR+/5HHsk3JeWtktoadECBUBAZDscAGeEamDF3v3fs39+9zJbWw1
	 MFNRyH6R1NBJ+S9/sVTZ+ahr5N/zpIvN0hDOzzOEfFUnMNTMAHBmpk0qoMKU7Ayvig
	 q7J9a567KDTyA+AS8MF8PAJS/zy2hh9ijEhwqurTblG+V8UbWEufMZS801mSku5kvD
	 aCfZxn0351CSQ==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH 2/2] erofs-utils: lib: reduce dentry hash table memory usage
Date: Fri,  1 Jan 2027 13:42:21 +0000
Message-ID: <20270101134221.21001-2-xiang@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101134221.21001-1-xiang@kernel.org>
References: <20270101134221.21001-1-xiang@kernel.org>
X-Mailing-List: linux-erofs@lists.ozlabs.org
List-Id: <linux-erofs.lists.ozlabs.org>
List-Help: <mailto:linux-erofs+help@lists.ozlabs.org>
List-Owner: <mailto:linux-erofs+owner@lists.ozlabs.org>
List-Post: <mailto:linux-erofs@lists.ozlabs.org>
List-Subscribe: <mailto:linux-erofs+subscribe@lists.ozlabs.org>,
  <mailto:linux-erofs+subscribe-digest@lists.ozlabs.org>,
  <mailto:linux-erofs+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initialize hash buckets on first insertion and treat untouched buckets
as empty during lookup and teardown.

Reduce the bucket count to 65536, shrinking the array from 16 MiB to
1 MiB on 64-bit systems.  TAR imports with 70000 files show no slowdown;
one-million-file imports take about 21% longer (median wall time rises
from 6.387s to 7.747s) while saving 15 MiB RSS.

Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/rebuild.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/lib/rebuild.c b/lib/rebuild.c
index a49d4c2..52527d1 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -29,13 +29,14 @@
 #define AUFS_WH_DIROPQ		AUFS_WH_PFX AUFS_DIROPQ_NAME
 #endif
 
-/* Keep chains short for million-entry imports (16 MiB on 64-bit systems). */
-#define EROFS_REBUILD_DENTRY_HASHSIZE	1048576
+/* Use 1 MiB of bucket heads on 64-bit systems. */
+#define EROFS_REBUILD_DENTRY_HASHSIZE	65536
 
 struct erofs_rebuild_global {
 	erofs_mutex_t lock;
 	/* Init and exit are serialized against all dentry users. */
 	bool initialized;
+	/* A NULL next pointer marks a bucket that has never been used. */
 	struct list_head heads[EROFS_REBUILD_DENTRY_HASHSIZE];
 };
 
@@ -60,12 +61,9 @@ static unsigned int erofs_rebuild_dentry_hash(struct erofs_inode *parent,
 void erofs_rebuild_dentry_index_init(void)
 {
 	struct erofs_rebuild_global *rbg = &g_erofs_rebuild;
-	unsigned int i;
 
 	if (rbg->initialized)
 		return;
-	for (i = 0; i < ARRAY_SIZE(rbg->heads); ++i)
-		init_list_head(&rbg->heads[i]);
 	erofs_mutex_init(&rbg->lock);
 	rbg->initialized = true;
 }
@@ -95,7 +93,7 @@ int erofs_rebuild_dentry_index_exit(void)
 		return 0;
 	/* Keep the index alive until all indexed dentries have been freed. */
 	for (i = 0; i < ARRAY_SIZE(rbg->heads); ++i)
-		if (!list_empty(&rbg->heads[i])) {
+		if (rbg->heads[i].next && !list_empty(&rbg->heads[i])) {
 			DBG_BUGON(1);
 			return -EBUSY;
 		}
@@ -113,6 +111,7 @@ struct erofs_dentry *erofs_d_alloc_indexed(struct erofs_inode *parent,
 	unsigned int namelen, fsz;
 	struct erofs_dentry_indexed *indexed;
 	struct erofs_dentry *d;
+	struct list_head *head;
 
 	if (!rbg->initialized)
 		return erofs_d_alloc(parent, name);
@@ -129,9 +128,12 @@ struct erofs_dentry *erofs_d_alloc_indexed(struct erofs_inode *parent,
 	__erofs_d_alloc(d, parent, name, namelen);
 	indexed->parent = parent;
 	d->flags |= EROFS_DENTRY_FLAG_INDEXED;
+	head = &rbg->heads[
+		erofs_rebuild_dentry_hash(parent, d->name, d->namelen)];
 	erofs_mutex_lock(&rbg->lock);
-	list_add_tail(&indexed->list, &rbg->heads[
-		erofs_rebuild_dentry_hash(parent, d->name, d->namelen)]);
+	if (!head->next)
+		init_list_head(head);
+	list_add_tail(&indexed->list, head);
 	erofs_mutex_unlock(&rbg->lock);
 	return d;
 }
@@ -194,12 +196,14 @@ struct erofs_dentry *erofs_d_lookup(struct erofs_inode *dir, const char *name)
 
 		d = NULL;
 		erofs_mutex_lock(&rbg->lock);
-		list_for_each_entry(indexed, head, list)
-			if (indexed->parent == dir &&
-			    !strcmp(indexed->base.name, name)) {
-				d = &indexed->base;
-				break;
-			}
+		if (head->next) {
+			list_for_each_entry(indexed, head, list)
+				if (indexed->parent == dir &&
+				    !strcmp(indexed->base.name, name)) {
+					d = &indexed->base;
+					break;
+				}
+		}
 		erofs_mutex_unlock(&rbg->lock);
 		return d;
 	}
-- 
2.47.3


