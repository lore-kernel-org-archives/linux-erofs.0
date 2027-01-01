Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EABD606A31F
	for <linux-erofs@archiver.kernel.org>; Fri,  1 Jan 2027 13:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI5qDVst
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k14kn3fk4z2yl0;
	Sat, 02 Jan 2027 00:42:57 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798810977;
	cv=none; b=fOo77aXC9NguwrtzA8CL3rHwuGVJO1cZjY4e6pBjhhC1qKHY9wRvV/4hCUqErOqOWwshc+538jZdE+HmihnJEB9hzLMUAqYNm06omsWPIDebj8p/6i0MryAp1P44uVO9RUQJIJVdvxCSi/qU6IoErKEv2odyQLzp4+ZnvgIWoySxwewWCgrIHrvnvhVyJR5sEmxTw7S/yVvcAfPhvxUNySNT2mNrGcyiPEaC8Otn3xBUAmIEPf08RFiaWQucYKX5GERpAnczKOcdJePyN5575Tm2k7MwscRbsZbXnj2lPG2LUSwI2k4KWMt/On/BHMRDq0IMLg2SnHRkEJi/BWTIqw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798810977; c=relaxed/relaxed;
	bh=ahcN9EgYALtulZvZaSw/YUNph5BfVrCP3vD8u1OvjcQ=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=RrJMHhsq47aU5WYwMZ1+H1YF0FBrLFv+wSL+yQfb/cJJ4MTz/APWQ61EJIm60xLHtMowEWMu9o6Ql+dhTTWZxUlLh7sWriUrbkt9ucb2S1vy/1l3cvTe6anZCGjasOKk42g0tHt1xCaEv4/qz7puCcEqQpmZXQ2b0cWbY1f0wLUcIFuNPWRORxjyvsaJRtOWzr1O9bNJyS0xoQ8hUZQwda6w0L666V075N8Y4tdMsKfK+5ak+z5N4a0P8B/luRoenhsTiQT6SVXMcWXp1frN8G8cEb2aoJ2f/b5/zy209HDJF6s/bxjzpg7YpnkLYexsWwS3N0MYIixrDONPaVHNqA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI5qDVst; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI5qDVst;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=xiang@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k14km54gLz2ySN
	for <linux-erofs@lists.ozlabs.org>; Sat, 02 Jan 2027 00:42:56 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DC8D960F34
	for <linux-erofs@lists.ozlabs.org>; Fri,  1 Jan 2027 13:42:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1471C1F000C4;
	Fri,  1 Jan 2027 13:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798810973;
	bh=ahcN9EgYALtulZvZaSw/YUNph5BfVrCP3vD8u1OvjcQ=;
	h=From:To:Cc:Subject:Date;
	b=RI5qDVstjSxu0+Ey66j89cTiSST6J1xU7ZOV52avNN8MO3yDQhSlq5zPuGMFTQCUC
	 UOBsX0jYHAg9nfHLsRsOOPJexft3Fmwk20+2sZPoLHDqqLqr/yn2i6ckyAv9322IeY
	 Xclge3aWAEZyYzCEYArzdB90Q96asUf7W0L8SYnh818+OL+dWW80DNHCTv13pfShAe
	 LVmtSzwMltDnnX5hh/yMwSxR65PKccBxYZURlOjC1/skXX2QmMVe79DaxXL96noypt
	 qAasMH4gm+BEW7EdWRUt3Wd/gLrg4Lv5CbFaAtip1P7SmlIHiLC30MQEJtYKEnJ3od
	 XaqYjL5Xh9TVg==
From: Gao Xiang <xiang@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>
Subject: [PATCH 1/2] erofs-utils: lib: honor ignore_mtime in 48-bit inode selection
Date: Fri,  1 Jan 2027 13:42:20 +0000
Message-ID: <20270101134221.21001-1-xiang@kernel.org>
X-Mailer: git-send-email 2.47.3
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

The 48-bit timestamp range check bypasses ignore_mtime, causing
force-inode-compact builds to fail for out-of-range mtimes.
--ignore-mtime also retains these timestamps in extended inodes
instead of replacing them with the epoch.

Check the timestamp range only when ignore_mtime is unset.
Otherwise, clamp the mtime to the epoch as for non-48-bit layouts.

Reproducer (GNU touch):

  D=$(mktemp -d)
  mkdir "$D/src"
  touch -d @-5 "$D/src/file"
  mkfs/mkfs.erofs -E 48bit,force-inode-compact -T 4294969296 \
      --mkfs-time "$D/img" "$D/src"

Fixes: 43171e27ab44 ("erofs-utils: lib: fix compact inode timestamp overflow")
Assisted-by: OpenCode:gpt-6.1-sol
Signed-off-by: Gao Xiang <xiang@kernel.org>
---
 lib/inode.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/inode.c b/lib/inode.c
index 3f2bf26..3e891c2 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -1272,11 +1272,12 @@ static bool erofs_should_use_inode_extended(struct erofs_importer *im,
 		return true;
 	if (!erofs_is_special_identifier(path) &&
 	    inode->i_mtime != inode->sbi->epoch) {
-		/* Compact mtimes are unsigned 32-bit offsets in 48-bit layouts. */
-		if (erofs_sb_has_48bit(inode->sbi))
-			return inode->i_mtime - inode->sbi->epoch > UINT32_MAX;
-		if (!params->ignore_mtime)
+		if (!params->ignore_mtime) {
+			/* Compact mtimes are unsigned 32-bit offsets in 48-bit layouts. */
+			if (erofs_sb_has_48bit(inode->sbi))
+				return inode->i_mtime - inode->sbi->epoch > UINT32_MAX;
 			return true;
+		}
 		inode->i_mtime = inode->sbi->epoch;
 	}
 	return false;
-- 
2.47.3


