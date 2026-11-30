Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728B7606A32A
	for <linux-erofs@archiver.kernel.org>; Mon, 30 Nov 2026 08:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=KR1ogtgT
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdGf80br1z2xL5;
	Mon, 30 Nov 2026 19:00:16 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=47.88.81.143
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796025615;
	cv=none; b=XHy58D4UmxYVVhQ2t8OmAe+tkYbw7+/8ztkUIq/77bI0qNpTu2aGlWO943BmP+INd2MHt/U3f2xO6I+x+E3/XU71q5l+kVSkzJ2m9cep0O+fOqlEGkRiWEKlwrgPUWdmEOjVK9YsZvolcuB8Wux3wbfYjhhx9PpMMRLc1lOFVuxhq2ivyEFj4zqMEwN87mA0AlrIaahr9WMjreFEPxZmzitbskJNVVk7qa0Qa6GjUYVeU/CDTI4KqU7AcTXFYx/WoZkpWMWjfKwSnbW0QtRzqW3ga0vQ+cGxjgElPul6bfJ4az4zMd1GwALgc0v0w4/hZNwdNUoakmR/pw6eOQcYOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796025615; c=relaxed/relaxed;
	bh=K4wwH3Okr0kUt7QKVt9dCMuPwywHPZB8oOe4LxusIHQ=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=LHPGGodmBUDh02oEvgJcB5nQIL6u53SScEo3veAnO3bZLfmzpBjYdDjt3RgWTrXn9eywo5aIueOWMaxp2zuSGw8qnFA2LngTv3DGSRf0RuW0Whzz84y9L5EqHdS4NJ8JBrn+rbo2UNYK1jIqDup4gVyEQCMg1Ml9AaMRXrMvwWRHm4QYMjGoEFLHdAIH/DvfbX5xmzegfus6TA9XFzs46jNYiwJHdnav/E00tWMEhZzpWXFCAteDnECVszeGbSqQhUmypfhwoHu+YhF8bNhkeL07ARQafd+Xqb2tI1WuvY04Ih4csgd4il444ihtdF0YpgPY94oq4qPgo2Qjfl3nWA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com; dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=KR1ogtgT; dkim-atps=neutral; spf=pass (client-ip=47.88.81.143; helo=mail-m81143.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org) smtp.mailfrom=deepseek.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=deepseek.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=deepseek.com header.i=@deepseek.com header.a=rsa-sha256 header.s=default header.b=KR1ogtgT;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=deepseek.com (client-ip=47.88.81.143; helo=mail-m81143.netease.com; envelope-from=sereno.xu@deepseek.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 306 seconds by postgrey-1.37 at boromir; Mon, 30 Nov 2026 19:00:11 AEDT
Received: from mail-m81143.netease.com (mail-m81143.netease.com [47.88.81.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdGf35wMBz2xH7
	for <linux-erofs@lists.ozlabs.org>; Mon, 30 Nov 2026 19:00:10 +1100 (AEDT)
Received: from [192.168.18.44] (unknown [115.199.251.241])
	by smtp.qiye.163.com (Hmail) with ESMTP id 567b2dab2;
	Mon, 30 Nov 2026 15:54:52 +0800 (GMT+08:00)
Message-ID: <5539e991-43e1-4129-9334-096b97cf67da@deepseek.com>
Date: Mon, 30 Nov 2026 15:54:46 +0800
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/10] erofs-utils: mkfs: support file deltas in
 manifests
To: Gao Xiang <xiang.gao@docker.com>, linux-erofs@lists.ozlabs.org
Cc: Yifan Zhao <stopire@gmail.com>
References: <20261126120221.4384-1-xiang.gao@docker.com>
 <20261127040427.99710-1-xiang.gao@docker.com>
 <20261127040427.99710-4-xiang.gao@docker.com>
From: "wy.xu" <sereno.xu@deepseek.com>
In-Reply-To: <20261127040427.99710-4-xiang.gao@docker.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa22b73175a03a3kunmc73a6f19c9f03e
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGUxLVkNMQ05CHxlJQ0xPS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSk5VSkJCVUlOSlVJT0pZV1kWGg8SFR0UWUFZT0tIVU
	pLSUJNS0pVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=KR1ogtgT4U7Mn8x7Xy/BilSDe6TOe19eMdVj5GExzHXn/cYOKtKmUAJk+guwGzyJyWHs8gAkj8XQXv7pl7a9PH9RLIJda9UpvKzNJHoHCvEABD1JuDA4vFgH2PsIDfCKpesoO7954staffJcbY9McCdMT2mXqgy6zTKv5wrAjUQ=; c=relaxed/relaxed; s=default; d=deepseek.com; v=1;
	bh=K4wwH3Okr0kUt7QKVt9dCMuPwywHPZB8oOe4LxusIHQ=;
	h=date:mime-version:subject:message-id:from;
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


在 2026/11/27 12:04, Gao Xiang 写道:
>   static int erofs_manifest_parse_record(struct erofs_importer *im,
> -				 struct erofs_inode *root, char *line)
> +		struct erofs_inode *root,
> +		char *line)
>   {
> -	char *fields[2], *token, *path;
> -	int i, ret;
> +	char *fields[3], *token, *imagepath, *srcpath;
> +	unsigned int nr = 0;
> +	bool dm_snap = false;
> +	int ret;
>   
> -	for (i = 0; i < ARRAY_SIZE(fields); ++i) {
> -		do {
> -			token = strsep(&line, " ");
> -		} while (token && !*token);
> -		if (!token)
> +	while ((token = strsep(&line, " "))) {
> +		if (!*token)
> +			continue;
> +		if (nr == ARRAY_SIZE(fields))
>   			return -EINVAL;
> -		fields[i] = token;
> +		fields[nr++] = token;
>   	}
> -	while ((token = strsep(&line, " ")))
> -		if (*token)
> -			return -EINVAL;
> +	if (!nr)
> +		return -EINVAL;
> +	if (!strncmp(fields[0], "DIFF[", 5)) {
> +		size_t len = strlen(fields[0]);
>   
> -	if (erofs_manifest_decode(fields[0]) || *fields[0] != '/' ||
> -	    erofs_manifest_decode(fields[1]))
> +		if (len <= 6 || fields[0][len - 1] != ']' || nr != 3)
> +			return -EINVAL;
> +		fields[0][len - 1] = '\0';
> +		if (strcmp(fields[0] + 5, "DM_SNAP"))
> +			return -EOPNOTSUPP;
> +		dm_snap = true;
> +	}
> +	if (nr != (dm_snap ? 3 : 2))
>   		return -EINVAL;
> -	if (asprintf(&path, "%s/%s", im->params->source, fields[1]) < 0)
> +	imagepath = fields[dm_snap ? 1 : 0];
> +	token = fields[dm_snap ? 2 : 1];

Can we get a more meaningful name here instead of "token"?


> +	if (erofs_manifest_decode(imagepath) || *imagepath != '/' ||
> +	    erofs_manifest_decode(token))
> +		return -EINVAL;
> +	if (asprintf(&srcpath, "%s/%s", im->params->source, token) < 0)
>   		return -ENOMEM;
> -	ret = erofs_manifest_load_local(im, root, fields[0], path);
> -	free(path);
> +	ret = erofs_manifest_load_local(im, root,
> +				       imagepath, srcpath, dm_snap);
> +	free(srcpath);
>   	return ret;
>   }
>   
> -/* The importer has not taken ownership of the tree on a parse error. */
> +/* The importer has not taken ownership of a new tree on a load error. */
>   static void erofs_manifest_drop_children(struct erofs_inode *dir)
>   {
>   	struct erofs_dentry *d, *next;
> @@ -253,18 +308,26 @@ static void erofs_manifest_drop_children(struct erofs_inode *dir)
>   
>   int erofs_manifest_load(struct erofs_importer *im, FILE *fp)
>   {
> -	struct erofs_inode *root;
> +	struct erofs_inode *root = im->root;
> +	bool newroot = !root;

It seems that im->root is always non-NULL.


> @@ -976,10 +977,14 @@ static int mkfs_parse_sources(int argc, char *argv[], int optind)
>   {
>   	erofs_os_stat_t st;
>   	int err, fd;
> -	char *s;
> +	char *s, *datadir = NULL;
>   
> +	if (manifest_file) {
> +		datadir = argv[--argc];
> +		if (optind == argc)
> +			goto out_datadir;
> +	}


Can we simplify the logic a bit here? somethig like:


```

-static int mkfs_parse_sources(int argc, char *argv[], int optind)
+static int mkfs_parse_rebuild_sources(int argc, char *argv[])
+{
+    for (i = 0; i < argc; ++i) {
+
+        err = erofs_dev_open(src, argv[i], O_RDONLY);

            ...

+}
+
+static int mkfs_parse_manifest_sources(int argc, char *argv[])
+{
+    const char *datadir = argv[argc - 1];
+    erofs_os_stat_t st;
+
+    if (erofs_os_stat(datadir, &st))
+        return -errno;
+    if (!S_ISDIR(st.st_mode))
+        return -ENOTDIR;
+    cfg.c_src_path = erofs_os_realpath(datadir, NULL);
+    if (!cfg.c_src_path)
+        return -errno;
+    if (argc == 1)
+        return 0;
+    return mkfs_parse_rebuild_sources(argc - 1, argv);
+}
+
+static int mkfs_parse_sources(int argc, char *argv[])
  {
+
+    if (manifest_file)
+        return mkfs_parse_manifest_sources(argc, argv);

-    if (manifest_file) {
-        datadir = argv[--argc];
-        if (optind == argc)
-            goto out_datadir;
-    }
      switch (source_mode) {
      case EROFS_MKFS_SOURCE_LOCALDIR:
-        err = erofs_os_lstat((s = argv[optind++]), &st);
-        if (err) {
+        if (erofs_os_lstat(s, &st)) {
              erofs_err("failed to stat %s: %s", s,
                    erofs_strerror(-errno));
              return -ENOENT;
          }
-        if (S_ISDIR(st.st_mode)) {
-            if (datadir)
-                return -EINVAL;
-            cfg.c_src_path = erofs_os_realpath(s, NULL);
-            if (!cfg.c_src_path) {
-                erofs_err("failed to parse source directory: %s",
-                      erofs_strerror(-errno));
-                return -ENOENT;
-            }
-            erofs_set_fs_root(cfg.c_src_path);
-        } else {
-            cfg.c_src_path = strdup(s);
-            if (!cfg.c_src_path)
-                return -ENOMEM;
-            source_mode = EROFS_MKFS_SOURCE_REBUILD;
+        if (!S_ISDIR(st.st_mode))
+            return mkfs_parse_rebuild_sources(argc, argv);
+
+        cfg.c_src_path = erofs_os_realpath(s, NULL);
+        if (!cfg.c_src_path) {
+            erofs_err("failed to parse source directory: %s",
+                  erofs_strerror(-errno));
+            return -ENOENT;
          }
+        erofs_set_fs_root(cfg.c_src_path);
          break;
...

-    if (source_mode == EROFS_MKFS_SOURCE_REBUILD) {
-        char *srcpath = cfg.c_src_path;
-        struct erofs_sb_info *src;
-
-        do {
-            src = calloc(1, sizeof(struct erofs_sb_info));
-            if (!src) {
-                erofs_rebuild_cleanup();
-                return -ENOMEM;
-            }
-
-            err = erofs_dev_open(src, srcpath, O_RDONLY);
-            if (err) {
-                free(src);
-                erofs_rebuild_cleanup();
-                return err;
-            }
-
-            /* extra device index starts from 1 */
-            src->dev = ++rebuild_src_count;
-            list_add(&src->list, &rebuild_src_list);
-        } while (optind < argc && (srcpath = argv[optind++]));
-    } else if (optind < argc) {
-        erofs_err("unexpected argument: %s\n", argv[optind]);
+    if (argc > 1) {
+        erofs_err("unexpected argument: %s\n", argv[1]);
          return -EINVAL;
      }
-out_datadir:
-    if (datadir) {
-        if (erofs_os_stat(datadir, &st))
-            return -errno;
-        if (!S_ISDIR(st.st_mode))
-            return -ENOTDIR;
-        s = erofs_os_realpath(datadir, NULL);
-        if (!s)
-            return -errno;
-        free(cfg.c_src_path);
-        cfg.c_src_path = s;
-    }
      return 0;
  }

```


Thansk,

Wenyuan


