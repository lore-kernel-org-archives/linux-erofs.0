Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12159606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cu7l1CN6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmV5Mx4z2yNj;
	Tue, 08 Dec 2026 04:21:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664090;
	cv=none; b=VKNT9OMsAzfzjx1yKHqGkoZ0xtZPBLNyx7IZ9i2GXIuvvAvotYhpWpIGmH/IGUMoyuS7RQHo52L0KB4AresRc57zFXPIsa+yTitVhrWAoLk0FpyqniYPRRmYQSvHj/Cp+ksEwZclnAA96buucy5LR7dxgVbUAA92BhKhtJ6G7o+mGBG6512L+verkG4JQ2/lmaUakc59iSfRyFEJu638zoyehL8Sbf4JXKcN2UUrL45B8TS2Af7RmaTLAUoBFITZyFtMh+SpRj4StYHF8zhwqyky4FMX9CBvxBFa+7HqSL+Wwv5IlKiACJxvfCw/3WikaXLxDOwDawPgWn8zbqZymg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664090; c=relaxed/relaxed;
	bh=ba15ro4E6oG3HGVCyl+JYiO/l+GemN3KAQSSjkGqJbs=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=ZQIYiM4zhiTZh18wajyQM9uanu2B74EvQq+s6kotayRa6i/SU5CZnBSBDWmArJveRCu9+/ENG8Wh9AF9SWSkOE3iKYbhEvicCcC53yAWt7xw9S+Icowmp2HHxGvkxznRE9Mt6tFlpFhSxRqaWZJJAx2BECddIFqW1sGNh8ehsIWQ+ZHoA3DTXWqftp1D1TsOAS9WgINNB5zyWpPjcjtlgfLgHEnh8fihei1VRjDIBqWvAG8ZEGvJ1crwmhGwNqPKzgDhyzpRCA5Sni0TAKUDQcbaDyVmyRrD/Rh5snZbsSkUnSU39AOYgyKhwQblqRjgZYlboxzQarMgp8sK5fSNKg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cu7l1CN6; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cu7l1CN6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmT6hCFz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:29 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F45F61826;
	Mon,  7 Dec 2026 17:21:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E78B1F00A07;
	Mon,  7 Dec 2026 17:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664087;
	bh=ba15ro4E6oG3HGVCyl+JYiO/l+GemN3KAQSSjkGqJbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cu7l1CN6lY8X0xCDx+TpYSO2gtCcA2h4Keww/VRCAD8gvQ65PBChz7eNUHLNUqJja
	 34GAcC8tNyEZBbvXZHSxFnKpgr6qnLIMcRFCRLKslxUZpGX+j7bzPVEIIRCfxLgUOw
	 RiTiIbKqtSvjWDc0els5gi8+NNBCtX2ZSZpitSsmHL+2eb5yk1M3kzEVDNMF+GTekv
	 oez/kFxouMKD0DD7Kl98RW5xVYR6ASSzFoo0irfqfiMnnKeavHNDwl8+wecSY21P5K
	 pl2fBEJ5BvnQl+AOh6FYBj9o/nD2fucveROcEhqRcgtSPCqU8SDOVUKgM1UfGIe31b
	 bnf4JNKvG5sKw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 18:20:42 +0100
Subject: [PATCH 04/10] erofs-utils: lib: keep the result of lseek() in an
 off_t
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-uapi16-manifest-v1-4-736f6e802064@kernel.org>
References: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
In-Reply-To: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1631; i=brauner@kernel.org;
 h=from:subject:message-id; bh=QzeoES+QU/UIin5JnBAi8rOCecztgvkX7p3cr4FpSQg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFur7HVj8nbAVjPlQfpE6YG9ChFqylSpy/YN0n
 uFSqE+RaCWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbq+wAKCRCOsFbVPuyx
 LbE/D/48VSkV1dAX7pvDCh1pfkzaenjhj/Nw2sU+1mjNBJVFrl7hqQKCeB1MlNnuTYbPTGXh2y5
 tPlSZG2LFCehU0X5Ma4x6xuKk9jkGm0V2ajSWO5LDfAiC0S4WeR8lF+PfRUo60H2XdpfQQs/auN
 XT9Alel2fByoznq6GAiGiiA2LEJK4eV39oW/urgv5+hOLsE7W14BFnoNefiMSPqcUI9/2xuY1/G
 HSwWyTehlv7ERCAF+1t5sM3ETmJwkLiLHqHm18fE3aumnjhrnF048MbhjuFyifqW2x1R0mqvEMh
 F1h0KKTnu4f1tUALeu4paFiHW9OVwG0tylwNd/EZNkGBHVFWbkTPI5kWBTppo8Ec1jJ8kVBwlEE
 014miURPUlqPDDawMDBo6RnZ9KopFgdrhcSMPj9+/5DrISB8miyMzXv9uGgt1wQxDj1RTXxV5vO
 BG8TPaKX/BKCaKaSL3T68WPQH/0LnLDJ4dFfqYJMkl3ROQUghzBJUTz+7z0Axo3wv9NkMWRoPNI
 zX7kPwFmccoFl8IYsyHS+BS6o09aDMXBHmsGvES1bpQkOaBnuIA9jOWfPEDbnsjsP8DvG0ccFsF
 kIaP4sHUwo7bxgwN5lIVHvsdhrAJ590arv6W4RwEsWPrgPUztqLWXSJm9TAXTz5ML56wY7keXwV
 iOmkaEvGKpUJmDA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For the 48-bit layout erofs_write_unencoded_data() seeks to the start of
the data and keeps what erofs_io_lseek() returns in an int. So data that
starts 2 GiB or more into its file fails the build. The int keeps the
low 32 bits of the offset. Whenever bit 31 of those is set they are
negative and returned as if they were an errno, and otherwise they don't
match the offset and we return -EIO.

Nothing hits that yet as every caller passes either noseek or offset 0.
But the importer for UAPI.16 file manifests added later in this series
reads data that can start anywhere in a file, as a manifest can put the
data of several files into one. So use an off_t.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 lib/inode.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/inode.c b/lib/inode.c
index b8824e2..8c17a65 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -638,6 +638,8 @@ static int erofs_write_unencoded_data(struct erofs_inode *inode,
 	int ret;
 
 	if (!noseek && erofs_sb_has_48bit(sbi)) {
+		off_t off;
+
 		if (erofs_io_lseek(vf, fpos, SEEK_DATA) == -ENXIO) {
 			ret = erofs_allocate_inode_bh_data(inode, 0, 0);
 			if (ret)
@@ -645,10 +647,10 @@ static int erofs_write_unencoded_data(struct erofs_inode *inode,
 			inode->datalayout = EROFS_INODE_FLAT_PLAIN;
 			return 0;
 		}
-		ret = erofs_io_lseek(vf, fpos, SEEK_SET);
-		if (ret < 0)
-			return ret;
-		if (ret != fpos)
+		off = erofs_io_lseek(vf, fpos, SEEK_SET);
+		if (off < 0)
+			return off;
+		if (off != (off_t)fpos)
 			return -EIO;
 	}
 

-- 
2.53.0


