Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D4C606A338
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 03:38:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TbUX2czL
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jk4Sc751Rz2y71;
	Tue, 08 Dec 2026 14:38:40 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796701120;
	cv=none; b=JS+yvQdEJxTKNmvuoWi1URTN4pPKTsnBaVJ+3oKEcTD7MtcTOAisQ4UMcQ+4Kz4P/paCAJHn869X3a3QZuGv4jtxgNHvg2qKgeVvzVobFYdH73OTMA5Xx4VLZ6XqLlb2NVEVXDvCC6ul5+rnB3cvX8eJbZVSrEWJO++/qYXAt4D+NfjVHBxRh63AT/Jz50AqJd3DmboOhAyeZHKOUwCdIT7SkcAPeqJIG6kJWloOoDLDrB1Ru4RTYKrv3nNiNvAHRSXmEMxJ0VxLgvhT7IoivszLr+JREX7S215HthX6VhCWALN5pVaqA6mgzOWzqF8xqhXtWchncZcdH/kezIQq3A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796701120; c=relaxed/relaxed;
	bh=zPtIWHUwSMf95ItKEWnwgaP6qcpLf6Pnh/syKmcSbec=;
	h=Date:From:To:Cc:Subject:Message-ID; b=SIu1vuFoTm7VLUoSkIITT9bbJkhLgqxHuSH0HYAmh+5tG+VHE+QBsNWZICw5Ac99Jv6gthtgG46a5inldeexaCanN/FtT6Af8gkNS4o1aO/qDnFps5hqTCxTuUIz2d97ftyGFly2RollRo7HDaSKy0FZf3IuY4LeAkKBLf9ALw4tq0R64zCYAb1B75AWfiVejvkJpgfzmN7sRTsq2mG2Xri0ss0DbUKyfwCXPVecI6LnzgK32Yy9uHvBbSb6o0yjYfQc9rwyp6er8pg/1suW40bmjidkAnpd0igt6W6MIJVDgN1PZKmZ591IHiUJJ43KauBtPm/tZ7ld3p8r1QVoGQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TbUX2czL; dkim-atps=neutral; spf=pass (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TbUX2czL;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.13; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jk4Sb0syqz2y2B
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 14:38:38 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796701119; x=1828237119;
  h=date:from:to:cc:subject:message-id;
  bh=zPtIWHUwSMf95ItKEWnwgaP6qcpLf6Pnh/syKmcSbec=;
  b=TbUX2czLU1W/3wk+2RS0yYsxq2Pq9mthvdea5XoQTyAj4EsKKHmBzKoA
   DhGNl3okdO2Q9H4j4Pl1MR3rlDWmHNHDd/oqZhFcbuiCpBybDsYyOHg9y
   3xhBbAufWdiyfCcWvTYWuzc8CHUvOlQR+Y+fPm+amcgaMyuunMZeXVpeF
   RiU6YsxLpyvDSFCSosoWHYcC67AGARSzv55EQu3Zcn8raZM94GZjuJLQj
   d/bTjXI0C+xRQyDmm1I4QVOYvWwgrQkzPoXE63kHy0+HmFJmFW9z/Wrzh
   LQh60XSOAtIIaCHnswczS4h+J3mpzrZsptAh+uEeMyEkXrUDBFdditlYn
   Q==;
X-CSE-ConnectionGUID: xVlm7afmSxiMyZre8YYlCg==
X-CSE-MsgGUID: Eb+8NXmBQlOwUzXXx4fESA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5611695"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5611695"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:38:37 -0800
X-CSE-ConnectionGUID: aE9yY0TxROaxkkain9UfqA==
X-CSE-MsgGUID: yhGraoedRsWOMUOfRKyZlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15119172"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 07 Dec 2026 19:38:35 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xam2C-00000001r3L-2Skl;
	Tue, 08 Dec 2026 03:38:32 +0000
Date: Tue, 08 Dec 2026 11:37:43 +0800
From: kernel test robot <lkp@intel.com>
To: Gao Xiang <xiang.gao@docker.com>
Cc: Xiang Gao <xiang@kernel.org>, linux-erofs@lists.ozlabs.org
Subject: [xiang-erofs:dev-test] BUILD SUCCESS
 c9f1f6a547f699016bbe3425ea34828b042139c7
Message-ID: <20261208113743.MkVcEL3C-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git dev-test
branch HEAD: c9f1f6a547f699016bbe3425ea34828b042139c7  erofs: validate fsoffset alignment and fix metadata reads

elapsed time: 1035m

configs tested: 617
configs skipped: 15

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                             alldefconfig    gcc-16.2.0
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261207    gcc-10.5.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261207    gcc-10.5.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2200-20261207    gcc-10.5.0 smatch
alpha                randconfig-r2104-20261207    gcc-8.5.0  cocci
alpha                randconfig-r2105-20261207    gcc-8.5.0  cocci
alpha                randconfig-r2108-20261208    clang-22   cocci
alpha                randconfig-r2109-20261207    gcc-14     cocci
alpha                randconfig-r2109-20261207    gcc-14.4.0 cocci
alpha                randconfig-r2304-20261207    gcc-11.5.0 sparse
alpha                randconfig-r2307-20261208    gcc-15.3.0 sparse
alpha                randconfig-r2308-20261207    gcc-8.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                             hsdk_defconfig    clang-17
arc                         nsim_700_defconfig    clang-24
arc                   randconfig-2000-20261207    gcc-12.5.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2001-20261207    gcc-12.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2002-20261207    gcc-12.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2003-20261207    gcc-12.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2004-20261207    gcc-12.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2005-20261207    gcc-12.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2006-20261207    gcc-16.2.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2007-20261207    gcc-16.2.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2200-20261207    gcc-8.5.0  smatch
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                  randconfig-r2100-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2105-20261207    clang-17   cocci
arc                  randconfig-r2106-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2108-20261207    gcc-8.5.0  cocci
arc                  randconfig-r2310-20261207    gcc-8.5.0  sparse
arc                            tb10x_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                          lpc32xx_defconfig    clang-17
arm                   randconfig-2000-20261207    clang-24
arm                   randconfig-2001-20261207    clang-24
arm                   randconfig-2002-20261207    clang-24
arm                   randconfig-2003-20261207    gcc-16.2.0
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2004-20261207    gcc-16.2.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2005-20261207    gcc-16.2.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2006-20261207    gcc-16.2.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2200-20261207    clang-24   smatch
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                  randconfig-r2101-20261207    clang-17   cocci
arm                  randconfig-r2102-20261207    gcc-16.2.0 cocci
arm                  randconfig-r2104-20261207    clang-17   cocci
arm                  randconfig-r2107-20261207    gcc-8.5.0  cocci
arm                  randconfig-r2109-20261207    gcc-8.5.0  cocci
arm                  randconfig-r2300-20261208    clang-22   sparse
arm                  randconfig-r2306-20261207    clang-17   sparse
arm                  randconfig-r2306-20261207    gcc-16.2.0 sparse
arm                         realview_defconfig    clang-17
arm                         realview_defconfig    gcc-16.2.0
arm                              rpc_defconfig    gcc-16.2.0
arm                            tegra_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-2000-20261207    clang-24
arm64                 randconfig-2001-20261207    clang-24
arm64                 randconfig-2002-20261207    clang-24
arm64                 randconfig-2003-20261207    gcc-8.5.0
arm64                 randconfig-2004-20261207    gcc-8.5.0
arm64                 randconfig-2005-20261207    gcc-8.5.0
arm64                 randconfig-2006-20261207    gcc-8.5.0
arm64                 randconfig-2200-20261207    gcc-8.5.0  smatch
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                randconfig-r2104-20261207    gcc-8.5.0  cocci
arm64                randconfig-r2106-20261207    gcc-15.3.0 cocci
arm64                randconfig-r2107-20261208    gcc-13     cocci
arm64                randconfig-r2110-20261207    gcc-8.5.0  cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    clang-17
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-2000-20261207    clang-17
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2001-20261207    clang-17
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2002-20261207    gcc-8.5.0
csky                  randconfig-2003-20261207    gcc-8.5.0
csky                  randconfig-2200-20261207    gcc-14.4.0 smatch
csky                 randconfig-r2100-20261207    gcc-13.5.0 cocci
csky                 randconfig-r2103-20261207    gcc-15.3.0 cocci
csky                 randconfig-r2104-20261207    gcc-13.5.0 cocci
csky                 randconfig-r2109-20261207    clang-24   cocci
csky                 randconfig-r2109-20261207    gcc-15.3.0 cocci
csky                 randconfig-r2300-20261208    gcc-11.5.0 sparse
csky                 randconfig-r2301-20261207    gcc-14     sparse
csky                 randconfig-r2303-20261208    gcc-11.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261207    clang-17
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2001-20261207    clang-17
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2002-20261207    gcc-8.5.0
hexagon               randconfig-2003-20261207    gcc-8.5.0
hexagon               randconfig-2200-20261207    clang-17   smatch
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon              randconfig-r2103-20261207    clang-24   cocci
hexagon              randconfig-r2103-20261207    gcc-13.5.0 cocci
hexagon              randconfig-r2103-20261207    gcc-8.5.0  cocci
hexagon              randconfig-r2105-20261207    clang-24   cocci
hexagon              randconfig-r2309-20261208    gcc-15.3.0 sparse
hexagon              randconfig-r2310-20261207    clang-17   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261207    gcc-14
i386                  randconfig-2000-20261207    gcc-14
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261207    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261207    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261207    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261207    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261207    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261207    gcc-14
i386                  randconfig-2007-20261207    gcc-14
i386                  randconfig-2008-20261207    gcc-14
i386                  randconfig-2009-20261207    gcc-14
i386                  randconfig-2010-20261207    gcc-14
i386                  randconfig-2011-20261207    gcc-14
i386                  randconfig-2012-20261207    gcc-14
i386                  randconfig-2100-20261207    clang-22   cocci
i386                  randconfig-2101-20261207    clang-22   cocci
i386                  randconfig-2102-20261207    clang-22   cocci
i386                  randconfig-2103-20261207    clang-22   cocci
i386                  randconfig-2104-20261207    clang-22   cocci
i386                  randconfig-2105-20261207    clang-22   cocci
i386                  randconfig-2200-20261207    clang-22   smatch
i386                  randconfig-2300-20261207    clang-22   sparse
i386                  randconfig-2301-20261207    clang-22   sparse
i386                  randconfig-2302-20261207    clang-22   sparse
i386                 randconfig-r2102-20261207    gcc-8.5.0  cocci
i386                 randconfig-r2104-20261207    gcc-15.3.0 cocci
i386                 randconfig-r2104-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2107-20261207    clang-24   cocci
i386                 randconfig-r2107-20261207    gcc-15.3.0 cocci
i386                 randconfig-r2109-20261207    clang-22   cocci
i386                 randconfig-r2304-20261208    gcc-11.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261207    gcc-16.2.0
loongarch             randconfig-2001-20261207    gcc-16.2.0
loongarch             randconfig-2002-20261207    gcc-8.5.0
loongarch             randconfig-2003-20261207    gcc-8.5.0
loongarch             randconfig-2200-20261207    clang-24   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch            randconfig-r2101-20261207    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261207    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261207    gcc-8.5.0  cocci
loongarch            randconfig-r2300-20261207    gcc-14     sparse
loongarch            randconfig-r2302-20261207    gcc-14     sparse
loongarch            randconfig-r2303-20261207    gcc-11.5.0 sparse
m68k                              alldefconfig    clang-17
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261207    gcc-10.5.0
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261207    gcc-10.5.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2200-20261207    gcc-11.5.0 smatch
m68k                 randconfig-r2103-20261207    gcc-16.2.0 cocci
m68k                 randconfig-r2111-20261207    gcc-14     cocci
m68k                 randconfig-r2111-20261207    gcc-8.5.0  cocci
m68k                 randconfig-r2306-20261207    gcc-8.5.0  sparse
m68k                 randconfig-r2309-20261207    gcc-8.5.0  sparse
m68k                            sun3_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261207    gcc-10.5.0
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261207    gcc-10.5.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2200-20261207    gcc-14.4.0 smatch
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze           randconfig-r2101-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2106-20261207    clang-22   cocci
microblaze           randconfig-r2106-20261207    gcc-14     cocci
microblaze           randconfig-r2107-20261208    clang-22   cocci
microblaze           randconfig-r2110-20261207    gcc-16.2.0 cocci
microblaze           randconfig-r2110-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2301-20261208    gcc-11.5.0 sparse
microblaze           randconfig-r2303-20261208    clang-22   sparse
microblaze           randconfig-r2304-20261208    clang-22   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    gcc-16.2.0
mips                             gpr_defconfig    clang-24
mips                           malta_defconfig    clang-24
mips                         omega2p_defconfig    clang-24
mips                  randconfig-2000-20261207    gcc-16.2.0
mips                  randconfig-2001-20261207    gcc-16.2.0
mips                  randconfig-2002-20261207    gcc-16.2.0
mips                  randconfig-2200-20261207    gcc-8.5.0  smatch
mips                  randconfig-2200-20261208    clang-17   smatch
mips                 randconfig-r2104-20261207    gcc-15.3.0 cocci
mips                 randconfig-r2105-20261207    gcc-16.2.0 cocci
mips                 randconfig-r2108-20261207    gcc-15.3.0 cocci
mips                 randconfig-r2311-20261207    gcc-8.5.0  sparse
mips                            rs90_defconfig    clang-17
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261207    gcc-16.2.0
nios2                 randconfig-2001-20261207    gcc-16.2.0
nios2                 randconfig-2002-20261207    gcc-8.5.0
nios2                 randconfig-2003-20261207    gcc-8.5.0
nios2                 randconfig-2200-20261207    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                randconfig-r2100-20261207    clang-24   cocci
nios2                randconfig-r2101-20261207    gcc-13.5.0 cocci
nios2                randconfig-r2101-20261207    gcc-15.3.0 cocci
nios2                randconfig-r2107-20261207    clang-22   cocci
nios2                randconfig-r2107-20261207    gcc-14.4.0 cocci
nios2                randconfig-r2109-20261207    gcc-8.5.0  cocci
nios2                randconfig-r2110-20261207    gcc-8.5.0  cocci
nios2                randconfig-r2302-20261207    gcc-11.5.0 sparse
nios2                randconfig-r2303-20261207    gcc-14     sparse
nios2                randconfig-r2311-20261208    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261207    gcc-16.2.0
openrisc              randconfig-2001-20261207    gcc-16.2.0
openrisc              randconfig-2002-20261207    gcc-16.2.0
openrisc              randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2100-20261207    gcc-16.2.0 cocci
openrisc             randconfig-r2102-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2103-20261207    gcc-8.5.0  cocci
openrisc             randconfig-r2104-20261207    gcc-16.2.0 cocci
openrisc             randconfig-r2301-20261208    clang-22   sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261207    gcc-16.2.0
parisc                randconfig-2001-20261207    gcc-16.2.0
parisc                randconfig-2002-20261207    gcc-14.4.0
parisc                randconfig-2003-20261207    gcc-14.4.0
parisc                randconfig-2200-20261207    gcc-16.2.0 smatch
parisc               randconfig-r2100-20261207    gcc-15.3.0 cocci
parisc               randconfig-r2101-20261207    gcc-15.3.0 cocci
parisc               randconfig-r2108-20261207    gcc-16.2.0 cocci
parisc               randconfig-r2300-20261207    gcc-11.5.0 sparse
parisc               randconfig-r2305-20261207    gcc-11.5.0 sparse
parisc               randconfig-r2308-20261208    gcc-15.3.0 sparse
parisc               randconfig-r2309-20261207    gcc-16.2.0 sparse
parisc               randconfig-r2310-20261208    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                       chrp32_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    clang-24
powerpc                       ep88xc_defconfig    gcc-16.2.0
powerpc                   iss476-smp_defconfig    gcc-16.2.0
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                    microwatt_defconfig    clang-24
powerpc                  mpc836x_rdk_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261207    gcc-8.5.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2001-20261207    gcc-8.5.0
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2002-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2003-20261207    gcc-14.4.0
powerpc               randconfig-2004-20261207    gcc-14.4.0
powerpc               randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc              randconfig-r2102-20261207    gcc-15.3.0 cocci
powerpc              randconfig-r2106-20261207    gcc-16.2.0 cocci
powerpc              randconfig-r2108-20261207    clang-22   cocci
powerpc              randconfig-r2109-20261207    gcc-16.2.0 cocci
powerpc              randconfig-r2110-20261207    gcc-14     cocci
powerpc              randconfig-r2111-20261208    gcc-13     cocci
powerpc              randconfig-r2302-20261207    gcc-12     sparse
powerpc              randconfig-r2305-20261208    clang-22   sparse
powerpc                      tqm8541_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc                          wii_defconfig    gcc-16.2.0
powerpc                  xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261207    gcc-8.5.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2001-20261207    gcc-8.5.0
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2002-20261207    gcc-8.5.0
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2003-20261207    gcc-14.4.0
powerpc64             randconfig-2004-20261207    gcc-14.4.0
powerpc64             randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64            randconfig-r2102-20261207    clang-24   cocci
powerpc64            randconfig-r2102-20261207    gcc-13.5.0 cocci
powerpc64            randconfig-r2105-20261207    gcc-15.3.0 cocci
powerpc64            randconfig-r2106-20261208    clang-22   cocci
powerpc64            randconfig-r2110-20261208    clang-22   cocci
powerpc64            randconfig-r2111-20261207    clang-24   cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    clang-24
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2001-20261207    gcc-13.5.0
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2002-20261207    gcc-13.5.0
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2003-20261207    gcc-13.5.0
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2004-20261207    gcc-13.5.0
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2005-20261207    gcc-13.5.0
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2006-20261207    gcc-16.2.0
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261207    gcc-16.2.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261207    gcc-8.5.0  smatch
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                randconfig-r2102-20261207    gcc-16.2.0 cocci
riscv                randconfig-r2107-20261207    gcc-16.2.0 cocci
riscv                randconfig-r2110-20261207    gcc-14.4.0 cocci
riscv                randconfig-r2111-20261207    gcc-8.5.0  cocci
riscv                         rzfive_defconfig    gcc-16.2.0
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    clang-17
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261207    gcc-13.5.0
s390                  randconfig-2000-20261207    gcc-8.5.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2001-20261207    gcc-8.5.0
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2002-20261207    gcc-8.5.0
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2003-20261207    gcc-8.5.0
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2004-20261207    gcc-8.5.0
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2005-20261207    gcc-8.5.0
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2006-20261207    gcc-16.2.0
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261207    gcc-16.2.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261207    gcc-11.5.0 smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                 randconfig-r2100-20261207    gcc-8.5.0  cocci
s390                 randconfig-r2104-20261207    clang-24   cocci
s390                 randconfig-r2106-20261207    gcc-14.4.0 cocci
s390                 randconfig-r2108-20261207    clang-24   cocci
s390                 randconfig-r2108-20261207    gcc-14     cocci
s390                 randconfig-r2110-20261208    gcc-13     cocci
s390                 randconfig-r2302-20261208    clang-22   sparse
s390                 randconfig-r2303-20261207    gcc-12     sparse
s390                 randconfig-r2305-20261208    gcc-11.5.0 sparse
s390                 randconfig-r2307-20261207    clang-17   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                         dreamcast_defconfig    gcc-16.2.0
sh                             hp6xx_defconfig    clang-24
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sh                    randconfig-2000-20261207    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2001-20261207    gcc-16.2.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2002-20261207    gcc-16.2.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2003-20261207    gcc-16.2.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2004-20261207    gcc-16.2.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2005-20261207    gcc-16.2.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2006-20261207    gcc-16.2.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261207    gcc-16.2.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2200-20261207    gcc-10.5.0 smatch
sh                   randconfig-r2100-20261207    clang-17   cocci
sh                   randconfig-r2100-20261207    gcc-15.3.0 cocci
sh                   randconfig-r2100-20261207    gcc-8.5.0  cocci
sh                   randconfig-r2103-20261207    gcc-16.2.0 cocci
sh                   randconfig-r2104-20261207    gcc-8.5.0  cocci
sh                   randconfig-r2106-20261208    gcc-13     cocci
sh                   randconfig-r2108-20261207    gcc-14.4.0 cocci
sh                   randconfig-r2109-20261208    gcc-13     cocci
sh                   randconfig-r2111-20261207    clang-22   cocci
sh                   randconfig-r2111-20261207    gcc-14.4.0 cocci
sh                   randconfig-r2111-20261207    gcc-15.3.0 cocci
sh                   randconfig-r2302-20261208    gcc-11.5.0 sparse
sh                   randconfig-r2305-20261207    gcc-12     sparse
sh                   randconfig-r2305-20261207    gcc-14     sparse
sh                   randconfig-r2308-20261207    clang-17   sparse
sh                   randconfig-r2308-20261207    gcc-16.2.0 sparse
sh                           rsk7201_defconfig    clang-17
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7721_defconfig    gcc-16.2.0
sh                            se7751_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                 randconfig-2000-20261207    gcc-14
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2001-20261207    gcc-14
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2002-20261207    gcc-16.2.0
sparc                 randconfig-2003-20261207    gcc-16.2.0
sparc                 randconfig-2200-20261207    gcc-14.4.0 smatch
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                randconfig-r2102-20261207    gcc-15.3.0 cocci
sparc                randconfig-r2102-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2103-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261207    gcc-13.5.0 cocci
sparc                randconfig-r2105-20261207    gcc-15.3.0 cocci
sparc                randconfig-r2106-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2108-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2110-20261207    clang-24   cocci
sparc                randconfig-r2110-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2111-20261207    gcc-16.2.0 cocci
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261207    clang-17
sparc64               randconfig-2000-20261207    gcc-14
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2001-20261207    gcc-14
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2002-20261207    gcc-16.2.0
sparc64               randconfig-2003-20261207    gcc-16.2.0
sparc64               randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64              randconfig-r2101-20261207    gcc-8.5.0  cocci
sparc64              randconfig-r2102-20261207    clang-17   cocci
sparc64              randconfig-r2106-20261207    clang-24   cocci
sparc64              randconfig-r2110-20261207    gcc-15.3.0 cocci
sparc64              randconfig-r2111-20261208    clang-22   cocci
sparc64              randconfig-r2311-20261207    clang-17   sparse
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261207    clang-17
um                    randconfig-2000-20261207    gcc-14
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2001-20261207    gcc-14
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2002-20261207    gcc-16.2.0
um                    randconfig-2003-20261207    gcc-16.2.0
um                    randconfig-2200-20261207    clang-24   smatch
um                    randconfig-2200-20261208    gcc-14     smatch
um                   randconfig-r2100-20261207    gcc-16.2.0 cocci
um                   randconfig-r2101-20261207    gcc-16.2.0 cocci
um                   randconfig-r2103-20261207    clang-17   cocci
um                   randconfig-r2103-20261207    gcc-15.3.0 cocci
um                   randconfig-r2304-20261207    gcc-14     sparse
um                   randconfig-r2306-20261208    gcc-15.3.0 sparse
um                   randconfig-r2309-20261207    clang-17   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1000-20261208    gcc-14
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261208    gcc-14
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261208    gcc-14
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261208    gcc-14
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261208    gcc-14
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261208    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261207    gcc-14
x86_64                randconfig-2001-20261207    gcc-14
x86_64                randconfig-2002-20261207    gcc-14
x86_64                randconfig-2003-20261207    gcc-14
x86_64                randconfig-2004-20261207    gcc-14
x86_64                randconfig-2005-20261207    gcc-14
x86_64                randconfig-2006-20261207    gcc-12
x86_64                randconfig-2007-20261207    gcc-12
x86_64                randconfig-2008-20261207    gcc-12
x86_64                randconfig-2009-20261207    gcc-12
x86_64                randconfig-2010-20261207    gcc-12
x86_64                randconfig-2011-20261207    gcc-12
x86_64                randconfig-2100-20261207    gcc-13     cocci
x86_64                randconfig-2101-20261207    gcc-13     cocci
x86_64                randconfig-2102-20261207    gcc-13     cocci
x86_64                randconfig-2103-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261207    gcc-13     cocci
x86_64                randconfig-2105-20261207    gcc-13     cocci
x86_64                randconfig-2200-20261207    gcc-14     smatch
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2300-20261207    clang-22   sparse
x86_64                randconfig-2301-20261207    clang-22   sparse
x86_64                randconfig-2302-20261207    clang-22   sparse
x86_64               randconfig-r2105-20261207    gcc-8.5.0  cocci
x86_64               randconfig-r2106-20261207    gcc-8.5.0  cocci
x86_64               randconfig-r2107-20261207    gcc-14     cocci
x86_64               randconfig-r2107-20261207    gcc-16.2.0 cocci
x86_64               randconfig-r2108-20261208    gcc-13     cocci
x86_64               randconfig-r2109-20261207    gcc-16.2.0 cocci
x86_64               randconfig-r2109-20261208    clang-22   cocci
x86_64               randconfig-r2110-20261207    clang-22   cocci
x86_64               randconfig-r2111-20261207    gcc-16.2.0 cocci
x86_64               randconfig-r2300-20261207    gcc-12     sparse
x86_64               randconfig-r2301-20261207    gcc-11.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261207    clang-17
xtensa                randconfig-2000-20261207    clang-17
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2001-20261207    clang-17
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2002-20261207    gcc-16.2.0
xtensa                randconfig-2003-20261207    gcc-16.2.0
xtensa                randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa               randconfig-r2101-20261207    clang-24   cocci
xtensa               randconfig-r2101-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2106-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2107-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261207    gcc-16.2.0 cocci
xtensa               randconfig-r2108-20261207    gcc-8.5.0  cocci
xtensa               randconfig-r2307-20261207    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261207    gcc-8.5.0  sparse
xtensa               randconfig-r2311-20261207    gcc-16.2.0 sparse
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

