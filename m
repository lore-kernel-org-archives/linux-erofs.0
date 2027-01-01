Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F77606A685
	for <linux-erofs@archiver.kernel.org>; Fri,  1 Jan 2027 11:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nvc3Im5R
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k11SC4lDzz2xGF;
	Fri, 01 Jan 2027 22:15:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798802107;
	cv=none; b=nKGGC8N7O2HrN2YCTytIu+vBN61aMCGS2+1HUlM4tkW5KeRd0YghPuqYCtI034cTPoVpNic8lpcIawmwFwCzrZa1iO47o4TLkgmYMGDsKwpptvHXkgb1p7mmdzc4afdBg8qHIisM/ffLXk8e3kXSgTHKIBrgzziDOOJ4gEfCA9QgfACiFcLQb6HBMdorAqkTxNvnFI3DxvyyQrAWC5oCwPsoSdCPH4y1tPrTEfGJN8+CHmfXu264jrJua6DPGC3RoJKYUEz6uybK8tMWloQZKjg2gXlo1cTDszE92RkP+gB4+vc9KMPqedYUdyQRGQkB4OlwPXlyYZ4gqrGaMjHzIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798802107; c=relaxed/relaxed;
	bh=CDHOa9pEjqNoUbHpGCkr+IgCcTH7Bt/YNcKusE+4/H8=;
	h=Date:From:To:Cc:Subject:Message-ID; b=ihA8uwqsErRIAHCXy2qcr653ZTfP5C7BZHE6rKIu6V929NBQuu/2lGkaBhfWPWyCRr9+UA98qbade4uUkwlK4h5NQP6XrannqZyu1FvSIVmAP0k5ovz7/6ufTLt7+vvJp/X4AYWITx1bdBFipwrI0DriAEjtgqJYLTANWY3cix3dVyXW0FxxVv2e74XcNo8ffCZ+sWPsAaRohu0dHXidKIO3PKPoqz8Xi/tAquRivCkTI2bB6nvhs+QXeT7KoG2UKX01b/AufWfUiZ0ARSXLwB5jNxzi6ZlZKCBk7+GD888ZEeHI2LkwAUw7Ffc6Apdr9OQfV4YhbdvmIeqGWxWC9w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nvc3Im5R; dkim-atps=neutral; spf=pass (client-ip=192.198.163.12; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nvc3Im5R;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.12; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k11S83xsCz2yMk
	for <linux-erofs@lists.ozlabs.org>; Fri, 01 Jan 2027 22:15:02 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798802105; x=1830338105;
  h=date:from:to:cc:subject:message-id;
  bh=CDHOa9pEjqNoUbHpGCkr+IgCcTH7Bt/YNcKusE+4/H8=;
  b=nvc3Im5R1ligmaEMB9KBQGPL+YWYNkc7vk0IyqWo/z2jcCLM0lczutdl
   SGXFRvvHlnr+sGBeQzuwdTECPdHJ9HObb9IAYMJXS7yjqF2AJID3DtsZ8
   7r3yxhVepa6xXY5cRvbRO52VsG5hAdey2+tLU1zqyuOPhe2m2UKTn2u6I
   WLVqRNaVS02cO9G1UG0LvzNeOg8SMxo57RblN+/gWn78sLG2OKJglrjUU
   kVGSmXQL/z56NWEw2YYQCt94WCtR0F6o9Jk6qJ9nRl1r7vNI7KeY+Zb8J
   nUV/Somyv/H0F59Cp60E10m2moqSaehcUfgE1z+rZo5Pvv2VOY68dK00E
   w==;
X-CSE-ConnectionGUID: DKHHpkm1Q1Ot72lEJK0g2A==
X-CSE-MsgGUID: zxI5PUEcRyiM2IbrfbWQaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7588518"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7588518"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 03:14:56 -0800
X-CSE-ConnectionGUID: kGmo9/+DTSqo4XL2UyA+cQ==
X-CSE-MsgGUID: lxFZQ0dwQYqs+nOuwqfFFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="12613398"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 01 Jan 2027 03:14:55 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjaay-000000003LN-1hHl;
	Fri, 01 Jan 2027 11:14:52 +0000
Date: Fri, 01 Jan 2027 19:13:58 +0800
From: kernel test robot <lkp@intel.com>
To: Gao Xiang <xiang@kernel.org>
Cc: linux-erofs@lists.ozlabs.org
Subject: [xiang-erofs:dev-test] BUILD SUCCESS
 d7037fc42ef0439d7ae793d756ddbb5b40262fb8
Message-ID: <20270101191358.QZIovbx7-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
branch HEAD: d7037fc42ef0439d7ae793d756ddbb5b40262fb8  erofs: tell 4-byte extent records by their size

elapsed time: 1462m

configs tested: 550
configs skipped: 9

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261231    gcc-12.5.0
alpha        randconfig-2000-20270101    gcc-14.4.0
alpha        randconfig-2001-20261231    gcc-14.4.0
alpha        randconfig-2001-20270101    gcc-14.4.0
alpha        randconfig-2200-20261231    gcc-10.5.0 smatch
alpha        randconfig-2200-20270101    gcc-14.4.0 smatch
alpha       randconfig-r2101-20261231    gcc-13.5.0 cocci
alpha       randconfig-r2102-20270101    gcc-8.5.0  cocci
alpha       randconfig-r2107-20261231    clang-24   cocci
alpha       randconfig-r2108-20270101    gcc-11.5.0 cocci
alpha       randconfig-r2304-20261231    gcc-11.5.0 sparse
alpha       randconfig-r2306-20270101    gcc-15.3.0 sparse
alpha       randconfig-r2309-20270101    gcc-16.2.0 sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc                    hsdk_defconfig    gcc-16.2.0
arc          randconfig-2000-20261231    gcc-8.5.0
arc          randconfig-2000-20270101    gcc-8.5.0
arc          randconfig-2001-20261231    gcc-8.5.0
arc          randconfig-2001-20270101    gcc-8.5.0
arc          randconfig-2002-20261231    gcc-16.2.0
arc          randconfig-2002-20270101    gcc-8.5.0
arc          randconfig-2003-20261231    gcc-8.5.0
arc          randconfig-2003-20270101    gcc-8.5.0
arc          randconfig-2004-20261231    gcc-8.5.0
arc          randconfig-2004-20270101    gcc-8.5.0
arc          randconfig-2005-20261231    gcc-14.4.0
arc          randconfig-2005-20270101    gcc-8.5.0
arc          randconfig-2006-20261231    gcc-8.5.0
arc          randconfig-2006-20270101    clang-17
arc          randconfig-2007-20261231    gcc-8.5.0
arc          randconfig-2007-20270101    clang-17
arc          randconfig-2200-20261231    gcc-10.5.0 smatch
arc          randconfig-2200-20270101    gcc-8.5.0  smatch
arc         randconfig-r2108-20261231    clang-24   cocci
arc         randconfig-r2306-20261231    gcc-12.5.0 sparse
arc         randconfig-r2311-20270101    gcc-8.5.0  sparse
arc            vdk_hs38_smp_defconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                 at91_dt_defconfig    gcc-16.2.0
arm                         defconfig    clang-22
arm                  moxart_defconfig    gcc-16.2.0
arm          randconfig-2000-20261231    gcc-15.3.0
arm          randconfig-2000-20270101    gcc-15.3.0
arm          randconfig-2001-20261231    gcc-15.3.0
arm          randconfig-2001-20270101    gcc-15.3.0
arm          randconfig-2002-20261231    gcc-15.3.0
arm          randconfig-2002-20270101    gcc-15.3.0
arm          randconfig-2003-20261231    clang-19
arm          randconfig-2003-20270101    clang-17
arm          randconfig-2004-20261231    gcc-8.5.0
arm          randconfig-2004-20270101    clang-17
arm          randconfig-2005-20261231    clang-23
arm          randconfig-2005-20270101    clang-17
arm          randconfig-2006-20261231    clang-21
arm          randconfig-2006-20270101    clang-17
arm          randconfig-2200-20261231    clang-24   smatch
arm          randconfig-2200-20270101    clang-19   smatch
arm         randconfig-r2305-20261231    gcc-14     sparse
arm         randconfig-r2310-20270101    gcc-8.5.0  sparse
arm                     rpc_defconfig    gcc-16.2.0
arm                 s3c6400_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261231    gcc-15.3.0
arm64        randconfig-2000-20270101    gcc-15.3.0
arm64        randconfig-2001-20261231    gcc-15.3.0
arm64        randconfig-2001-20270101    gcc-15.3.0
arm64        randconfig-2002-20261231    gcc-15.3.0
arm64        randconfig-2002-20270101    gcc-15.3.0
arm64        randconfig-2003-20261231    gcc-16.2.0
arm64        randconfig-2003-20270101    gcc-16.2.0
arm64        randconfig-2004-20261231    gcc-16.2.0
arm64        randconfig-2004-20270101    gcc-16.2.0
arm64        randconfig-2005-20261231    gcc-16.2.0
arm64        randconfig-2005-20270101    gcc-16.2.0
arm64        randconfig-2006-20261231    gcc-16.2.0
arm64        randconfig-2006-20270101    gcc-16.2.0
arm64        randconfig-2200-20261231    clang-17   smatch
arm64        randconfig-2200-20270101    gcc-13.5.0 smatch
arm64       randconfig-r2311-20261231    clang-24   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261231    gcc-8.5.0
csky         randconfig-2000-20270101    gcc-8.5.0
csky         randconfig-2001-20261231    gcc-8.5.0
csky         randconfig-2001-20270101    gcc-8.5.0
csky         randconfig-2002-20261231    gcc-16.2.0
csky         randconfig-2002-20270101    gcc-16.2.0
csky         randconfig-2003-20261231    gcc-16.2.0
csky         randconfig-2003-20270101    gcc-16.2.0
csky         randconfig-2200-20261231    gcc-10.5.0 smatch
csky         randconfig-2200-20270101    gcc-16.2.0 smatch
csky        randconfig-r2102-20270101    gcc-8.5.0  cocci
csky        randconfig-r2104-20270101    gcc-8.5.0  cocci
csky        randconfig-r2308-20261231    gcc-12.5.0 sparse
csky        randconfig-r2309-20261231    gcc-12.5.0 sparse
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261231    gcc-8.5.0
hexagon      randconfig-2000-20270101    gcc-8.5.0
hexagon      randconfig-2001-20261231    gcc-8.5.0
hexagon      randconfig-2001-20270101    gcc-8.5.0
hexagon      randconfig-2002-20261231    gcc-8.5.0
hexagon      randconfig-2002-20270101    gcc-8.5.0
hexagon      randconfig-2003-20261231    gcc-8.5.0
hexagon      randconfig-2003-20270101    gcc-8.5.0
hexagon      randconfig-2200-20261231    clang-24   smatch
hexagon      randconfig-2200-20270101    clang-22   smatch
hexagon     randconfig-r2100-20261231    gcc-13.5.0 cocci
hexagon     randconfig-r2101-20270101    gcc-8.5.0  cocci
hexagon     randconfig-r2105-20270101    gcc-8.5.0  cocci
hexagon     randconfig-r2107-20270101    gcc-11.5.0 cocci
hexagon     randconfig-r2108-20270101    gcc-16.2.0 cocci
hexagon     randconfig-r2109-20270101    gcc-11.5.0 cocci
hexagon     randconfig-r2300-20261231    gcc-11.5.0 sparse
hexagon     randconfig-r2308-20270101    gcc-8.5.0  sparse
hexagon     randconfig-r2310-20261231    gcc-12.5.0 sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-22
i386         randconfig-1000-20270101    clang-23
i386         randconfig-1001-20270101    clang-23
i386         randconfig-1002-20270101    clang-23
i386         randconfig-1003-20270101    clang-23
i386         randconfig-2000-20261231    clang-23
i386         randconfig-2000-20270101    gcc-14
i386         randconfig-2001-20261231    clang-23
i386         randconfig-2001-20270101    gcc-14
i386         randconfig-2002-20261231    clang-23
i386         randconfig-2002-20270101    gcc-14
i386         randconfig-2003-20261231    clang-23
i386         randconfig-2003-20270101    gcc-14
i386         randconfig-2004-20261231    clang-23
i386         randconfig-2004-20270101    gcc-14
i386         randconfig-2005-20261231    clang-23
i386         randconfig-2005-20270101    gcc-14
i386         randconfig-2006-20261231    clang-23
i386         randconfig-2006-20270101    gcc-14
i386         randconfig-2007-20261231    clang-23
i386         randconfig-2007-20270101    gcc-14
i386         randconfig-2008-20261231    clang-23
i386         randconfig-2008-20270101    gcc-14
i386         randconfig-2009-20261231    clang-23
i386         randconfig-2009-20270101    gcc-14
i386         randconfig-2010-20261231    clang-23
i386         randconfig-2010-20270101    gcc-14
i386         randconfig-2011-20261231    clang-23
i386         randconfig-2011-20270101    gcc-14
i386         randconfig-2012-20261231    clang-23
i386         randconfig-2012-20270101    gcc-14
i386         randconfig-2100-20261231    gcc-14     cocci
i386         randconfig-2100-20270101    clang-23   cocci
i386         randconfig-2101-20261231    clang-23   cocci
i386         randconfig-2101-20270101    clang-23   cocci
i386         randconfig-2102-20261231    clang-23   cocci
i386         randconfig-2102-20270101    clang-23   cocci
i386         randconfig-2103-20261231    clang-23   cocci
i386         randconfig-2103-20270101    clang-23   cocci
i386         randconfig-2104-20261231    clang-23   cocci
i386         randconfig-2104-20270101    clang-23   cocci
i386         randconfig-2105-20261231    clang-23   cocci
i386         randconfig-2105-20270101    clang-23   cocci
i386         randconfig-2200-20261231    clang-23   smatch
i386         randconfig-2200-20270101    gcc-14     smatch
i386         randconfig-2300-20261231    gcc-14     sparse
i386         randconfig-2301-20261231    gcc-14     sparse
i386         randconfig-2302-20261231    gcc-14     sparse
i386        randconfig-r2103-20261231    gcc-13.5.0 cocci
i386        randconfig-r2106-20261231    clang-24   cocci
i386        randconfig-r2109-20261231    gcc-8.5.0  cocci
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch        loongson64_defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261231    gcc-15.3.0
loongarch    randconfig-2000-20270101    gcc-16.2.0
loongarch    randconfig-2001-20261231    clang-24
loongarch    randconfig-2001-20270101    gcc-16.2.0
loongarch    randconfig-2002-20261231    gcc-8.5.0
loongarch    randconfig-2002-20270101    gcc-8.5.0
loongarch    randconfig-2003-20261231    gcc-8.5.0
loongarch    randconfig-2003-20270101    gcc-8.5.0
loongarch    randconfig-2200-20261231    gcc-16.2.0 smatch
loongarch    randconfig-2200-20270101    gcc-16.2.0 smatch
loongarch   randconfig-r2106-20261231    gcc-8.5.0  cocci
loongarch   randconfig-r2110-20261231    clang-24   cocci
loongarch   randconfig-r2308-20270101    gcc-15.3.0 sparse
loongarch   randconfig-r2309-20270101    gcc-8.5.0  sparse
m68k                     alldefconfig    gcc-16.2.0
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                mvme147_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261231    gcc-8.5.0
m68k         randconfig-2000-20270101    gcc-14.4.0
m68k         randconfig-2001-20261231    gcc-11.5.0
m68k         randconfig-2001-20270101    gcc-14.4.0
m68k         randconfig-2200-20261231    gcc-15.3.0 smatch
m68k         randconfig-2200-20270101    gcc-8.5.0  smatch
m68k        randconfig-r2103-20261231    gcc-13.5.0 cocci
m68k        randconfig-r2310-20270101    gcc-16.2.0 sparse
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261231    gcc-12.5.0
microblaze   randconfig-2000-20270101    gcc-14.4.0
microblaze   randconfig-2001-20261231    gcc-8.5.0
microblaze   randconfig-2001-20270101    gcc-14.4.0
microblaze   randconfig-2200-20261231    gcc-10.5.0 smatch
microblaze   randconfig-2200-20270101    gcc-14.4.0 smatch
microblaze  randconfig-r2101-20261231    gcc-13.5.0 cocci
microblaze  randconfig-r2104-20261231    gcc-13.5.0 cocci
microblaze  randconfig-r2105-20261231    gcc-13.5.0 cocci
microblaze  randconfig-r2110-20270101    gcc-16.2.0 cocci
microblaze  randconfig-r2310-20270101    gcc-15.3.0 sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips             cu1830-neo_defconfig    gcc-16.2.0
mips         decstation_r4k_defconfig    gcc-16.2.0
mips                   ip22_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips              maltaaprp_defconfig    gcc-16.2.0
mips                maltaup_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    gcc-16.2.0
mips         randconfig-2000-20261231    gcc-16.2.0
mips         randconfig-2000-20270101    gcc-12.5.0
mips         randconfig-2001-20261231    gcc-16.2.0
mips         randconfig-2001-20270101    gcc-12.5.0
mips         randconfig-2002-20261231    gcc-16.2.0
mips         randconfig-2002-20270101    gcc-12.5.0
mips         randconfig-2200-20261231    clang-24   smatch
mips         randconfig-2200-20270101    clang-24   smatch
mips        randconfig-r2102-20261231    gcc-13.5.0 cocci
mips        randconfig-r2302-20261231    gcc-14     sparse
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261231    gcc-11.5.0
nios2        randconfig-2000-20270101    gcc-16.2.0
nios2        randconfig-2001-20261231    gcc-10.5.0
nios2        randconfig-2001-20270101    gcc-16.2.0
nios2        randconfig-2002-20261231    gcc-8.5.0
nios2        randconfig-2002-20270101    gcc-8.5.0
nios2        randconfig-2003-20261231    gcc-8.5.0
nios2        randconfig-2003-20270101    gcc-8.5.0
nios2        randconfig-2200-20261231    gcc-10.5.0 smatch
nios2        randconfig-2200-20270101    gcc-10.5.0 smatch
nios2       randconfig-r2111-20261231    gcc-8.5.0  cocci
nios2       randconfig-r2306-20270101    gcc-8.5.0  sparse
nios2       randconfig-r2308-20261231    clang-24   sparse
nios2       randconfig-r2311-20270101    gcc-15.3.0 sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc           de0_nano_defconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc          or1klitex_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261231    gcc-16.2.0
openrisc     randconfig-2000-20270101    gcc-12.5.0
openrisc     randconfig-2001-20261231    gcc-16.2.0
openrisc     randconfig-2001-20270101    gcc-12.5.0
openrisc     randconfig-2002-20261231    gcc-16.2.0
openrisc     randconfig-2002-20270101    gcc-12.5.0
openrisc     randconfig-2200-20261231    gcc-10.5.0 smatch
openrisc     randconfig-2200-20270101    gcc-14.4.0 smatch
openrisc    randconfig-r2103-20270101    gcc-8.5.0  cocci
openrisc    randconfig-r2104-20270101    gcc-8.5.0  cocci
openrisc    randconfig-r2111-20261231    clang-24   cocci
openrisc    randconfig-r2302-20261231    gcc-11.5.0 sparse
openrisc    randconfig-r2309-20270101    gcc-15.3.0 sparse
openrisc    randconfig-r2311-20261231    gcc-12.5.0 sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261231    gcc-14.4.0
parisc       randconfig-2000-20270101    gcc-16.2.0
parisc       randconfig-2001-20261231    gcc-16.2.0
parisc       randconfig-2001-20270101    gcc-16.2.0
parisc       randconfig-2002-20261231    clang-17
parisc       randconfig-2002-20270101    clang-17
parisc       randconfig-2003-20261231    clang-17
parisc       randconfig-2003-20270101    clang-17
parisc       randconfig-2200-20261231    gcc-16.2.0 smatch
parisc       randconfig-2200-20270101    gcc-12.5.0 smatch
parisc      randconfig-r2100-20270101    gcc-8.5.0  cocci
parisc      randconfig-r2107-20270101    gcc-16.2.0 cocci
parisc      randconfig-r2110-20270101    gcc-11.5.0 cocci
parisc      randconfig-r2111-20270101    gcc-16.2.0 cocci
parisc      randconfig-r2304-20261231    gcc-14     sparse
parisc      randconfig-r2308-20270101    gcc-16.2.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc              arches_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    gcc-16.2.0
powerpc               ebony_defconfig    gcc-16.2.0
powerpc           motionpro_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261231    gcc-8.5.0
powerpc      randconfig-2000-20270101    clang-24
powerpc      randconfig-2001-20261231    gcc-15.3.0
powerpc      randconfig-2001-20270101    clang-24
powerpc      randconfig-2002-20261231    clang-24
powerpc      randconfig-2002-20270101    clang-24
powerpc      randconfig-2003-20261231    clang-17
powerpc      randconfig-2003-20270101    clang-17
powerpc      randconfig-2004-20261231    clang-17
powerpc      randconfig-2004-20270101    clang-17
powerpc      randconfig-2200-20261231    gcc-8.5.0  smatch
powerpc      randconfig-2200-20270101    clang-17   smatch
powerpc     randconfig-r2101-20270101    gcc-8.5.0  cocci
powerpc     randconfig-r2107-20261231    gcc-8.5.0  cocci
powerpc     randconfig-r2305-20261231    gcc-11.5.0 sparse
powerpc     randconfig-r2306-20261231    clang-24   sparse
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc             skiroot_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261231    gcc-15.3.0
powerpc64    randconfig-2000-20270101    clang-24
powerpc64    randconfig-2001-20261231    gcc-8.5.0
powerpc64    randconfig-2001-20270101    clang-24
powerpc64    randconfig-2002-20261231    clang-24
powerpc64    randconfig-2002-20270101    clang-24
powerpc64    randconfig-2003-20261231    clang-17
powerpc64    randconfig-2003-20270101    clang-17
powerpc64    randconfig-2004-20261231    clang-17
powerpc64    randconfig-2004-20270101    clang-17
powerpc64    randconfig-2200-20261231    gcc-10.5.0 smatch
powerpc64    randconfig-2200-20270101    clang-24   smatch
powerpc64   randconfig-r2303-20261231    gcc-11.5.0 sparse
powerpc64   randconfig-r2307-20270101    gcc-8.5.0  sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261231    clang-20
riscv        randconfig-2000-20270101    gcc-15.3.0
riscv        randconfig-2001-20261231    gcc-15.3.0
riscv        randconfig-2001-20270101    gcc-15.3.0
riscv        randconfig-2002-20261231    gcc-13.5.0
riscv        randconfig-2002-20270101    gcc-15.3.0
riscv        randconfig-2003-20261231    gcc-15.3.0
riscv        randconfig-2003-20270101    gcc-15.3.0
riscv        randconfig-2004-20261231    gcc-9.5.0
riscv        randconfig-2004-20270101    gcc-15.3.0
riscv        randconfig-2005-20261231    gcc-11.5.0
riscv        randconfig-2005-20270101    gcc-15.3.0
riscv        randconfig-2006-20261231    gcc-14.4.0
riscv        randconfig-2006-20270101    gcc-10.5.0
riscv        randconfig-2007-20261231    gcc-14.4.0
riscv        randconfig-2007-20270101    gcc-10.5.0
riscv        randconfig-2200-20261231    clang-17   smatch
riscv        randconfig-2200-20270101    gcc-11.5.0 smatch
riscv       randconfig-r2100-20261231    gcc-13.5.0 cocci
riscv       randconfig-r2105-20270101    gcc-8.5.0  cocci
riscv       randconfig-r2303-20261231    gcc-14     sparse
riscv       randconfig-r2307-20270101    gcc-15.3.0 sparse
riscv       randconfig-r2309-20261231    clang-24   sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261231    gcc-8.5.0
s390         randconfig-2000-20270101    clang-18
s390         randconfig-2001-20261231    gcc-8.5.0
s390         randconfig-2001-20270101    clang-18
s390         randconfig-2002-20261231    gcc-8.5.0
s390         randconfig-2002-20270101    clang-18
s390         randconfig-2003-20261231    gcc-8.5.0
s390         randconfig-2003-20270101    clang-18
s390         randconfig-2004-20261231    gcc-8.5.0
s390         randconfig-2004-20270101    clang-18
s390         randconfig-2005-20261231    gcc-8.5.0
s390         randconfig-2005-20270101    clang-18
s390         randconfig-2006-20261231    gcc-14.4.0
s390         randconfig-2006-20270101    gcc-10.5.0
s390         randconfig-2007-20261231    gcc-14.4.0
s390         randconfig-2007-20270101    gcc-10.5.0
s390         randconfig-2200-20261231    gcc-15.3.0 smatch
s390         randconfig-2200-20270101    gcc-11.5.0 smatch
s390        randconfig-r2102-20261231    gcc-13.5.0 cocci
s390        randconfig-r2109-20261231    clang-24   cocci
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh                dreamcast_defconfig    gcc-16.2.0
sh                    migor_defconfig    gcc-16.2.0
sh           randconfig-2000-20261231    gcc-16.2.0
sh           randconfig-2000-20270101    gcc-10.5.0
sh           randconfig-2001-20261231    gcc-16.2.0
sh           randconfig-2001-20270101    gcc-10.5.0
sh           randconfig-2002-20261231    gcc-16.2.0
sh           randconfig-2002-20270101    gcc-10.5.0
sh           randconfig-2003-20261231    gcc-16.2.0
sh           randconfig-2003-20270101    gcc-10.5.0
sh           randconfig-2004-20261231    gcc-16.2.0
sh           randconfig-2004-20270101    gcc-10.5.0
sh           randconfig-2005-20261231    gcc-16.2.0
sh           randconfig-2005-20270101    gcc-10.5.0
sh           randconfig-2006-20261231    gcc-14.4.0
sh           randconfig-2006-20270101    gcc-10.5.0
sh           randconfig-2007-20261231    gcc-14.4.0
sh           randconfig-2007-20270101    gcc-10.5.0
sh           randconfig-2200-20261231    gcc-10.5.0 smatch
sh           randconfig-2200-20270101    gcc-14.4.0 smatch
sh          randconfig-r2106-20270101    gcc-16.2.0 cocci
sh          randconfig-r2109-20270101    gcc-16.2.0 cocci
sh          randconfig-r2306-20270101    gcc-16.2.0 sparse
sh          randconfig-r2307-20261231    clang-24   sparse
sh          randconfig-r2307-20261231    gcc-12.5.0 sparse
sh          randconfig-r2311-20270101    gcc-16.2.0 sparse
sh                  rsk7264_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7751_defconfig    gcc-16.2.0
sh                sh7757lcr_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sh                sh7785lcr_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261231    clang-17
sparc        randconfig-2000-20270101    gcc-14
sparc        randconfig-2001-20261231    clang-17
sparc        randconfig-2001-20270101    gcc-14
sparc        randconfig-2002-20261231    gcc-12.5.0
sparc        randconfig-2002-20270101    gcc-16.2.0
sparc        randconfig-2003-20261231    gcc-12.5.0
sparc        randconfig-2003-20270101    gcc-16.2.0
sparc        randconfig-2200-20261231    gcc-16.2.0 smatch
sparc        randconfig-2200-20270101    gcc-16.2.0 smatch
sparc       randconfig-r2103-20270101    gcc-8.5.0  cocci
sparc       randconfig-r2307-20270101    gcc-16.2.0 sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261231    clang-17
sparc64      randconfig-2000-20270101    gcc-14
sparc64      randconfig-2001-20261231    clang-17
sparc64      randconfig-2001-20270101    gcc-14
sparc64      randconfig-2002-20261231    gcc-12.5.0
sparc64      randconfig-2002-20270101    gcc-16.2.0
sparc64      randconfig-2003-20261231    gcc-12.5.0
sparc64      randconfig-2003-20270101    gcc-16.2.0
sparc64      randconfig-2200-20261231    gcc-11.5.0 smatch
sparc64      randconfig-2200-20270101    gcc-15.3.0 smatch
sparc64     randconfig-r2104-20261231    gcc-13.5.0 cocci
sparc64     randconfig-r2108-20261231    gcc-8.5.0  cocci
sparc64     randconfig-r2111-20270101    gcc-11.5.0 cocci
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261231    clang-17
um           randconfig-2000-20270101    gcc-14
um           randconfig-2001-20261231    clang-17
um           randconfig-2001-20270101    gcc-14
um           randconfig-2002-20261231    gcc-12.5.0
um           randconfig-2002-20270101    gcc-16.2.0
um           randconfig-2003-20261231    gcc-12.5.0
um           randconfig-2003-20270101    gcc-16.2.0
um           randconfig-2200-20261231    gcc-14     smatch
um           randconfig-2200-20270101    gcc-14     smatch
um          randconfig-r2300-20261231    gcc-14     sparse
um          randconfig-r2301-20261231    gcc-14     sparse
um          randconfig-r2310-20261231    clang-24   sparse
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20270101    gcc-14
x86_64       randconfig-1001-20270101    gcc-14
x86_64       randconfig-1002-20270101    gcc-14
x86_64       randconfig-1003-20270101    gcc-14
x86_64       randconfig-2000-20261231    gcc-14
x86_64       randconfig-2000-20270101    gcc-14
x86_64       randconfig-2001-20261231    gcc-14
x86_64       randconfig-2001-20270101    gcc-14
x86_64       randconfig-2002-20261231    gcc-14
x86_64       randconfig-2002-20270101    gcc-14
x86_64       randconfig-2003-20261231    gcc-14
x86_64       randconfig-2003-20270101    gcc-14
x86_64       randconfig-2004-20261231    gcc-14
x86_64       randconfig-2004-20270101    gcc-14
x86_64       randconfig-2005-20261231    gcc-14
x86_64       randconfig-2005-20270101    gcc-14
x86_64       randconfig-2006-20261231    clang-23
x86_64       randconfig-2006-20270101    gcc-14
x86_64       randconfig-2007-20261231    gcc-14
x86_64       randconfig-2007-20270101    gcc-14
x86_64       randconfig-2008-20261231    gcc-14
x86_64       randconfig-2008-20270101    gcc-14
x86_64       randconfig-2009-20261231    gcc-14
x86_64       randconfig-2009-20270101    gcc-14
x86_64       randconfig-2010-20261231    gcc-14
x86_64       randconfig-2010-20270101    gcc-14
x86_64       randconfig-2011-20261231    gcc-14
x86_64       randconfig-2011-20270101    gcc-14
x86_64       randconfig-2100-20261231    clang-23   cocci
x86_64       randconfig-2100-20270101    gcc-14     cocci
x86_64       randconfig-2101-20261231    clang-23   cocci
x86_64       randconfig-2101-20270101    gcc-14     cocci
x86_64       randconfig-2102-20261231    clang-23   cocci
x86_64       randconfig-2102-20270101    gcc-14     cocci
x86_64       randconfig-2103-20261231    clang-23   cocci
x86_64       randconfig-2103-20270101    gcc-14     cocci
x86_64       randconfig-2104-20261231    clang-23   cocci
x86_64       randconfig-2104-20270101    gcc-14     cocci
x86_64       randconfig-2105-20261231    clang-23   cocci
x86_64       randconfig-2105-20270101    gcc-14     cocci
x86_64       randconfig-2200-20261231    clang-23   smatch
x86_64       randconfig-2200-20270101    gcc-12     smatch
x86_64       randconfig-2300-20261231    gcc-14     sparse
x86_64       randconfig-2301-20261231    gcc-14     sparse
x86_64       randconfig-2302-20261231    gcc-14     sparse
x86_64      randconfig-r2100-20270101    gcc-8.5.0  cocci
x86_64                      rhel-10.3    gcc-14
x86_64                  rhel-10.3-bpf    clang-23
x86_64                 rhel-10.3-func    gcc-14
x86_64           rhel-10.3-kselftests    gcc-14
x86_64                rhel-10.3-kunit    clang-23
x86_64                  rhel-10.3-ltp    clang-23
x86_64                 rhel-10.3-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261231    gcc-8.5.0
xtensa       randconfig-2000-20270101    gcc-8.5.0
xtensa       randconfig-2001-20261231    gcc-8.5.0
xtensa       randconfig-2001-20270101    gcc-8.5.0
xtensa       randconfig-2002-20261231    gcc-12.5.0
xtensa       randconfig-2002-20270101    gcc-16.2.0
xtensa       randconfig-2003-20261231    gcc-12.5.0
xtensa       randconfig-2003-20270101    gcc-16.2.0
xtensa       randconfig-2200-20261231    gcc-8.5.0  smatch
xtensa       randconfig-2200-20270101    gcc-12.5.0 smatch
xtensa      randconfig-r2105-20261231    gcc-13.5.0 cocci
xtensa      randconfig-r2106-20270101    gcc-11.5.0 cocci
xtensa      randconfig-r2110-20261231    gcc-8.5.0  cocci
xtensa      randconfig-r2301-20261231    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

