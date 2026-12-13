Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC165606A31D
	for <linux-erofs@archiver.kernel.org>; Sun, 13 Dec 2026 15:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=TUqsBpEA
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnRpK2zcYz30hr;
	Mon, 14 Dec 2026 02:20:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::52b"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797175241;
	cv=none; b=ieXEkTaf8E2hok/7Y6qmVNjrRX/FKh4AeIbHpy5L7lNBf6WPbgKsQe/W6DQjQcdVTb0892j0MllOveFs3u4+pU4yN0YIKevYmz/1TDPS2vsf9tIhWLyF+RWAuUoLCbsd5gdCkNPh6n/rGKcteimfETA8GfIC2fQ6x7G6+3X3+U8q+2oO3gyicT+ed13CwJ9/yBm2p/Z8yJenbPDwyFcrov1ybLbGxYygKM4pxv7MUS5v78WwQuzpWKivfGSiBhtgKJE1AT+JqMOyA1u+eWzyVhb1V9xF5WwjIIBk9h7uJcIVI/g5zm/7e+/d0i+k76jzpzPCw4ESAm2Cr2z+ueAtaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797175241; c=relaxed/relaxed;
	bh=zEB6IX4FK8R9FylHOiE2ffrSiBFMpMUe/rQaX9w+wxg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=EZu6/gYtOtokx19srj3r9OS56Np7jCeSL3b/bBa1DHSpLhHjM9smgRpKKWhgByq7ub8rQBKq9SIQWpqztHaGdLt3be5Sev6lD9K9kVw79LJT6bXzpFa3xU+mnqJ5SYcqf5WO3I13aGGZ9tJhLvMEYRRaKlOT5P3pHI92Ne+RVoxzbKlZajBZ/03LGjo+cwFKSVA2C6MP/95/X4vCBsI8GorwKsqIu2O8Zo9iAZ+bmvr3JRpwG7OQQW2IN6U5vI0JGrhs8YrE/OBUJgVEBgpL2pwz7NM16h8L2GS1K4KwrNTTligEfxHd3mjSaCOGECI9LQdUNsXTCKvwsfcGig/eUA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=TUqsBpEA; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=TUqsBpEA;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com [IPv6:2a00:1450:4864:20::52b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnRpH6b2Pz30hg
	for <linux-erofs@lists.ozlabs.org>; Mon, 14 Dec 2026 02:20:38 +1100 (AEDT)
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2669775a12.1
        for <linux-erofs@lists.ozlabs.org>; Sun, 13 Dec 2026 07:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797175234; x=1797780034; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEB6IX4FK8R9FylHOiE2ffrSiBFMpMUe/rQaX9w+wxg=;
        b=TUqsBpEAqD+AXNerDgFuqTn5X83SF++X2np4qHUfcP0h1o3gJvVD1RIuRtbfOU444i
         lpER4nYjQuLR9oKqrz5ohTNR2/qGHLmCJXbJcWRB1+Nal/UGiGGAUje4r7pi0UlViMbE
         saBG3S5aMK1y3ck/QHl4bMtg9DVMg9mbLBHRegz6TviK3pq7v8Gv9ikGqw4/aXxTTHto
         Rs3UAtWwHnCqcUkUdxs6hhLkDgI+1TS4a7PqUr+4tHvNS1O34+5Lo8JNjMnVLbUq7a9L
         jSBcV8ZhnWqzOCDvrOMUDqrLGqkl7uDypPmlyOl3ePtsl2ECI2DsvMpt2PRM0mIa3hP2
         KyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175234; x=1797780034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zEB6IX4FK8R9FylHOiE2ffrSiBFMpMUe/rQaX9w+wxg=;
        b=E2XGLmFaHazKbSGQyp9aQz5Az/LQyGCA1UVlMQoJeT4+YnHZZRECjUJhb0ETBbx2lp
         4F7LH13+t+j3faTQWj6FWFzq/lw/O2A4txRf3OXNzQABzT2wLuZBcF8hPMe0XV4fGrJR
         v+qLHV8kLZO1mCe4D7pUaKXfF0SvOsB8f3LMY1EwBD8ubBLUd4VXtyKg4Y2zNbuKN04i
         Yde/Zb7ML2OrstaIpczJARdigmowR5y3LhDQIHPUokZoF/lzAsUwf5O5TPTph2VQkkZz
         nV+9//lQX1Td9vzfSsZ2R3iuZ1AC/3mWrEc1B75/YSYGiQXV3gEv+sFclqPprxDuplqp
         KQng==
X-Gm-Message-State: AB4q+uEhb1X3Wab50Y27D8UEkx0aZWjXINEjkfCH3m5gxWomp0pyu2fX
	ZEGivFbJwELnUdHborM6DIpSrJCT3YjSdV0SlBnxBnAjQz/r+3QP5t8a7+WKChBrJkj1VdJqZHU
	B1I8Bb7Jv+A==
X-Gm-Gg: AZFdTZdUFC3tHOq9xGXtRovxrvrs7tdVb4CjOKCC7wLqSPm4xEDv+bi6nmbzCMuWAWD
	Qgo6rbZBz/h/pHBbOg/7M7oaghRYmT0EDvFdBjfZAe3DyvDfS5mPQ5q+AQGaI2F9iLNukIEd5i6
	L84Tt052G1QTcCbi6tIcSGdTP47a+xuZv2J1pULbUGY6VztZyNZz0n4WHUhJ3VqEgTLdt2xYyiz
	VV46l3J4etcT4uaEcGYG0jLz1uVr9w03F2JVxfjPz1Z91XApbUw5EEY9KhWsqMZnUjIQs4CH0qg
	+2vvbjU09/VvT+o45TxJGyF+uvf6C7aWw+lrorkPLr6ULIspzqSrluwOqiMr5J4TH9W8Eb4bBzB
	jbaP2byq3lsy/gEIghKWNWwAGC8nASf0T9eXXbXIGcHzSJljZadp2g4Gt6ejPKlB1fZj0iuLWi2
	8lGZcJtAMBycLcEvh5UmF9x1Kzx6pzFyKx8ZiqdJZJwWkXons83MJT/Bw1w2vG+d3BeNJFWls96
	JKMKrbnEqoz0ySu69I3a/LNgGxJwkwJYGPEE9PtT+Ty0kF4iSq8zQNsDuNXYjwZ7qejHT264uxr
	Qgu5XBHdNPkdE7ZJxyfQKSu44uBelevQtPxfgd8E
X-Received: by 2002:a17:907:60c9:b0:c2e:62af:b6fe with SMTP id a640c23a62f3a-c55e9da17e9mr353578166b.8.1797175234220;
        Sun, 13 Dec 2026 07:20:34 -0800 (PST)
Received: from F7R9GP321C ([77.241.232.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788edfsm73948466b.13.2026.12.13.07.20.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:20:33 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>,
	Chao Yu <chao@kernel.org>
Subject: [PATCH] erofs: update module description and authorship
Date: Sun, 13 Dec 2026 16:20:30 +0100
Message-ID: <20261213152030.11475-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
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

Use the formal filesystem name in the module description. Credit
the EROFS Development Team to reflect that the global open source
community now leads EROFS development.

Cc: Chao Yu <chao@kernel.org>
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/super.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 8ab5b6fbe826..b0c2464fdc11 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -1204,6 +1204,6 @@ const struct super_operations erofs_sops = {
 module_init(erofs_module_init);
 module_exit(erofs_module_exit);
 
-MODULE_DESCRIPTION("Enhanced ROM File System");
-MODULE_AUTHOR("Gao Xiang, Chao Yu, Miao Xie, CONSUMER BG, HUAWEI Inc.");
+MODULE_DESCRIPTION("Enhanced Read-Only File System");
+MODULE_AUTHOR("EROFS Development Team");
 MODULE_LICENSE("GPL");
-- 
2.54.0 (Apple Git-157)


