Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5863A606A689
	for <linux-erofs@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=jtF20wCw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jldj36rlrz30hr;
	Fri, 11 Dec 2026 03:39:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796920791;
	cv=none; b=bQuc0/IoAAncwckqir0umANWOPsv0xyRGWizLz1I1WEyKg8+cn8LV0Be5jXLOQqXSCdNQcZiDl4PvoRm+rYFCk4E/7m1wT7g4/Ei0KRdarnLi4+bCIdn0zrYPGbsf94ccOl2IJKzlkKNdQbyOD0DhOiFT/e7I+JUuWCC1ALrpDrVMtdnacK8YVODaYmALd2/TtJjkhUX/5PejjEIo6SHLgDN2Q6lwIRash2vM8HT/DeZi0BRdWEbgokx6KGO3DMJ+dUdSPgQF+uisH5/95gNJ9ZSoyQuwLxUq17wqKOoodfBW+aWfBMBB9ygsEAz60+SeDcWQq2vcH3MJVjhibvyfA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796920791; c=relaxed/relaxed;
	bh=/+BbaEKBDdxFnbefJPIn6slm1STjoMzxL7OStJwQPlA=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Wr7sFJ1iNVunsbjZqwx1uetEorTLVD1J5ub9UvltiL7xlycyE/Q3bCf6//kgS+e5fG6mox8WMoJnnwAVVVvHTeG9jUwOKJkv/ICyH5BvhYqBEJI08WCy4hJmiTMZjJjr3LMUkaNtEbsFtW39ypvaqfBHHpyzSl7eWYQgd1+zVpo9/cCiigF0WJeJiozNC8/HDPO1lvN60jy6Q0u2HiP3pFNgZezXiN5ng1bs1QuCGnuOQRNoilJpC/dGaiT1VvXUkB1Z3Df006/yPTWCs5n/W85lyWDFl7VSy8/C3fu7cYrbFPIdFje9x3MD62INE0NNcoummF2RJMgyLcJXNmagJw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=jtF20wCw; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=jtF20wCw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com [IPv6:2607:f8b0:4864:20::62c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jldj31CFbz30Wh
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 03:39:51 +1100 (AEDT)
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f3f8e00920so7077095ad.1
        for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796920788; x=1797525588; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/+BbaEKBDdxFnbefJPIn6slm1STjoMzxL7OStJwQPlA=;
        b=jtF20wCw/Rc+ZsHG08oabth/SHkZiwBPhhEJjxzVnEtZU1ZP95LZhAzyhlXngALHnP
         YvbAbePZ4yzQGEtjN+/pVMlVdVEa9UoJY3PRh1N3KuVYVX02VXwZlQg8UPHUW3RxZrYG
         keskfE/4KKU5FE0p9fFZ6BoqlLU8iaxJ5ZWl4PLZ4qiUcecj6SRw+jR+F63ZEKrBzxZU
         gHdiZpU4X1j4uO4VAn7M+5UTKtu0jNmVQIVfyO7ZRjaOMqihwArjiKv/dnp5Bb03zotp
         lvjyOud1DucGeXLR/W3aGVLy1dzwII4Cx1JpCCcVImWZzOedd4UaLbnh8NH0mOJK2ldb
         qn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920788; x=1797525588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/+BbaEKBDdxFnbefJPIn6slm1STjoMzxL7OStJwQPlA=;
        b=cx5BgzMc575ZIQz+2MEDgx1P63i93bWuIYmqQWkEns1S2vYUPCVwMBruSe1p/B9vP3
         qwGQ2nI2ebdMQg6YM/f+4hZN7Xc7KFa134QqkjE5Ic+DWKh/tVRiIu9WCPf/8Z9KFuUN
         YblPhSGA9sDL/d4OaFB/7u4l12Gi9w0LSQjhXzmwTw5ycFV//sQ5Ri0lazlMxCAiE3W0
         3Th5ABo+11ZfShewTO3N/SFRCoXGvNLgRwcEJFtlXlz1zlVCys3uq9ABo1vDBhuj+3IE
         R1JbTEeOoi7W5qpb/hkK3oaLkVMmWlY0tGN/N0Th+cyeAa6n1/iIRQCk6xpLj8CTQeOO
         j/Fg==
X-Gm-Message-State: AB4q+uGKmfyeW2bBSXmrGEH1PFphAVQIyQyhc+L2VJPnIVJZHtpLnD+R
	QbVBtmOtHHRkC9ifW5Qav4VjHRgN79byYWd+6R/xu7hsoG4xnIqT+TA065meBYN16/6dBKpOjVh
	2zR4uRuM=
X-Gm-Gg: AZFdTZc6jq92a7VGnDaLThra8b2KDsY0SwkTd4A2/UGcN5O/yb+tDKRPUfgIOvgOgCX
	zodKrUmDHUEfkCBYBzfy96npRhoSIkxT+gb1rqjMLERYRBIXk1IgrM77jfqoRs6dkbNiWF9lLQT
	+kS+eXetc4wP9FgOIYUhifSPgWO1FRoqnHLzBUj6A+1vEhwj7Eea61u3eOZMKD6FO66Qohy5N3o
	ABMQOZRy/n0TiSW6YmPh19pQ5ScN7evR5OSAl+U4Wxy7jqFVjbDVY7a4NztGZ4Hb/TiLwKvxCkQ
	BxiECvPcBeASApWuRC7N0vU9a8evjpctIXRib5F0c2O8cm2mgqi2d4nYfu7+kGrQSbz+It4KJ/T
	oFWcbBNHxd0pe3w6L5uMt540/MVq4GjDd7HVIzseLI27hroch9N2dedEwFGmqYyll8j84RumOO0
	eWtN2j8gsUEDDzmvQmdLcT3cq54Cg8IUDaXe+mq2WksOb6+HGAlAoQSbMEuOzA+juVu3HZEGd9C
	JJZEzDjk9EiF8rjU3/I3wZiGcZhrRX6CLB4QOY48cVfDq/N7iUQXlqy3EWNXifnWgRJjGaCOJK+
	4S2OcNz1ikEF7kZNJLhegqbdAtXyVZfqxm0Sfg==
X-Received: by 2002:a17:902:db09:b0:2f0:4578:138f with SMTP id d9443c01a7336-2f4573bf0f2mr25673635ad.24.1796920788526;
        Thu, 10 Dec 2026 08:39:48 -0800 (PST)
Received: from F7R9GP321C ([65.152.133.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b571esm43413375ad.15.2026.12.10.08.39.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:39:48 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Chengyu Zhu <hudsonzhu@tencent.com>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH v2 2/2] erofs: accept file descriptors for extra devices
Date: Thu, 10 Dec 2026 08:39:44 -0800
Message-ID: <20261210163944.67635-2-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210163944.67635-1-xiang.gao@docker.com>
References: <20261210163858.67419-1-xiang.gao@docker.com>
 <20261210163944.67635-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chengyu Zhu <hudsonzhu@tencent.com>

Allow passing readable file descriptors for extra devices through
FSCONFIG_SET_FD.

Signed-off-by: Chengyu Zhu <hudsonzhu@tencent.com>
Co-developed-by: Gao Xiang <xiang.gao@docker.com>
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
v1: https://lore.kernel.org/r/20261112025439.62511-1-hudson@cyzhu.com
 fs/erofs/super.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 1b02e7c1cc4c..cb8fbdb1dbd1 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -420,7 +420,7 @@ static const struct fs_parameter_spec erofs_fs_parameters[] = {
 		     erofs_param_cache_strategy),
 	fsparam_flag("dax",			Opt_dax),
 	fsparam_enum("dax",			Opt_dax_enum, erofs_dax_param_enums),
-	fsparam_string("device",		Opt_device),
+	fsparam_file_or_string("device",	Opt_device),
 	fsparam_string("domain_id",		Opt_domain_id),
 	fsparam_flag_no("directio",		Opt_directio),
 	fsparam_u64("fsoffset",			Opt_fsoffset),
@@ -532,7 +532,13 @@ static int erofs_fc_parse_param(struct fs_context *fc,
 	case Opt_device:
 		if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
 			break;
-		file = filp_open(param->string, O_RDONLY | O_LARGEFILE, 0);
+		if (param->type == fs_value_is_file) {
+			if (!(param->file->f_mode & FMODE_READ))
+				return -EBADF;
+			file = no_free_ptr(param->file);
+		} else {
+			file = filp_open(param->string, O_RDONLY | O_LARGEFILE, 0);
+		}
 		if (IS_ERR(file))
 			return PTR_ERR(file);
 		dif = kzalloc_obj(*dif);
-- 
2.54.0 (Apple Git-157)


