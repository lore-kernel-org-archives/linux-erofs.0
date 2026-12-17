Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E001F606A31D
	for <linux-erofs@archiver.kernel.org>; Thu, 17 Dec 2026 01:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YD85W+i5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqXzP3CHfz30gC;
	Thu, 17 Dec 2026 12:20:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::431"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797470449;
	cv=none; b=aSZtiHlIL3VaK2+b3cCk8udk+YgJQq9RlDQr01quCIWFvGDS5ezVR11qqcnKMPH1DB2gEKoPogtgQNMJFvwT9JdZnY0JR2inIrXZR8k0FOyxb06Aj1kae/G2Qgiu2g+qf4Cf8mHo1tAfQDND8ubvRkNTbf6V53MeQDi/eV3BVrthoSTD4ISOZ0hpMWkWQMKbye66i5Mc3BAjApp0Qrngqil9jh3SYyWjKzsRwt7HUFj/JR1R+N4gyYs/TAwyb66GZ6lKjH769WmXV/FCQdcUGrAzTu3U4aNKTXtbmnIki8hbWVRw9EcWT1HBoJNQULp1AxG+4JJ30ej0a329EOeMWA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797470449; c=relaxed/relaxed;
	bh=kP0HATSc1xKA11Z2Z8BDWHJHho+EZUCjQ9H71GkzOj0=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=ofOCijtN1k8b1vOQabbdwS376hEnIiYEjmyMaa27xxClznIhVjcT6mEUOYekgLIdSvJuB1cXL7hYjNNrPI/Q+p8GShn5+TwmKuNZsYO+K7nL6i4I75z1sUTzaVdCTXMc1BDKYYgx3TOKZLyLn2pBH+0V6nVPv+WO2eXSfNlw7rcV8MuyA2dlZVG9XToay51yGlS06LDOUCyF55gCY+H9pobrhrcUyrl6W4qi6yeQ/D/bhfBXG7oLkEK+DjEKloD4F7YiTBtQbQDjeklEmp9a2qzRNAXUwWaXryQAXWyLc9t0zo84ovkc1BtgUl/TsAAY021Fj5w+ugESyIiONqlWHg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YD85W+i5; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=YD85W+i5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com [IPv6:2a00:1450:4864:20::431])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqXzM6Mpvz30WT
	for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 12:20:46 +1100 (AEDT)
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ec2361c706so23765f8f.3
        for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 17:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797470443; x=1798075243; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kP0HATSc1xKA11Z2Z8BDWHJHho+EZUCjQ9H71GkzOj0=;
        b=YD85W+i5CNZZUVdqO4KLCP5j90TYeg7w92Ysop98rwQkYulOIobWGTGSim5Ul3piGx
         rL6zb53P95EtHJ20Ay9v7Y98tIVtfJsygbdJFVlR91NsTaKug3UMDLXU7yWt9FhTjgn7
         XvH2iBtPGE52yZ57hMOEgzdPEh0HBkEJY/GsoZ0uGfzH650DeW/d3AnatQS2tI58HBG0
         ZBWWLbB9ZcoDCeHxRijEMRuKvisfCOb4Idd8KI5sRXqSaUyR1Tg2JgSsvl6k7cS4cnGK
         PbLiH3mJzDsFyGwAHDZuZx6zfwCOsFKa2MVeDaJpt50Kq8USYevOgfg1l8PtEYY2lf5i
         KRqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470443; x=1798075243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP0HATSc1xKA11Z2Z8BDWHJHho+EZUCjQ9H71GkzOj0=;
        b=OA72dmrCzqp9qfcMCUjUibEJMx5Av1wV24fMerIzX2nFZJejvo3rn8yLFnYgycB3WF
         tdY0Erg50NwJPiMa9GR+PqREHDctCSrDYNmRFyGWEZjVG2D1zwLmqqSedw+VpPIeunRJ
         3gxJc8iE9NKS04OSSmh8MbYlQhX7f9witYk+IZZZNhgE7T+7Oq05W+1McZPYXrn4ZahM
         YwdgoEMXZQSWTmGqnWwhtqXyw2NR1PaYmIdBabBpwJUKormdTZrlnIJ9lC6vh/tpozmz
         F+Wv52JuyPOFlCp9SWdecteDvNsIjmQuRCPefuqwrtrigu8s20RKO6IZbiHmyvbbnlaD
         r9Yg==
X-Gm-Message-State: AB4q+uH1A1zAvbXNPGvaorhQca2C01uLKcB/IjTwJF7FETgOgzy1NedV
	5n6pyM9wz+ofLTDShxBYtXPF1M5Poel/gMj/mDe9A0dk6fEcsf3QGlAJnjD5Zzh4EWMmNO8tB6t
	B6sN/p5I=
X-Gm-Gg: AZFdTZf8CwkFZfHTRVKngcSaD66EJcFUK6YRe8sGUlW6PO/5//pZ8J34xTZKyl4lWaq
	q6lPheCoANu6U6uPZSwZJCKo0j7UOjnZjm29L0bfauyZ8MUo2LPaCNkNFvnUl8ZjtY8LZskqZi4
	odmTxl9oojdNvfh+9kuNCXxV5Moa1hy81z9h7Ci7YoMqShBWZV80WOyXXfgwnpIpMV11Z2oC6h5
	h8m4LAfq9YkfVPi9Uc3U/uRWhMutJmaBuyeSBhYVY25XwydhhL36zxIuWdIEmSHUeDHdEvK/ImC
	BICKbJ/SGW0f21CNpPbXrDecuQzBpQO6TkrYM97L5YCt2k50lk6SRk3RNVqhihgW6IeRk3b2U77
	NBsCdKsPEHyo9B0x7+0c02AeKetBtleWF9wRNgVoaMlW4I+IBw1n/92ciRhZnnCHnMog6feW7o5
	0rWr7Q4vd6WFsWHpjsta7STYnKcLQPZd0rhIWvFXT07PN7/69S3DXLwm6iKxhElwLkGPUsoBf6E
	iiSIwwz5SGQaJ7zgbalSCwhYDnnsSrpekOUas+0GlqXm+P4P3HG9qCmIV7hgTdY4jkykXwBThFt
	hCM8mq1PTGBoAy1IaDvVae95OwhatRNfQPitXvTcObubCZ3D+PXGMwQ376xhDlr/h8/IWq3MfIN
	f8dQtj6ouWS9+eA==
X-Received: by 2002:adf:e002:0:20b0:4eb:e7ec:4119 with SMTP id ffacd0b85a97d-4ec1d0dc64bmr298194f8f.22.1797470442847;
        Wed, 16 Dec 2026 17:20:42 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:9cb4:b033:e832:a0bd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm8908332f8f.41.2026.12.16.17.20.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:20:41 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] docs: erofs: fix text style and formatting
Date: Thu, 17 Dec 2026 02:20:38 +0100
Message-ID: <20261217012038.11996-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- Clean up the overview wording, list indentation, and line wrapping

- Fix the table headers and emphasis, and keep the shared xattr diagram
  within its list item

Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 Documentation/filesystems/erofs.rst | 299 ++++++++++++++--------------
 1 file changed, 151 insertions(+), 148 deletions(-)

diff --git a/Documentation/filesystems/erofs.rst b/Documentation/filesystems/erofs.rst
index 7f4d55077848..2fcf574e5e7b 100644
--- a/Documentation/filesystems/erofs.rst
+++ b/Documentation/filesystems/erofs.rst
@@ -7,10 +7,10 @@ EROFS - Enhanced Read-Only File System
 Overview
 ========
 
-EROFS (Enhanced Read-Only File System) is a modern, efficient, and secure
-read-only kernel filesystem designed for various use cases including immutable
-system images, container images, application sandbox images, and dataset
-distribution.
+EROFS (Enhanced Read-Only File System) is a read-only Linux kernel filesystem
+designed for immutable images. Typical uses include system and container
+images, application sandbox images, VM snapshots and templates, as well as
+dataset distribution.
 
 An immutable image filesystem can be regarded as an enhanced archive format
 which allows golden images to be built once and mounted everywhere -- images are
@@ -32,61 +32,61 @@ space efficiency while maintaining high performance.
 
 In short, EROFS aims to be a better fit for the following scenarios:
 
- - As part of a secure immutable storage solution, where it needs to be
-   immutable and bit-for-bit identical to the official golden image for
-   each individual copy, in order to meet security, data sharing, and/or
-   other requirements;
+- As part of a secure immutable storage solution, where it needs to be
+  immutable and bit-for-bit identical to the official golden image for
+  each individual copy, in order to meet security, data sharing, and/or
+  other requirements;
 
- - Minimizing storage overhead with guaranteed end-to-end performance
-   by using compact (meta)data layout, optimized transparent data compression,
-   deduplication and direct access, especially for those embedded devices with
-   limited memory and high-density hosts with numerous containers.
+- Minimizing storage overhead with guaranteed end-to-end performance
+  by using compact (meta)data layout, optimized transparent data compression,
+  deduplication and direct access, especially for those embedded devices with
+  limited memory and high-density hosts with numerous containers.
 
 Here is the list of highlights:
 
- - Little endian on-disk design with 48-bit block addressing, supporting up
-   to 1 EiB filesystem capacity with 4 KiB block size;
+- Little endian on-disk design with 48-bit block addressing, supporting up
+  to 1 EiB filesystem capacity with 4 KiB block size;
 
- - Two compact inode metadata layouts for space and performance efficiency:
+- Two inode layouts for space efficiency and fast access:
 
-   ========================  ========  ======================================
-                             compact   extended
-   ========================  ========  ======================================
-   Inode core metadata size  32 bytes  64 bytes
-   Max file size             4 GiB     16 EiB (also limited by max. vol size)
-   Max uids/gids             65536     4294967296
-   Nanosecond timestamps     no        yes
-   Max hardlinks             65536     4294967296
-   ========================  ========  ======================================
+  ========================  ========  ======================================
+  Field                     compact   extended
+  ========================  ========  ======================================
+  Inode core metadata size  32 bytes  64 bytes
+  Max file size             4 GiB     16 EiB (also limited by max. vol size)
+  Max uids/gids             65536     4294967296
+  Nanosecond timestamps     no        yes
+  Max hardlinks             65536     4294967296
+  ========================  ========  ======================================
 
- - Support tailpacking inline data for better space efficiency and reduce
-   unneeded I/O amplification;
+- Support tailpacking inline data for better space efficiency and reduce
+  unneeded I/O amplification;
 
- - Block-based and file-backed distribution are both supported;
+- Block-based and file-backed distribution are both supported;
 
- - Multiple devices to reference external data blobs: inode data can be
-   optionally placed into external blobs, which enables image layering and data
-   sharing among different filesystems;
+- Multiple devices to reference external data blobs: inode data can be
+  optionally placed into external blobs, which enables image layering and data
+  sharing among different filesystems;
 
- - Inline and shared extended attributes with an optional bloom filter that
-   speeds up negative extended attribute lookups;
+- Inline and shared extended attributes with an optional bloom filter that
+  speeds up negative extended attribute lookups;
 
- - POSIX.1e ACLs by using extended attributes;
+- POSIX.1e ACLs by using extended attributes;
 
- - Transparent data compression as an option: Supported algorithms (LZ4,
-   MicroLZMA, DEFLATE and Zstandard) can be selected on a per-inode basis.
-   Both the on-disk metadata and decompression runtime have been heavily
-   optimized to minimize the overhead for better performance.
+- Transparent data compression as an option: Supported algorithms (LZ4,
+  MicroLZMA, DEFLATE and Zstandard) can be selected on a per-inode basis.
+  Both the on-disk metadata and decompression runtime have been heavily
+  optimized to minimize the overhead for better performance.
 
- - Merging tail-end data into a special inode as fragments;
+- Merging tail-end data into a special inode as fragments;
 
- - Chunk-based deduplication and rolling-hash compressed data deduplication;
+- Chunk-based deduplication and rolling-hash compressed data deduplication;
 
- - Direct I/O and FSDAX support on uncompressed inodes for use cases such as
-   secure containers, loop devices, and ramdisks that do not need page caching;
+- Direct I/O and FSDAX support on uncompressed inodes for use cases such as
+  secure containers, loop devices, and ramdisks that do not need page caching;
 
- - Page cache sharing among inodes with identical content fingerprints on
-   the same machine.
+- Page cache sharing among inodes with identical content fingerprints on
+  the same machine.
 
 For more detailed information, please refer to our documentation site:
 
@@ -106,6 +106,8 @@ linux-erofs mailing list:
 Mount options
 =============
 
+===================    =========================================================
+Option                 Description
 ===================    =========================================================
 (no)user_xattr         Setup Extended User Attributes. Note: xattr is enabled
                        by default if CONFIG_EROFS_FS_XATTR is selected.
@@ -113,9 +115,9 @@ Mount options
                        by default if CONFIG_EROFS_FS_POSIX_ACL is selected.
 cache_strategy=%s      Select a strategy for cached decompression from now on:
 
-		       ==========  =============================================
-                         disabled  In-place I/O decompression only;
-                        readahead  Cache the last incomplete compressed physical
+                       ==========  =============================================
+                       disabled    In-place I/O decompression only;
+                       readahead   Cache the last incomplete compressed physical
                                    cluster for further reading. It still does
                                    in-place I/O decompression for the rest
                                    compressed physical clusters;
@@ -123,7 +125,7 @@ cache_strategy=%s      Select a strategy for cached decompression from now on:
                                    physical clusters for further reading.
                                    It still does in-place I/O decompression
                                    for the rest compressed physical clusters.
-		       ==========  =============================================
+                       ==========  =============================================
 dax={always,never}     Use direct access (no page cache).  See
                        Documentation/filesystems/dax.rst.
 dax                    A legacy option which is an alias for ``dax=always``.
@@ -133,15 +135,16 @@ directio               (For file-backed mounts) Use direct I/O to access backing
 domain_id=%s           Specify a trusted domain ID. Filesystems sharing the same
                        domain ID can share page cache across mounts when inode
                        page sharing is enabled. (not shown in mountinfo output)
-fsoffset=%llu          Specify block-aligned filesystem offset for the primary device.
-inode_share            Enable inode page sharing for this filesystem.  Inodes with
-                       identical content within the same domain ID can share the
-                       page cache.
-source=%s              (For file-backed mounts) Specify the backing image as a path
-                       or as an already-opened file descriptor.
-superblock_share       (For file-backed mounts) Share the superblock when the same
-                       backing file is mounted more than once with compatible
-                       options.  Remount is not allowed on shared superblocks.
+fsoffset=%llu          Set the primary device's block-aligned filesystem offset.
+inode_share            Enable inode page sharing for this filesystem.  Inodes
+                       with identical content within the same domain ID can
+                       share the page cache.
+source=%s              (For file-backed mounts) Specify the backing image as a
+                       path or as an already-opened file descriptor.
+superblock_share       (For file-backed mounts) Share the superblock when the
+                       same backing file is mounted more than once with
+                       compatible options.
+                       Remount is not allowed on shared superblocks.
 ===================    =========================================================
 
 File-backed mounts
@@ -233,97 +236,97 @@ extended attributes.  Both can also be located in a special hidden inode
 called "metabox" (v6.17+), which provides a unified way to compress inode and
 xattr metadata:
 
- 1. Inode metadata view
-
-    Each valid inode is aligned to a 32-byte inode slot, matching the
-    size of a compact inode.  Inodes can be stored either inside or outside
-    the metabox inode, with a flag in the nid indicating whether they are
-    stored inside.
-
-    For inodes not in the metabox, each inode can be located directly
-    using the following formula::
-
-         inode physical position = meta_blkaddr * block_size + 32 * nid
-
-    ::
-
-                                 |-> aligned with 8B
-                                            |-> followed closely
-     + meta_blkaddr blocks                                      |-> another slot
-       _____________________________________________________________________
-     |  ...   | inode |  xattrs  | extents  | data inline | ... | inode ...
-     |________|_______|(optional)|(optional)|__(optional)_|_____|__________
-              |-> aligned with the inode slot size
-                   .                   .
-                 .                         .
-               .                              .
-             .                                    .
-           .                                         .
-         .                                              .
-       .____________________________________________________|-> aligned with 4B
-       | xattr_ibody_header | shared xattrs | inline xattrs |
-       |____________________|_______________|_______________|
-       |->    12 bytes    <-|->x * 4 bytes<-|               .
-                           .                .                 .
-                     .                      .                   .
-                .                           .                     .
-            ._______________________________.______________________.
-            | id | id | id | id |  ... | id | ent | ... | ent| ... |
-            |____|____|____|____|______|____|_____|_____|____|_____|
-                                            |-> aligned with 4B
-                                                        |-> aligned with 4B
-
-    Inodes can be 32 or 64 bytes, distinguished by the i_format field common
-    to both formats::
-
-        __________________               __________________
-       |     i_format     |             |     i_format     |
-       |__________________|             |__________________|
-       |        ...       |             |        ...       |
-       |                  |             |                  |
-       |__________________| 32 bytes    |                  |
-                                        |                  |
-                                        |__________________| 64 bytes
-
-    Xattrs, extents, and inline data follow the corresponding inode with
-    proper alignment.  Their presence depends on the inode's datalayout.
-    Five data layouts are currently supported:
-
-    ==  ====================================================================
-     0  Flat inode data without inline data (no extents)
-     1  Encoded inode
-     2  Flat inode data with inline tail data (no extents)
-     3  Encoded inode (compact indexes)
-     4  Chunk-based file (v5.15+)
-    ==  ====================================================================
-
-    The size of the optional xattrs is indicated by i_xattr_count in the inode
-    header.  Large xattrs or xattrs shared by many files can be stored in
-    shared xattr metadata rather than inlined immediately after the inode.
-
-    For inodes in the metabox, the remaining nid bits identify the inode slot
-    within the metabox's inode address space.  This data is read through the
-    metabox inode, with decompression as needed.  The metabox inode itself is
-    located outside the metabox and is identified by metabox_nid in the
-    superblock.
-
- 2. Shared xattrs metadata view
-
-    The shared xattr metadata view is similar to the inode metadata view.
-    It starts at the block indicated by xattr_blkaddr, with entries stored
-    sequentially on 4-byte boundaries.  Shared xattrs are stored either all
-    inside or all outside the metabox; this metadata view cannot be selected
-    individually for each entry.
-
-    Each shared xattr can be located using the following formula::
-
-         xattr offset = xattr_blkaddr * block_size + 4 * xattr_id
-
-    When COMPAT_SHARED_EA_IN_METABOX feature is enabled, this offset is within
-    the metabox inode's address space.  Otherwise, it is a physical position
-    in the filesystem image.
-
-::
+1. Inode metadata view
+
+   Each valid inode is aligned to a 32-byte inode slot, matching the
+   size of a compact inode.  Inodes can be stored either inside or outside
+   the metabox inode, with a flag in the nid indicating whether they are
+   stored inside.
+
+   For inodes not in the metabox, each inode can be located directly
+   using the following formula::
+
+        inode physical position = meta_blkaddr * block_size + 32 * nid
+
+   ::
+
+                                |-> aligned with 8B
+                                           |-> followed closely
+    + meta_blkaddr blocks                                      |-> another slot
+      _____________________________________________________________________
+    |  ...   | inode |  xattrs  | extents  | data inline | ... | inode ...
+    |________|_______|(optional)|(optional)|__(optional)_|_____|__________
+             |-> aligned with the inode slot size
+                  .                   .
+                .                         .
+              .                              .
+            .                                    .
+          .                                         .
+        .                                              .
+      .____________________________________________________|-> aligned with 4B
+      | xattr_ibody_header | shared xattrs | inline xattrs |
+      |____________________|_______________|_______________|
+      |->    12 bytes    <-|->x * 4 bytes<-|               .
+                          .                .                 .
+                    .                      .                   .
+               .                           .                     .
+           ._______________________________.______________________.
+           | id | id | id | id |  ... | id | ent | ... | ent| ... |
+           |____|____|____|____|______|____|_____|_____|____|_____|
+                                           |-> aligned with 4B
+                                                       |-> aligned with 4B
+
+   Inodes can be 32 or 64 bytes, distinguished by the i_format field common
+   to both formats::
+
+       __________________               __________________
+      |     i_format     |             |     i_format     |
+      |__________________|             |__________________|
+      |        ...       |             |        ...       |
+      |                  |             |                  |
+      |__________________| 32 bytes    |                  |
+                                       |                  |
+                                       |__________________| 64 bytes
+
+   Xattrs, extents, and inline data follow the corresponding inode with
+   proper alignment.  Their presence depends on the inode's datalayout.
+   Five data layouts are currently supported:
+
+   ==  ====================================================================
+    0  Flat inode data without inline data (no extents)
+    1  Encoded inode
+    2  Flat inode data with inline tail data (no extents)
+    3  Encoded inode (compact indexes)
+    4  Chunk-based file (v5.15+)
+   ==  ====================================================================
+
+   The size of the optional xattrs is indicated by i_xattr_count in the inode
+   header.  Large xattrs or xattrs shared by many files can be stored in
+   shared xattr metadata rather than inlined immediately after the inode.
+
+   For inodes in the metabox, the remaining nid bits identify the inode slot
+   within the metabox's inode address space.  This data is read through the
+   metabox inode, with decompression as needed.  The metabox inode itself is
+   located outside the metabox and is identified by metabox_nid in the
+   superblock.
+
+2. Shared xattrs metadata view
+
+   The shared xattr metadata view is similar to the inode metadata view.
+   It starts at the block indicated by xattr_blkaddr, with entries stored
+   sequentially on 4-byte boundaries.  Shared xattrs are stored either all
+   inside or all outside the metabox; this metadata view cannot be selected
+   individually for each entry.
+
+   Each shared xattr can be located using the following formula::
+
+        xattr offset = xattr_blkaddr * block_size + 4 * xattr_id
+
+   When COMPAT_SHARED_EA_IN_METABOX feature is enabled, this offset is within
+   the metabox inode's address space.  Otherwise, it is a physical position
+   in the filesystem image.
+
+   ::
 
                            |-> aligned by  4 bytes
     + xattr_blkaddr blocks                     |-> aligned with 4 bytes
@@ -335,7 +338,7 @@ Directories
 -----------
 All directories are now organized in a compact on-disk format. Note that
 each directory block is divided into index and name areas in order to support
-random file lookup, and all directory entries are _strictly_ recorded in
+random file lookup, and all directory entries are *strictly* recorded in
 alphabetical order in order to support improved prefix binary search
 algorithm (could refer to the related source code).
 
-- 
2.54.0 (Apple Git-157)


