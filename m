Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F4F606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 06:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHoFYAdz
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjWg05KNDz2xlh;
	Mon, 07 Dec 2026 17:00:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796623244;
	cv=none; b=dDD69fGqXJZ3mZQdEZz6FfxcnBlkw1PQFI5/w8ZXlaNl0YjeA/pggHif5sERaQ1C5fcyl26YWpKMLdRyt8baO78DJiYnsDU4bbzK4sjDyPYriOlddRF5j8bmd2icevvfKPomOVZ9Sc0XOsJt/L3h1EThs0kwO7EEtYKAzk8GfclYKKrkzNXxOzADZfDNRmwij2TrmGZcs2lmrkuYwbf5GwYAZxuxcjcVW894Bxp92XSMygt3qJ+uKZR5JmBxC1SxC/Em8uiVQAgJAo6FsFzyARFnjIuiQqc5nJd5hSZM0OylMqJaH/THfXloFHHFw2QZIi2upMibxR6NEITjthH0Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796623244; c=relaxed/relaxed;
	bh=SoyOMbLV5IJgR/VHZVV1gkH178Cj8HG64kR3NbkfxLs=;
	h=Date:From:To:Cc:Subject:Message-ID; b=Xuu24iQ46rjllX0T9WJRWk606/JKDdfc2V0TUZpxgbqctgcqq+7VI9cQ7WA7jrROEFr9FQpnBHRRAZzd95/VOdlphvK5O/UMYS1BEsU79wviAGG3/sGZdAuX0HybnTNoYgvblDlPFOk4qCbYCn4Nw6H8PNpOCDv+15i5PZQHUl0RqKbBbXJEzC6Ts4vWCYnj9ex0/7wp7lkgXHvdmAwhQkJZGTbirzV81wnI6dqvCUK34xHUTN+I2ASkvdbPP2PcfTpVFBP5VjMyXTnDkv0OCYaUM1n8EF1R9UtRw66avv8rb9MjSMEt1P1riEdQwsoikSpsZCn1X6VKj2BLNLEIHA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHoFYAdz; dkim-atps=neutral; spf=pass (client-ip=192.198.163.4; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHoFYAdz;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.4; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjWfx51drz2xjN
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 17:00:39 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796623241; x=1828159241;
  h=date:from:to:cc:subject:message-id;
  bh=u74WItlgk8tbAUAoD8SkFGK2LSQdUHqU9N4Bu+2C4SM=;
  b=lHoFYAdznGH8flazMgUt/EN7DdcophVw2jx5J/hUGPJtYqtpd8qRLMsJ
   aOxg11z68dHk0dAzGDb9z+s2oXvvOMo8N5oRN52gUjEiEU3LDRviGFOhj
   aGqEpBQYrredA88J7wYLwLrcZNT7uWl8LrYi49p7XOA4pip2rNujSQMSY
   iugd8NSvBRejwqizk96BU3/F13Kt/Yc9ubejEWkX56Owqq5JCwXaWoDB9
   HQcaxG5ihwcjpzdH1ZdHPP3uRVTNtS27lD4seb0CIwFEfK6puIeR4sg55
   WkYZ5lRx4HtH6yPkfHw8RsAv8Dqk/tvzPZZvcBS5U8iathzVDWUy3R2pU
   A==;
X-CSE-ConnectionGUID: ky8KQfZgSNaNlbTiODho1A==
X-CSE-MsgGUID: ILygS6x2QEWC2kGilrR+1g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="272590"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="272590"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:00:37 -0800
X-CSE-ConnectionGUID: UoWT5HFLSneVyHxGbdwcpw==
X-CSE-MsgGUID: w+Iw/EzTS46zhvfhUdYB0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14767872"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 06 Dec 2026 22:00:35 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaRm5-000000005Oc-1RUR;
	Mon, 07 Dec 2026 06:00:33 +0000
Date: Mon, 07 Dec 2026 07:00:16 +0100
From: kernel test robot <lkp@intel.com>
To: YanXin Li <fadouse@pm.me>
Cc: oe-kbuild-all@lists.linux.dev, Xiang Gao <xiang@kernel.org>,
 linux-erofs@lists.ozlabs.org
Subject: [xiang-erofs:fixes 5/5] fs/erofs/super.c:275:54: error: use
 of undeclared identifier 'data'; did you mean '_data'?
Message-ID: <20261207065551.qC3wIVCv-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git fixes
head:   83e569b475d337ee14dd9dd6c940b6797473e717
commit: 83e569b475d337ee14dd9dd6c940b6797473e717 [5/5] erofs: validate fsoffset alignment and fix metadata reads
config: loongarch-randconfig-2200-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207065551.qC3wIVCv-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 41615e87e7aabd6a85e3cb2f1bbfaced36e0f9fb)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207065551.qC3wIVCv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261207065551.qC3wIVCv-lkp@intel.com/

All errors (new ones prefixed by >>):

>> fs/erofs/super.c:275:54: error: use of undeclared identifier 'data'; did you mean '_data'?
     275 |                 erofs_err(sb, "cannot read erofs superblock: %pe", data);
         |                                                                    ^~~~
         |                                                                    _data
   fs/erofs/internal.h:25:41: note: expanded from macro 'erofs_err'
      25 |         _erofs_printk(sb, KERN_ERR fmt "\n", ##__VA_ARGS__)
         |                                                ^~~~~~~~~~~
   include/asm-generic/sections.h:36:13: note: '_data' declared here
      36 | extern char _data[], _sdata[], _edata[];
         |             ^
   1 error generated.


vim +275 fs/erofs/super.c

dfeab2e95a75a4 fs/erofs/super.c              Gao Xiang           2021-10-14  265  
99634bf388db04 fs/erofs/super.c              Gao Xiang           2019-09-04  266  static int erofs_read_superblock(struct super_block *sb)
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  267  {
2c534624ae7010 fs/erofs/super.c              Hongzhen Luo        2024-08-06  268  	struct erofs_sb_info *sbi = EROFS_SB(sb);
ed6e0401e68bdf fs/erofs/super.c              Jeffle Xu           2022-02-09  269  	struct erofs_buf buf = __EROFS_BUF_INITIALIZER;
0259f209487c83 fs/erofs/super.c              Gao Xiang           2019-09-04  270  	struct erofs_super_block *dsb;
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  271  	int ret;
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  272  
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  273  	dsb = erofs_read_metabuf(&buf, sb, EROFS_SUPER_OFFSET, false);
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  274  	if (IS_ERR(dsb)) {
bb6713757f26cb fs/erofs/super.c              Zhiguo Niu          2026-12-01 @275  		erofs_err(sb, "cannot read erofs superblock: %pe", data);
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  276  		return PTR_ERR(dsb);
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  277  	}
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  278  
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  279  	ret = -EINVAL;
0259f209487c83 fs/erofs/super.c              Gao Xiang           2019-09-04  280  	if (le32_to_cpu(dsb->magic) != EROFS_SUPER_MAGIC_V1) {
4f761fa253b49f fs/erofs/super.c              Gao Xiang           2019-09-04  281  		erofs_err(sb, "cannot find valid erofs superblock");
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  282  		goto out;
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  283  	}
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  284  
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  285  	sbi->blkszbits = dsb->blkszbits;
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  286  	if (sbi->blkszbits < 9 || sbi->blkszbits > PAGE_SHIFT) {
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  287  		erofs_err(sb, "blkszbits %u isn't supported", sbi->blkszbits);
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  288  		goto out;
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  289  	}
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  290  	if (sbi->dif0.fsoff & ((1UL << sbi->blkszbits) - 1)) {
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  291  		erofs_err(sb, "fsoffset %llu is not aligned to block size %lu",
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  292  			  sbi->dif0.fsoff, 1UL << sbi->blkszbits);
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  293  		goto out;
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  294  	}
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  295  	if (dsb->dirblkbits) {
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  296  		erofs_err(sb, "dirblkbits %u isn't supported", dsb->dirblkbits);
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  297  		goto out;
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  298  	}
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  299  
b858a4844cfba3 fs/erofs/super.c              Pratik Shinde       2019-11-04  300  	sbi->feature_compat = le32_to_cpu(dsb->feature_compat);
de06a6a375414b fs/erofs/super.c              Gao Xiang           2021-03-29  301  	if (erofs_sb_has_sb_chksum(sbi)) {
83e569b475d337 fs/erofs/super.c              YanXin Li           2026-12-07  302  		ret = erofs_superblock_csum_verify(sb, dsb);
b858a4844cfba3 fs/erofs/super.c              Pratik Shinde       2019-11-04  303  		if (ret)
b858a4844cfba3 fs/erofs/super.c              Pratik Shinde       2019-11-04  304  			goto out;
b858a4844cfba3 fs/erofs/super.c              Pratik Shinde       2019-11-04  305  	}
b858a4844cfba3 fs/erofs/super.c              Pratik Shinde       2019-11-04  306  
0508c1ad0f264a fs/erofs/super.c              Wei Yongjun         2021-05-19  307  	ret = -EINVAL;
2c534624ae7010 fs/erofs/super.c              Hongzhen Luo        2024-08-06  308  	sbi->feature_incompat = le32_to_cpu(dsb->feature_incompat);
2c534624ae7010 fs/erofs/super.c              Hongzhen Luo        2024-08-06  309  	if (sbi->feature_incompat & ~EROFS_ALL_FEATURE_INCOMPAT) {
2c534624ae7010 fs/erofs/super.c              Hongzhen Luo        2024-08-06  310  		erofs_err(sb, "unidentified incompatible feature %x, please upgrade kernel",
2c534624ae7010 fs/erofs/super.c              Hongzhen Luo        2024-08-06  311  			  sbi->feature_incompat & ~EROFS_ALL_FEATURE_INCOMPAT);
5efe5137f05bbb drivers/staging/erofs/super.c Gao Xiang           2019-06-13  312  		goto out;
2c534624ae7010 fs/erofs/super.c              Hongzhen Luo        2024-08-06  313  	}
5efe5137f05bbb drivers/staging/erofs/super.c Gao Xiang           2019-06-13  314  
14373711dd54be fs/erofs/super.c              Gao Xiang           2021-03-29  315  	sbi->sb_size = 128 + dsb->sb_extslots * EROFS_SB_EXTSLOT_SIZE;
d3c4bdcc756e60 fs/erofs/super.c              Jingbo Xu           2023-03-13  316  	if (sbi->sb_size > PAGE_SIZE - EROFS_SUPER_OFFSET) {
14373711dd54be fs/erofs/super.c              Gao Xiang           2021-03-29  317  		erofs_err(sb, "invalid sb_extslots %u (more than a fs block)",
14373711dd54be fs/erofs/super.c              Gao Xiang           2021-03-29  318  			  sbi->sb_size);
14373711dd54be fs/erofs/super.c              Gao Xiang           2021-03-29  319  		goto out;
14373711dd54be fs/erofs/super.c              Gao Xiang           2021-03-29  320  	}
61ba89b5790557 fs/erofs/super.c              Gao Xiang           2025-03-10  321  	sbi->dif0.blocks = le32_to_cpu(dsb->blocks_lo);
0259f209487c83 fs/erofs/super.c              Gao Xiang           2019-09-04  322  	sbi->meta_blkaddr = le32_to_cpu(dsb->meta_blkaddr);
b17500a0fdbae1 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  323  #ifdef CONFIG_EROFS_FS_XATTR
0259f209487c83 fs/erofs/super.c              Gao Xiang           2019-09-04  324  	sbi->xattr_blkaddr = le32_to_cpu(dsb->xattr_blkaddr);
6a318ccd7e0837 fs/erofs/super.c              Jingbo Xu           2023-04-08  325  	sbi->xattr_prefix_start = le32_to_cpu(dsb->xattr_prefix_start);
6a318ccd7e0837 fs/erofs/super.c              Jingbo Xu           2023-04-08  326  	sbi->xattr_prefix_count = dsb->xattr_prefix_count;
fd73a4395d477a fs/erofs/super.c              Jingbo Xu           2023-07-22  327  	sbi->xattr_filter_reserved = dsb->xattr_filter_reserved;
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  328  	if (erofs_sb_has_ishare_xattrs(sbi)) {
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  329  		if (dsb->ishare_xattr_prefix_id >= sbi->xattr_prefix_count) {
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  330  			erofs_err(sb, "invalid ishare xattr prefix id %u",
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  331  				  dsb->ishare_xattr_prefix_id);
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  332  			ret = -EFSCORRUPTED;
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  333  			goto out;
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  334  		}
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  335  		sbi->ishare_xattr_prefix_id = dsb->ishare_xattr_prefix_id;
e0bf7d1c074dc4 fs/erofs/super.c              Hongzhen Luo        2026-01-23  336  	}
b17500a0fdbae1 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  337  #endif
8a76568225deae fs/erofs/super.c              Gao Xiang           2019-09-04  338  	sbi->islotbits = ilog2(sizeof(struct erofs_inode_compact));
2e1473d5195f9c fs/erofs/super.c              Gao Xiang           2025-03-10  339  	if (erofs_sb_has_48bit(sbi) && dsb->rootnid_8b) {
2e1473d5195f9c fs/erofs/super.c              Gao Xiang           2025-03-10  340  		sbi->root_nid = le64_to_cpu(dsb->rootnid_8b);
0b96d9bed324a1 fs/erofs/super.c              Gao Xiang           2025-08-07  341  		sbi->dif0.blocks = sbi->dif0.blocks |
0b96d9bed324a1 fs/erofs/super.c              Gao Xiang           2025-08-07  342  				((u64)le16_to_cpu(dsb->rb.blocks_hi) << 32);
2e1473d5195f9c fs/erofs/super.c              Gao Xiang           2025-03-10  343  	} else {
61ba89b5790557 fs/erofs/super.c              Gao Xiang           2025-03-10  344  		sbi->root_nid = le16_to_cpu(dsb->rb.rootnid_2b);
2e1473d5195f9c fs/erofs/super.c              Gao Xiang           2025-03-10  345  	}
cb9bce79514392 fs/erofs/super.c              Jingbo Xu           2023-04-07  346  	sbi->packed_nid = le64_to_cpu(dsb->packed_nid);
414091322c6363 fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  347) 	if (erofs_sb_has_metabox(sbi)) {
643575d5a4f24b fs/erofs/super.c              Gao Xiang           2025-12-29  348  		ret = -EFSCORRUPTED;
414091322c6363 fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  349) 		if (sbi->sb_size <= offsetof(struct erofs_super_block,
414091322c6363 fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  350) 					     metabox_nid))
643575d5a4f24b fs/erofs/super.c              Gao Xiang           2025-12-29  351  			goto out;
414091322c6363 fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  352) 		sbi->metabox_nid = le64_to_cpu(dsb->metabox_nid);
414091322c6363 fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  353) 		if (sbi->metabox_nid & BIT_ULL(EROFS_DIRENT_NID_METABOX_BIT))
643575d5a4f24b fs/erofs/super.c              Gao Xiang           2025-12-29  354  			goto out;		/* self-loop detection */
414091322c6363 fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  355) 	}
0259f209487c83 fs/erofs/super.c              Gao Xiang           2019-09-04  356  	sbi->inos = le64_to_cpu(dsb->inos);
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  357  
2e1473d5195f9c fs/erofs/super.c              Gao Xiang           2025-03-10  358  	sbi->epoch = (s64)le64_to_cpu(dsb->epoch);
2e1473d5195f9c fs/erofs/super.c              Gao Xiang           2025-03-10  359  	sbi->fixed_nsec = le32_to_cpu(dsb->fixed_nsec);
cc69a681b2573e fs/erofs/super.c              Huang Xiaojia       2024-06-24  360  	super_set_uuid(sb, (void *)dsb->uuid, sizeof(dsb->uuid));
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  361  
1cf12c7177410a fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  362) 	if (dsb->volume_name[0]) {
1cf12c7177410a fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  363) 		sbi->volume_name = kstrndup(dsb->volume_name,
1cf12c7177410a fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  364) 					    sizeof(dsb->volume_name), GFP_KERNEL);
3afa4da38802a4 fs/erofs/super.c              Gao Xiang           2025-12-29  365  		if (!sbi->volume_name) {
3afa4da38802a4 fs/erofs/super.c              Gao Xiang           2025-12-29  366  			ret = -ENOMEM;
3afa4da38802a4 fs/erofs/super.c              Gao Xiang           2025-12-29  367  			goto out;
3afa4da38802a4 fs/erofs/super.c              Gao Xiang           2025-12-29  368  		}
1cf12c7177410a fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  369) 	}
1cf12c7177410a fs/erofs/super.c              Bo Liu (OpenAnolis  2025-09-23  370) 
7cef3c8341940f fs/erofs/super.c              Gao Xiang           2026-01-29  371  	if (IS_ENABLED(CONFIG_EROFS_FS_ZIP)) {
efb4fb02cef3ab fs/erofs/super.c              Gao Xiang           2023-10-22  372  		ret = z_erofs_parse_cfgs(sb, dsb);
dfeab2e95a75a4 fs/erofs/super.c              Gao Xiang           2021-10-14  373  		if (ret < 0)
dfeab2e95a75a4 fs/erofs/super.c              Gao Xiang           2021-10-14  374  			goto out;
7cef3c8341940f fs/erofs/super.c              Gao Xiang           2026-01-29  375  	} else if (dsb->u1.available_compr_algs ||
7cef3c8341940f fs/erofs/super.c              Gao Xiang           2026-01-29  376  		   erofs_sb_has_lz4_0padding(sbi)) {
7cef3c8341940f fs/erofs/super.c              Gao Xiang           2026-01-29  377  		erofs_err(sb, "compression disabled, unable to mount compressed EROFS");
7cef3c8341940f fs/erofs/super.c              Gao Xiang           2026-01-29  378  		ret = -EOPNOTSUPP;
7cef3c8341940f fs/erofs/super.c              Gao Xiang           2026-01-29  379  		goto out;
7cef3c8341940f fs/erofs/super.c              Gao Xiang           2026-01-29  380  	}
dfeab2e95a75a4 fs/erofs/super.c              Gao Xiang           2021-10-14  381  
ba73eadd23d1c2 fs/erofs/super.c              Jeffle Xu           2022-05-12  382  	ret = erofs_scan_devices(sb, dsb);
ab92184ff8f129 fs/erofs/super.c              Yue Hu              2021-12-28  383  
0f24e3c05afeac fs/erofs/super.c              Gao Xiang           2025-03-10  384  	if (erofs_sb_has_48bit(sbi))
0f24e3c05afeac fs/erofs/super.c              Gao Xiang           2025-03-10  385  		erofs_info(sb, "EXPERIMENTAL 48-bit layout support in use. Use at your own risk!");
414091322c6363 fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  386) 	if (erofs_sb_has_metabox(sbi))
414091322c6363 fs/erofs/super.c              Bo Liu (OpenAnolis  2025-07-22  387) 		erofs_info(sb, "EXPERIMENTAL metadata compression support in use. Use at your own risk!");
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  388  out:
ed6e0401e68bdf fs/erofs/super.c              Jeffle Xu           2022-02-09  389  	erofs_put_metabuf(&buf);
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  390  	return ret;
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  391  }
ba2b77a8202287 drivers/staging/erofs/super.c Gao Xiang           2018-07-26  392  

:::::: The code at line 275 was first introduced by commit
:::::: bb6713757f26cb11a12723b7a8ae0ec6e7200eeb erofs: print error code in erofs_err() of erofs_readdir

:::::: TO: Zhiguo Niu <zhiguo.niu@unisoc.com>
:::::: CC: Gao Xiang <xiang@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

