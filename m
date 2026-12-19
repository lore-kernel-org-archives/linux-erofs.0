Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4DD606A692
	for <linux-erofs@archiver.kernel.org>; Sat, 19 Dec 2026 03:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aFduJHdn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jrr8k56sKz3bcr;
	Sat, 19 Dec 2026 14:48:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797652102;
	cv=none; b=BZ24YRA3cASCFosfE9YH/3kjggT7DAvrY/M3+ZLFDekIfPl3HFXqFxOldBkssu0i/CXqNLpGEGH2khZ5QSoaJu62EdnmgFAQ1FiRnpq/Hd8+2/FQc290/NypX4g6ataz9ih45VjZsDwRx5oJHk5DIymwSah8ZMT0SMJD+YAPAZQkOKyHVAv0jv/XTYMQM+z3tTF1/EhqksK96wuNk5U+h8KcGbK4mHs0mHhS/Y24gfAKROfS4lfjiLEVLKYAg6HQL7zE7DlOzfCeJGlGmQUi3OexzzAxiJI353+g6ppBohffmB2j6sMi7E0/52/GRN4YLSH8iOjksySckX+OkV411A==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797652102; c=relaxed/relaxed;
	bh=6BWngSk8usGwhl/PW0+MUt+s5P4RwB8JcsTqxnBRqL0=;
	h=Date:From:To:Cc:Subject:Message-ID; b=M55W8J42c906xNxFDYUJ34KrEASWBdIREgc1SacBWOvi0PbJnpLkPL3nEm+MLJc1uffCxvchPU9tKwT4KgBjAKopJYOOFyht5UBX4as1Ul5Rr8JLHYrDf97ZlJ73q+d60DzWArBo4dgi8AlGNYmbd2qCVdbmXw3/QzJaOJ5QlcXWwLLGqC4nno++LQ15bjEHep32veW885WkkR2TOqtIbygdX+vVZNsYojceckWeO2g0Jw/C/7nqn2PIdrNlzyNAc0KjYDmH3MYMmxobV3O722++25MmwXqK0Zz2UUwaqEk6U7HmVOUbW7t0ovyYEZ+nna7hcatc7k9ND8vs4oKfXA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aFduJHdn; dkim-atps=neutral; spf=pass (client-ip=192.198.163.18; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aFduJHdn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.18; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jrr8h5LwJz30WS
	for <linux-erofs@lists.ozlabs.org>; Sat, 19 Dec 2026 14:48:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797652101; x=1829188101;
  h=date:from:to:cc:subject:message-id;
  bh=6BWngSk8usGwhl/PW0+MUt+s5P4RwB8JcsTqxnBRqL0=;
  b=aFduJHdnFH/MUonawLNCD8ErRvEznOjjf8/eRH7i5gAWc8+g9+gh9aXo
   Fc7SwKlGkg1wrYfZt2R2EvPoHTFmY2Hu8l73R/v8/d+N4i2pV93eYYNMu
   VNqxcsyXJGJ0PQb75so+yXKFn8Z7MdHWAg9wdMa59Hle8gXE7+y1F29BN
   oZLhLRzhjdXaxRFNXM8LTMyayxkZ3lqMfSyPZFGUFJdCiaXOgJsrkLgZO
   t67UkJrvWKnXL2udbrIQl2tPoiTRmvgki+JWq6ncITI7jUO6xtX3IWBXZ
   UqIAkSY97OTTkXeLLGk0PQReE9T5hMcEHHurm21/CjOl5cAR+8XVo+05G
   Q==;
X-CSE-ConnectionGUID: vJrNOIeORjysHP6bWTDXuA==
X-CSE-MsgGUID: lVuBjnQCQjqpVYXB/Rb6QA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6825501"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6825501"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:48:16 -0800
X-CSE-ConnectionGUID: CTWY9KWnRkioaGNY/SuX3g==
X-CSE-MsgGUID: AUUSqqCMQV+KTBxr7l1NBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="19900901"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 18 Dec 2026 19:48:14 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xelQa-00000000SRj-0ZOo;
	Sat, 19 Dec 2026 03:48:12 +0000
Date: Sat, 19 Dec 2026 11:47:19 +0800
From: kernel test robot <lkp@intel.com>
To: Gao Xiang <xiang.gao@docker.com>
Cc: Xiang Gao <xiang@kernel.org>, linux-erofs@lists.ozlabs.org
Subject: [xiang-erofs:dev] BUILD SUCCESS
 4df0770d65011cc5d96925561c8db5089f4d5b10
Message-ID: <20261219114719.rMsT5zCr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git dev
branch HEAD: 4df0770d65011cc5d96925561c8db5089f4d5b10  erofs: avoid size truncation in erofs_readdir()

elapsed time: 1525m

configs tested: 372
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261218    gcc-16.2.0
alpha        randconfig-2001-20261218    gcc-16.2.0
alpha        randconfig-2200-20261218    gcc-12.5.0 smatch
alpha        randconfig-2200-20261219    gcc-13.5.0 smatch
alpha       randconfig-r2102-20261218    clang-17   cocci
alpha       randconfig-r2104-20261218    gcc-14     cocci
alpha       randconfig-r2107-20261218    clang-24   cocci
alpha       randconfig-r2107-20261218    gcc-13     cocci
alpha       randconfig-r2109-20261218    clang-24   cocci
alpha       randconfig-r2308-20261218    gcc-13.5.0 sparse
arc              axs103_smp_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261218    gcc-8.5.0
arc          randconfig-2000-20261219    gcc-13.5.0
arc          randconfig-2001-20261218    gcc-8.5.0
arc          randconfig-2001-20261219    gcc-13.5.0
arc          randconfig-2002-20261218    gcc-8.5.0
arc          randconfig-2002-20261219    gcc-13.5.0
arc          randconfig-2003-20261218    gcc-8.5.0
arc          randconfig-2003-20261219    gcc-13.5.0
arc          randconfig-2004-20261218    gcc-8.5.0
arc          randconfig-2004-20261219    gcc-13.5.0
arc          randconfig-2005-20261218    gcc-8.5.0
arc          randconfig-2005-20261219    gcc-13.5.0
arc          randconfig-2006-20261218    clang-24
arc          randconfig-2007-20261218    clang-24
arc          randconfig-2200-20261218    gcc-12.5.0 smatch
arc         randconfig-r2103-20261218    clang-18   cocci
arc         randconfig-r2104-20261218    clang-17   cocci
arm               aspeed_g4_defconfig    clang-17
arm                         defconfig    gcc-16.2.0
arm                keystone_defconfig    clang-17
arm                 lpc18xx_defconfig    gcc-16.2.0
arm                 orion5x_defconfig    gcc-16.2.0
arm          randconfig-2000-20261218    clang-18
arm          randconfig-2001-20261218    clang-18
arm          randconfig-2002-20261218    clang-18
arm          randconfig-2003-20261218    clang-24
arm          randconfig-2004-20261218    clang-24
arm          randconfig-2005-20261218    clang-24
arm          randconfig-2006-20261218    clang-24
arm          randconfig-2200-20261218    gcc-10.5.0 smatch
arm          randconfig-2200-20261219    gcc-15.3.0 smatch
arm         randconfig-r2106-20261218    clang-24   cocci
arm         randconfig-r2108-20261218    clang-24   cocci
arm         randconfig-r2305-20261218    gcc-13.5.0 sparse
arm         randconfig-r2307-20261218    clang-24   sparse
arm                 socfpga_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261218    clang-18
arm64        randconfig-2001-20261218    clang-18
arm64        randconfig-2002-20261218    clang-18
arm64        randconfig-2003-20261218    gcc-16.2.0
arm64        randconfig-2004-20261218    gcc-16.2.0
arm64        randconfig-2005-20261218    gcc-16.2.0
arm64        randconfig-2006-20261218    gcc-16.2.0
arm64        randconfig-2200-20261218    gcc-11.5.0 smatch
arm64        randconfig-2200-20261219    clang-17   smatch
arm64       randconfig-r2106-20261218    clang-24   cocci
arm64       randconfig-r2108-20261218    clang-24   cocci
arm64       randconfig-r2300-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2303-20261218    gcc-13.5.0 sparse
arm64       randconfig-r2311-20261218    clang-24   sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261218    gcc-16.2.0
csky         randconfig-2000-20261219    gcc-15.3.0
csky         randconfig-2001-20261218    gcc-16.2.0
csky         randconfig-2001-20261219    gcc-15.3.0
csky         randconfig-2002-20261218    gcc-16.2.0
csky         randconfig-2003-20261218    gcc-16.2.0
csky         randconfig-2200-20261218    gcc-16.2.0 smatch
csky         randconfig-2200-20261219    gcc-13.5.0 smatch
csky        randconfig-r2101-20261218    gcc-14     cocci
csky        randconfig-r2109-20261218    clang-24   cocci
csky        randconfig-r2304-20261218    gcc-13.5.0 sparse
csky        randconfig-r2306-20261218    gcc-16.2.0 sparse
hexagon                  alldefconfig    clang-17
hexagon                  alldefconfig    gcc-16.2.0
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261218    gcc-16.2.0
hexagon      randconfig-2000-20261219    gcc-15.3.0
hexagon      randconfig-2001-20261218    gcc-16.2.0
hexagon      randconfig-2001-20261219    gcc-15.3.0
hexagon      randconfig-2002-20261218    clang-24
hexagon      randconfig-2003-20261218    clang-24
hexagon      randconfig-2200-20261218    clang-24   smatch
hexagon      randconfig-2200-20261219    clang-23   smatch
hexagon     randconfig-r2101-20261218    clang-17   cocci
hexagon     randconfig-r2104-20261218    clang-18   cocci
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261218    clang-23
i386         randconfig-2001-20261218    clang-23
i386         randconfig-2002-20261218    clang-23
i386         randconfig-2003-20261218    clang-23
i386         randconfig-2004-20261218    clang-23
i386         randconfig-2005-20261218    clang-23
i386         randconfig-2006-20261218    gcc-14
i386         randconfig-2007-20261218    gcc-14
i386         randconfig-2008-20261218    gcc-14
i386         randconfig-2009-20261218    gcc-14
i386         randconfig-2010-20261218    gcc-14
i386         randconfig-2011-20261218    gcc-14
i386         randconfig-2012-20261218    gcc-14
i386         randconfig-2100-20261218    clang-23   cocci
i386         randconfig-2101-20261218    clang-23   cocci
i386         randconfig-2102-20261218    clang-23   cocci
i386         randconfig-2103-20261218    clang-23   cocci
i386         randconfig-2104-20261218    clang-23   cocci
i386         randconfig-2105-20261218    clang-23   cocci
i386         randconfig-2200-20261218    gcc-14     smatch
i386         randconfig-2200-20261219    clang-23   smatch
i386         randconfig-2300-20261218    clang-23   sparse
i386         randconfig-2301-20261218    clang-23   sparse
i386         randconfig-2302-20261218    clang-23   sparse
i386        randconfig-r2110-20261218    clang-24   cocci
i386        randconfig-r2111-20261218    clang-24   cocci
i386        randconfig-r2302-20261218    gcc-14     sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261218    gcc-12.5.0
loongarch    randconfig-2000-20261219    gcc-15.3.0
loongarch    randconfig-2001-20261218    gcc-12.5.0
loongarch    randconfig-2001-20261219    gcc-15.3.0
loongarch    randconfig-2002-20261218    clang-24
loongarch    randconfig-2003-20261218    clang-24
loongarch    randconfig-2200-20261218    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261219    clang-21   smatch
loongarch   randconfig-r2301-20261218    gcc-13.5.0 sparse
loongarch   randconfig-r2309-20261218    gcc-13.5.0 sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-22
m68k                m5407c3_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261218    gcc-16.2.0
m68k         randconfig-2001-20261218    gcc-16.2.0
m68k         randconfig-2200-20261218    gcc-13.5.0 smatch
m68k         randconfig-2200-20261219    gcc-16.2.0 smatch
m68k        randconfig-r2101-20261218    clang-18   cocci
m68k        randconfig-r2102-20261218    gcc-14     cocci
m68k        randconfig-r2108-20261218    gcc-13     cocci
m68k        randconfig-r2111-20261218    clang-24   cocci
m68k        randconfig-r2303-20261218    gcc-14     sparse
m68k        randconfig-r2306-20261218    clang-24   sparse
m68k        randconfig-r2309-20261218    gcc-16.2.0 sparse
microblaze                  defconfig    clang-22
microblaze   randconfig-2000-20261218    gcc-16.2.0
microblaze   randconfig-2001-20261218    gcc-16.2.0
microblaze   randconfig-2200-20261219    gcc-9.5.0  smatch
microblaze  randconfig-r2100-20261218    clang-17   cocci
microblaze  randconfig-r2310-20261218    gcc-13.5.0 sparse
microblaze  randconfig-r2311-20261218    gcc-16.2.0 sparse
mips          cavium_octeon_defconfig    gcc-16.2.0
mips                  eyeq6_defconfig    clang-17
mips                   ip27_defconfig    gcc-16.2.0
mips              loongson1_defconfig    clang-17
mips             loongson2k_defconfig    clang-17
mips                  malta_defconfig    clang-17
mips                maltaup_defconfig    gcc-16.2.0
mips         randconfig-2000-20261218    clang-24
mips         randconfig-2001-20261218    clang-24
mips         randconfig-2002-20261218    clang-24
mips         randconfig-2200-20261218    clang-21   smatch
mips        randconfig-r2103-20261218    clang-17   cocci
nios2                     allnoconfig    clang-19
nios2                       defconfig    clang-22
nios2        randconfig-2000-20261218    gcc-12.5.0
nios2        randconfig-2000-20261219    gcc-15.3.0
nios2        randconfig-2001-20261218    gcc-12.5.0
nios2        randconfig-2001-20261219    gcc-15.3.0
nios2        randconfig-2002-20261218    clang-24
nios2        randconfig-2003-20261218    clang-24
nios2        randconfig-2200-20261218    gcc-8.5.0  smatch
nios2        randconfig-2200-20261219    gcc-8.5.0  smatch
nios2       randconfig-r2101-20261218    gcc-11.5.0 cocci
nios2       randconfig-r2106-20261218    gcc-13     cocci
nios2       randconfig-r2302-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2307-20261218    gcc-13.5.0 sparse
nios2       randconfig-r2308-20261218    clang-24   sparse
openrisc                  allnoconfig    clang-19
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261218    clang-24
openrisc     randconfig-2001-20261218    clang-24
openrisc     randconfig-2002-20261218    clang-24
openrisc     randconfig-2200-20261218    gcc-12.5.0 smatch
openrisc     randconfig-2200-20261219    gcc-16.2.0 smatch
openrisc    randconfig-r2103-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2105-20261218    clang-18   cocci
openrisc    randconfig-r2105-20261218    gcc-11.5.0 cocci
openrisc    randconfig-r2110-20261218    clang-24   cocci
openrisc    randconfig-r2301-20261218    gcc-14     sparse
openrisc    randconfig-r2303-20261218    gcc-14     sparse
parisc                    allnoconfig    clang-19
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261218    gcc-12.5.0
parisc       randconfig-2000-20261219    gcc-15.3.0
parisc       randconfig-2001-20261218    gcc-12.5.0
parisc       randconfig-2001-20261219    gcc-15.3.0
parisc       randconfig-2002-20261218    clang-18
parisc       randconfig-2003-20261218    clang-18
parisc       randconfig-2200-20261218    gcc-8.5.0  smatch
parisc64                    defconfig    clang-22
powerpc                   allnoconfig    clang-19
powerpc              ep88xc_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261218    gcc-8.5.0
powerpc      randconfig-2001-20261218    gcc-8.5.0
powerpc      randconfig-2002-20261218    gcc-8.5.0
powerpc      randconfig-2003-20261218    clang-18
powerpc      randconfig-2004-20261218    clang-18
powerpc      randconfig-2200-20261218    clang-24   smatch
powerpc      randconfig-2200-20261219    clang-23   smatch
powerpc     randconfig-r2102-20261218    gcc-11.5.0 cocci
powerpc     randconfig-r2300-20261218    gcc-14     sparse
powerpc     randconfig-r2308-20261218    gcc-16.2.0 sparse
powerpc     randconfig-r2310-20261218    clang-24   sparse
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             taishan_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-17
powerpc64    randconfig-2000-20261218    gcc-8.5.0
powerpc64    randconfig-2001-20261218    gcc-8.5.0
powerpc64    randconfig-2002-20261218    gcc-8.5.0
powerpc64    randconfig-2003-20261218    clang-18
powerpc64    randconfig-2004-20261218    clang-18
powerpc64    randconfig-2200-20261218    gcc-8.5.0  smatch
powerpc64   randconfig-r2100-20261218    clang-18   cocci
powerpc64   randconfig-r2102-20261218    clang-18   cocci
powerpc64   randconfig-r2109-20261218    gcc-13     cocci
powerpc64   randconfig-r2111-20261218    clang-24   cocci
powerpc64   randconfig-r2304-20261218    gcc-14     sparse
powerpc64   randconfig-r2307-20261218    gcc-16.2.0 sparse
riscv                    alldefconfig    gcc-16.2.0
riscv                     allnoconfig    clang-19
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261218    clang-17
riscv        randconfig-2001-20261218    clang-17
riscv        randconfig-2002-20261218    clang-17
riscv        randconfig-2003-20261218    clang-17
riscv        randconfig-2004-20261218    clang-17
riscv        randconfig-2005-20261218    clang-17
riscv        randconfig-2006-20261218    gcc-9.5.0
riscv        randconfig-2006-20261219    gcc-16.2.0
riscv        randconfig-2007-20261218    gcc-9.5.0
riscv        randconfig-2007-20261219    gcc-16.2.0
riscv        randconfig-2200-20261218    clang-17   smatch
riscv        randconfig-2200-20261219    gcc-12.5.0 smatch
s390                      allnoconfig    clang-19
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261218    clang-24
s390         randconfig-2000-20261219    gcc-12.5.0
s390         randconfig-2001-20261218    clang-24
s390         randconfig-2001-20261219    gcc-12.5.0
s390         randconfig-2002-20261218    clang-24
s390         randconfig-2002-20261219    gcc-12.5.0
s390         randconfig-2003-20261218    clang-24
s390         randconfig-2003-20261219    gcc-12.5.0
s390         randconfig-2004-20261218    clang-24
s390         randconfig-2004-20261219    gcc-12.5.0
s390         randconfig-2005-20261218    clang-24
s390         randconfig-2005-20261219    gcc-12.5.0
s390         randconfig-2006-20261218    gcc-9.5.0
s390         randconfig-2006-20261219    gcc-16.2.0
s390         randconfig-2007-20261218    gcc-9.5.0
s390         randconfig-2007-20261219    gcc-16.2.0
s390         randconfig-2200-20261218    clang-17   smatch
s390         randconfig-2200-20261219    clang-17   smatch
s390        randconfig-r2305-20261218    gcc-14     sparse
s390        randconfig-r2309-20261218    clang-24   sparse
sh                        allnoconfig    clang-19
sh                          defconfig    gcc-14
sh           randconfig-2000-20261218    gcc-10.5.0
sh           randconfig-2001-20261218    gcc-10.5.0
sh           randconfig-2002-20261218    gcc-10.5.0
sh           randconfig-2003-20261218    gcc-10.5.0
sh           randconfig-2004-20261218    gcc-10.5.0
sh           randconfig-2005-20261218    gcc-10.5.0
sh           randconfig-2006-20261218    gcc-9.5.0
sh           randconfig-2006-20261219    gcc-16.2.0
sh           randconfig-2007-20261218    gcc-9.5.0
sh           randconfig-2007-20261219    gcc-16.2.0
sh           randconfig-2200-20261218    gcc-16.2.0 smatch
sh           randconfig-2200-20261219    gcc-13.5.0 smatch
sh          randconfig-r2106-20261218    clang-24   cocci
sh          randconfig-r2111-20261218    gcc-13     cocci
sh          randconfig-r2311-20261218    gcc-13.5.0 sparse
sparc                     allnoconfig    clang-19
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261218    clang-22
sparc        randconfig-2000-20261219    gcc-14
sparc        randconfig-2001-20261218    clang-22
sparc        randconfig-2001-20261219    gcc-14
sparc        randconfig-2002-20261218    clang-17
sparc        randconfig-2003-20261218    clang-17
sparc        randconfig-2200-20261218    gcc-8.5.0  smatch
sparc       randconfig-r2109-20261218    clang-24   cocci
sparc       randconfig-r2110-20261218    clang-24   cocci
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261218    clang-22
sparc64      randconfig-2000-20261219    gcc-14
sparc64      randconfig-2001-20261218    clang-22
sparc64      randconfig-2001-20261219    gcc-14
sparc64      randconfig-2002-20261218    clang-17
sparc64      randconfig-2003-20261218    clang-17
sparc64      randconfig-2200-20261218    gcc-8.5.0  smatch
sparc64     randconfig-r2310-20261218    gcc-16.2.0 sparse
um                        allnoconfig    clang-19
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261218    clang-22
um           randconfig-2000-20261219    gcc-14
um           randconfig-2001-20261218    clang-22
um           randconfig-2001-20261219    gcc-14
um           randconfig-2002-20261218    clang-17
um           randconfig-2003-20261218    clang-17
um           randconfig-2200-20261218    clang-17   smatch
um           randconfig-2200-20261219    gcc-14     smatch
um          randconfig-r2100-20261218    gcc-14     cocci
um          randconfig-r2107-20261218    clang-24   cocci
um          randconfig-r2110-20261218    gcc-13     cocci
um          randconfig-r2301-20261218    gcc-14     sparse
um                   x86_64_defconfig    gcc-14
x86_64                    allnoconfig    clang-19
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261218    clang-23
x86_64       randconfig-2001-20261218    clang-23
x86_64       randconfig-2002-20261218    clang-23
x86_64       randconfig-2003-20261218    clang-23
x86_64       randconfig-2004-20261218    clang-23
x86_64       randconfig-2005-20261218    clang-23
x86_64       randconfig-2006-20261218    gcc-14
x86_64       randconfig-2007-20261218    gcc-14
x86_64       randconfig-2008-20261218    gcc-14
x86_64       randconfig-2009-20261218    gcc-14
x86_64       randconfig-2010-20261218    gcc-14
x86_64       randconfig-2011-20261218    gcc-14
x86_64       randconfig-2100-20261218    clang-23   cocci
x86_64       randconfig-2101-20261218    clang-23   cocci
x86_64       randconfig-2102-20261218    clang-23   cocci
x86_64       randconfig-2103-20261218    clang-23   cocci
x86_64       randconfig-2104-20261218    clang-23   cocci
x86_64       randconfig-2105-20261218    clang-23   cocci
x86_64       randconfig-2200-20261218    clang-23   smatch
x86_64       randconfig-2200-20261219    clang-23   smatch
x86_64       randconfig-2300-20261218    clang-23   sparse
x86_64       randconfig-2301-20261218    clang-23   sparse
x86_64       randconfig-2302-20261218    clang-23   sparse
x86_64      randconfig-r2100-20261218    gcc-11.5.0 cocci
x86_64      randconfig-r2103-20261218    gcc-14     cocci
x86_64      randconfig-r2105-20261218    clang-17   cocci
x86_64      randconfig-r2105-20261218    gcc-14     cocci
x86_64      randconfig-r2107-20261218    clang-24   cocci
x86_64      randconfig-r2300-20261218    gcc-14     sparse
x86_64      randconfig-r2302-20261218    gcc-14     sparse
x86_64      randconfig-r2304-20261218    gcc-14     sparse
x86_64      randconfig-r2305-20261218    gcc-14     sparse
x86_64      randconfig-r2306-20261218    gcc-13.5.0 sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa                    allnoconfig    clang-19
xtensa       randconfig-2000-20261218    gcc-16.2.0
xtensa       randconfig-2000-20261219    gcc-15.3.0
xtensa       randconfig-2001-20261218    gcc-16.2.0
xtensa       randconfig-2001-20261219    gcc-15.3.0
xtensa       randconfig-2002-20261218    clang-17
xtensa       randconfig-2003-20261218    clang-17
xtensa       randconfig-2200-20261218    gcc-8.5.0  smatch
xtensa      randconfig-r2104-20261218    gcc-11.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

