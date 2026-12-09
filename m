Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A88E606A31D
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiEiNeul
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Yv09g5z2y7r;
	Thu, 10 Dec 2026 08:01:55 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850114;
	cv=none; b=KoKgKVQuObXu0PKTUUrkYNvZ/V+kc9EisW14F2KLxkr7HQ/e6UFuJsyAPlZ68Q3qnAoTf6ZMJbo+g0jndVZOhaNBIyE486jPSHSKRM78S9swqfp51bQN64OQojRIqMu6AXbrWJw8d7xkuOM6wn/HuvOAKRwm4DndgEAaq5Xf4caRracWDsEpchWyYwO2cPbV99glJg2MqngHf3DDkdEQN2+V53mgHUsXe9VU69jHslBslhoO0h8gO1tIDRPkLLCmOhhxpMB1NN7EP89uG6lAyhnZQI6dO1Uv4J7X2RA3EaOK7xAliLxLT9GhFdKZ0Gc6mBlNXojZk4AzJInj/V0WBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850114; c=relaxed/relaxed;
	bh=ba15ro4E6oG3HGVCyl+JYiO/l+GemN3KAQSSjkGqJbs=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=aLhsA88U4tfLhdqkcDMX2K4AwAn1Awe2skamZ9L3mxehebQiuXMIlpAQNdK7spwCWmoSJB0gx9d5f4joi7It38mtXC4NfQypPk8B2iGAVTAGtB4BL5tSTQQvtSjLUMznZADTF9cERKcci8BRQCevEOEAfrkxl31MlkotwIyGvTAKeZiMCfpaC3YIQuSKfcuusDtT5HLaUc3eNB9JslZx8UG7tGY2OpaOOnBByqtao3WWr8bOH1/RJ8ESEhxUdx86AzkZrl3iNaPxIAHh869lnRuXP64PSly7CJVXFpF/K0zkwv119rbx65nLCkyA2REUYFajS9NZAx0u2Qmk5KsTEg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiEiNeul; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiEiNeul;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Yt0sCWz2xwP
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:01:54 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8890862170;
	Wed,  9 Dec 2026 21:01:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 050BA1F00A07;
	Wed,  9 Dec 2026 21:01:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850110;
	bh=ba15ro4E6oG3HGVCyl+JYiO/l+GemN3KAQSSjkGqJbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QiEiNeulxLKiTdnFB56W6F0pV1WVu+GjJcByZLGojJhdB3Pmr8I+0lo3kVhO2wPJp
	 +pCKfzfTwu0TR8l1xg4s68LXxuzWANyYi2xIHU/tMD7oQcSte7YGYaX+ScCzQk2F/2
	 ISl7caP+USrhSjucMXTRkUt5PpQ+P7oPUgV1WoVox+5aVcI4Dsxs9lRL7J9KW32IVw
	 Xmx/xRgAw9wI9AmvgorQD7tm4J7gBtdLoa7So/ilpecZQvFZdMqveA+qd7H0uddAic
	 kw2oOlhROflSUlNCltYH9GAA8StPRVIVrW0SSHLBeiUPF+FDmWAMxaqu5UgzHmFhWX
	 vMLNdkQpMDDzQ==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:13 +0100
Subject: [PATCH v2 04/10] erofs-utils: lib: keep the result of lseek() in
 an off_t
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
Message-Id: <20261209-uapi16-manifest-v2-4-1f83b72b0894@kernel.org>
References: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
In-Reply-To: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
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
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGjH+JPLnhXXajobh13Mel4+KmxORTK7lm2E
 i/A/2vhMWKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBowAKCRCOsFbVPuyx
 LbRiD/49u2UOhsyDTEC9OPPWnqOuN1FIk/xqRAvvH/GC0HxJiVmLNG5Nj5juZYlcAeBub89Dnmq
 iHd+3ULKzpnQiBBsg0LDqZ7MctPlCCQF578bvoEgAOFu0pY15//sHIhmwdIonR5h/Tucvy40wiq
 qDNReY8h5QnaMPZ3vfHCxyGnG6jfAX7+eh4eTTEdRkXZbcCvkkNZE4W8aCzUQDL2NowxQsYqGwJ
 v4D6TpY4DrYfLYjMX+n1LFkl+AvyuBP9FTIm3x5SUC6OnGCjqRB3683A9Np8aDt/r0rQebbUqh4
 m7J7Dp6eZzveYiGt32t3vFLJ8pWaTB4dLyn5bl3XOHo54p17fmYln0w0r+Vntdk2SQL7YqjVfZH
 1gD3mJ56YrzBYQ4RD7EyVD6yPSLHWKeCQvJxq4vXi12wy4xcvZjz+bVq5pPXgbWyiEHnnMa2Roh
 F9faUdaQOo4t+ebAVexGfHmQ7nOTXRPmP+fG2pU2T3LDFxEoH+Ri4ksBSp87bVMyT9nBjhNgOOU
 DGYGjXkFyD7G48aWp/RVOwlrCTg/qTw63ktLfmVZjNytE+S37P72RFX5MrnfjkD3a22y6iOne3a
 YbsZJoO8ffoAj7OCJtpCRJzHRXFQwTm7zLSgxgxcSpZk4JkOWisu8RbNuQQecSFzG4eC2tGZxjH
 k/Ihe+iQQkJlafw==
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


