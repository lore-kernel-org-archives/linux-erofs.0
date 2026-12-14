Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199F8606A322
	for <linux-erofs@archiver.kernel.org>; Mon, 14 Dec 2026 18:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lflMJfyH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp7KR40Wyz2yjn;
	Tue, 15 Dec 2026 05:01:31 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797271291;
	cv=none; b=Ul0v/i+ZeVP0JzhUzsskVGqjQZiB9jTYitzg/IU2+ae3AeyIcMi0HsFGf5ID9kV19qXvUk7qiPquIjmSEcmJsK7dkOwHq+4f3wC0MUWk7LjEUpz5Vz8HCvSeG5RtiSctnlmgnNgpqREIrxH1vwcKb+4nvlcGT3WzUTDsfjSra2XEIxcCqsrYinUHicVXNuwlJxp70BzNuQqX9DFjJppnHylX6wT5z+evCe+QIRYWHADICBxMtVctBp18lJJy3k50jkVn5fAt/Yl4/9Yv2HlUCkyLJ7pG8I5VzaN6NzOgKbN2dEmRdjZeHEYJ3a+kremJocqjgyhxPT/kxtCesDDA2w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797271291; c=relaxed/relaxed;
	bh=NCoxf/M+cjqbpVaM7lSnr51rtirY/c/gg8a+/6YIUHo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=DyN5/9lI5N4KQpKxF2ZpEgfUe+egGGkdOHiplVCqFn+vEG8e8FeYQ52SFTnPPvgunI5VEIOua7t1ucN++UqUZNediENnqM4uZLKRj9LJEn5kVKMFMlBsdBFeL6vHnTW+5HsVgl5rCMFmNM1jKAiuxZ5Z08276L0cgKYXpc0Krdm4Tw9tzA2xxyDnIaccjU4pDhuzSsjfmciF89DHr8WVvITR/vKZgHKuZ6oXbLKhJWsa/NNoBZ4sNS+ouf8eAT12xV1rLn41DtYzpRalX2OIwCcgt3wZp8qgXnXJ+MmMMLDxA5lmL/iJvrufXFNFs081n/uM67puIUGAXWCBvEn3zA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lflMJfyH; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=sashal@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lflMJfyH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=sashal@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp7KQ5PGMz2yMK
	for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 05:01:30 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1C13541FE3;
	Mon, 14 Dec 2026 18:01:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 214D81F00936;
	Mon, 14 Dec 2026 18:01:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797271289;
	bh=NCoxf/M+cjqbpVaM7lSnr51rtirY/c/gg8a+/6YIUHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lflMJfyHIxmQ0g98gWvO9LLMKkmfDnEwsD8k10DzDc5I3hkc4TrXLJ05tk7Zx/Bi1
	 AnE+6CBStdBhAqBqTXy5YlH3qvlNXb+VhJBAkyri3qf3EIw4QH73a8r0ZRhtiddxgu
	 tOKsWIwfr+YVliSylA7WObTY1tOSRWPxEODt8+G8j20YTFxZr5B1Go1CYS6F1q5fYE
	 A18oGPPuFM6wiM6x4l3+NoeJyVFkclm1IektZDw7ZYZmJm8zr+Wiw8QNpE6qPltTXu
	 6JQYvqYXXZXAGWGvxdF0TPxlMwU51dZD9PLAnIyllXRFQmHqarb2GtxhOesnNryBqe
	 8cN5eiAx7z6Uw==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Gao Xiang <xiang.gao@docker.com>,
	Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: linux-next: manual merge of the vfs-brauner tree with the erofs tree
Date: Mon, 14 Dec 2026 13:01:27 -0500
Message-ID: <20261214180127.1845910-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ax_xuQWM6Wetgrqw@sirena.org.uk>
References: <ax_xuQWM6Wetgrqw@sirena.org.uk>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 01:41:20PM +0000, Mark Brown wrote:
> - 		} else if (!S_ISREG(file_inode(file)->i_mode)) {
> + 		} else if (file_check_backing(file, FMODE_READ, 0)) {
> + 			fput(file);
>   			return -EINVAL;

The fput() should not be there. 69c0ecb8d3d9 ("erofs: open extra devices when
parsing mount options") dropped it from this branch: the file now stays in the
erofs_device_info and erofs_release_device_info() puts it. 8a424a87b31f
("erofs: refuse files on pseudo filesystems as backing files") only changes the
condition there, the fput() is context in that patch.

With it, a file-backed mount whose extra device is refused by
file_check_backing() puts that file twice. Seen in qemu on a merge of the two
trees with the hunk as above, with an image that has one extra device in its
device table:

  mount("img", "/mnt", "erofs", MS_RDONLY, "device=/dev/null")

  imbalanced put on file reference count
  WARNING: fs/file.c:36 at __file_ref_put_badval+0x60/0x80, CPU#1: mnt/74
  Call Trace:
   __file_ref_put+0x76/0x80
   fput+0x47/0x80
   erofs_release_device_info+0xb8/0x100
   idr_for_each+0x11a/0x1a0
   erofs_sb_free+0x4b/0xe0
   erofs_kill_sb+0x125/0x150
   deactivate_locked_super+0x9c/0x140
   get_tree_nodev+0xb5/0x120
   vfs_get_tree+0x84/0x250
   do_new_mount+0x1ef/0x580

With the fput() removed the mount fails with EINVAL and the warning is gone.

Signed-off-by: Sasha Levin <sashal@kernel.org>

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 7592676ff3859..66f77aa90a98f 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -165,7 +165,6 @@ static int erofs_init_device(struct erofs_buf *buf, struct super_block *sb,
 			dif->dax_dev = fs_dax_get_by_bdev(bdev,
 					&dif->dax_part_off, NULL, NULL);
 		} else if (file_check_backing(file, FMODE_READ, 0)) {
-			fput(file);
 			return -EINVAL;
 		} else if (erofs_is_stacked_file(file)) {
 			erofs_err(sb, "%pD: file-backed devices cannot be on stacked fses",

-- 
Thanks,
Sasha

