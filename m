Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C283A606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=IBQH0GWN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJV6y6Vz3cM8;
	Wed, 16 Dec 2026 11:03:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::433"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379402;
	cv=none; b=boWhBEhhpREq7tiFweRP2DeXpnHxcKEXomfmyBC57K0uVx+fjqFNLfDwaPfM3iawRPrhR6Qdgi2MWboW22o0OW7B5fCU9HEiAbGb9Qj02xuL7uyqwSqVAsNqFVok+Z+UmpkR+TeLtEO+qiws0aOdtK6rx3YSQiQdt6TsbbvDTNPcYEZvZGHnuWonR+o9nktOon5uFWxIZGSPyATztsC/Y2PBnrt74H4/1mSmGidPtxEYz+OaA9p3KeQqBXIgBhtf+FgjxYAunCzWE0rvwnMWHLTN/v7vzm2RRpfEXpacR6IHFWEZKjaS5a09LNNNyHjxXtyXviPpupbqbZYshaq8cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379402; c=relaxed/relaxed;
	bh=0ChG7A+8zk0/dEPhBwDdABehT6EQCY7P538XZjxMfhg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=DCgJrYI4pQkt1xsXIjsHIMmNTJoISrAeC7vIL0yeA6PxMQVB0mAU6v2sU/3KX4LBe7dcRsmfNG7l3CwPaMKm44GjSLex/wN6/fyWycpYkV30eTkT3rgM6vuuLEz9UhURwYtheEyv1WjpkmcGPkeL/T8FF++SlqYCPtfRsDqQad9OoTITPYlMGSk/RyIC2JFoxQWrybhgOZzkNCIYJbjXj0o5xr9tRf1vH63Xz91aq0yiW3tIEoMxFb23ESgTb5hYmNHcsbaH7MR2e71+fOPZPc3PeTvRIsKAhqAaq4cmfH+h6VVBOmSdiVO0J47pFbzKUji9VaAHicoGwIKo4sUi8w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=IBQH0GWN; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=IBQH0GWN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com [IPv6:2a00:1450:4864:20::433])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJV0p7Cz3cPq
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:22 +1100 (AEDT)
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4e8cea62795so703088f8f.0
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379399; x=1797984199; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ChG7A+8zk0/dEPhBwDdABehT6EQCY7P538XZjxMfhg=;
        b=IBQH0GWN5pxh/FCa2jHufvaa2F4nxopcuuhIfcCZ8jsj7zGmGip3GxBRikciyfUkyG
         DOgT6wBz8ElceMnb7NxgwJuiOMjbS8RJnKkN+403Pv6dF58Om+1w/pL0hMRnXivrSgdn
         Bvk0za8whTkz0F6ngFD+fG3lY+cHuGBq6vlJA430OU3oD/06c3GDYIaa9zZDpTwCTyyk
         EJ1Lg91cxQre2qgqF7NFgmqOiEvypnfnaDxaxU0BjlV2dcvmjt3NpLTiSpXrFKxTMuPa
         KC0oRdDJZiUUpzvQbbmQGqRRLCewUzxnW5dd0vX29jX0i1N3SGsmyHbY1F1f3e/3/XoL
         flxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379399; x=1797984199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ChG7A+8zk0/dEPhBwDdABehT6EQCY7P538XZjxMfhg=;
        b=wcpgNWH1e+tBJwe8pIfoeMqmbOU4/pu9sTZA9KEgYxA46h/IV9bnVM2LNM5xj/kvIx
         fWIk0jbq9x5pQsYeTqwhrXviISDpXJSLj26Tt+i2uBjE0qsvVOPshJV1Wdb+f1eyTcYU
         Y0xxpkpBFzmNB7G1/atfDkvo3z8K57TZSiIYaGdqiMb+MwAOZFsUxr/z1BGkL0ZHf85D
         Rxi0bQN3wL73seM6LNpln/KAjXzwTs9hw50M0xPBeIVggHgO3KBtiAqFfFNYUE/YnXhJ
         U7Zaw1CbrKC00P+CV1HpB2J4/9wWHgiZvxlIKjfXVeKxtjbYU3gC+bHP4w/syVLtpXs2
         3ltQ==
X-Gm-Message-State: AB4q+uFf2Y5BI54Fw9/OWFjTSYGOqho19NnzKkcuFfXZ6k77lZwaDF0/
	Zhssa4j9yNj0lNbLTqIbrnemaB7O1o6TwNZ3IZ/9EjDAz6XYZUIh1KYR/VAe3BMpXZMXz3ljzVY
	Tz96DfBM=
X-Gm-Gg: AZFdTZftT+Rc3pZMTK08+u8AITUM5C5QLfrSXuOG4ttEMT5gWYnF9G2vyNSrpWBu4gt
	MlEfg+ea5v/aWX4KBAKWbRGt4qT6+7yz+IlIK9D8CXQ3ZRvhI9jUBdZDTHqO/FbL8vxocrOWO9x
	ZyYk7pL9L+fM1sMuv9KwIei+kds22t+KyEbqp7p2FKUoGQp7TFL25ZQDyg0t+1MLksKxorIc+2J
	dT8ndPtrX9LMIzpjMgs896qeNBBsFScFccJQyrSLt/v8gdurs3s70DA8ckdyQBMmJW6amR/iNPz
	9X/Vb9Cl0b4lbrZZp28GeKokUP7iIhgAAKwJG3KxHGMNC22BappjE3emf7e8z3xJYNrqFHr+DkM
	yYSWr/EmR1K0L/Yh1D3N9AXA8jyWL1gmavrQT5E3f27wNXZFmllieP/4jPZvo+u8wgyp1KSRCWp
	RaqlNaJOWnRvN6O7bdQaqbENY5n2ibyX0jZoTAz4X923QNeD3khfRZmH+OWJTwJ0jSj1vPtTUKx
	2IxkfU1FKNUSb85nohOfvFkPnUx8vbC05qenloOlOecUe5zbm0MyDIcimQaicGZjSe9hSH7Nc/M
	MB3hODeFivcMrR8XfI56By2HwbH4BFDZse5SmOaUQa/FM8xuJ2Fw/hr5EVrLOKbSubtwJ6kAHnI
	mjFhXkI24hPe3UA==
X-Received: by 2002:a05:6000:2b93:b0:4e0:24a1:6428 with SMTP id ffacd0b85a97d-4ea7db7dcd1mr632483f8f.26.1797379399011;
        Tue, 15 Dec 2026 16:03:19 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:18 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 7/9] erofs-utils: mkfs: reject -m and --MZ for blob-index rebuilds
Date: Wed, 16 Dec 2026 01:02:58 +0100
Message-ID: <20261216000300.89218-7-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216000300.89218-1-xiang.gao@docker.com>
References: <20261216000300.89218-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both the metabox and the metadata zone are flushed before
erofs_update_all_devices() assigns the external device addresses.
As a result, rebuilt compressed inodes can point to the wrong
physical clusters.

Reject -m and --MZ for blob-index rebuilds before opening the
output image.  Keeping FLAT_PLAIN inodes in the unified address
space will require the same restriction.

Fixes: 1c230a485f25 ("erofs-utils: mkfs: support rebuild mode for compressed inodes")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 mkfs/main.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mkfs/main.c b/mkfs/main.c
index 2bfc3a2..22ba6b9 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -1600,6 +1600,13 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 			return err;
 	}
 
+	if (source_mode == EROFS_MKFS_SOURCE_REBUILD &&
+	    dataimport_mode == EROFS_MKFS_DATA_IMPORT_DEFAULT &&
+	    (pclustersize_metabox >= 0 || mkfscfg.inode_metazone)) {
+		erofs_err("blob-index rebuilds do not support -m or --MZ");
+		return -EOPNOTSUPP;
+	}
+
 	if (mkfscfg.omit_fsmeta && (source_mode != EROFS_MKFS_SOURCE_REBUILD ||
 			    dataimport_mode != EROFS_MKFS_DATA_IMPORT_DEFAULT)) {
 		erofs_err("--omit-fsmeta requires blob-index rebuild mode");
-- 
2.54.0 (Apple Git-157)


