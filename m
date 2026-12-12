Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA421606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 18:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8SDLsYh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmwCJ02llz2ygL;
	Sun, 13 Dec 2026 05:37:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797100619;
	cv=none; b=lF+JNMW75bsmyiMByfmv/u26BPbeRCAPKtFqLE3RhU+RDVjGZN+TiR0kQRZJPbknv1Fm1pCv2MnqlRmWDOgGUfhqsniaZLPj6xSwuLXt2W2WLO+5rHsDUiKGIgWCoWVDJMzAJwFwq9zDwSJOtPU7qCIbB0e9J9ZM+GiEWojSgMUJrtspIIVXyFcdfXRivaAldU2mDxjSKkw9sDDZurLAJT5roa5lJjQwXDw94C86+TseDEaO1zt5Y6en7xma5gD7ZuT68KkLXrQr8g/ytUKIIY8G7MQnSexLhXsdfP5tP/o4pBUrSRxWZ0/uSo/CpmkQAUeTdesyygkFsVuz100cfw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797100619; c=relaxed/relaxed;
	bh=bHbntfQDLPfgn2J9kzFqsm6xbd6U+Rgv1dJeDkSJrvY=;
	h=Date:From:To:Cc:Subject:Message-ID; b=o0pb9CaEcde4qUiWk5/k4xih6UtXM2FVmEj0k/rtXBNZy+CPlVlO1lJ3Vnya4LKbi414CJICYWMt8qcEjDtanqaeCpSmkk5dvQ4D2kaYxYMxEjt5a0eXeQ+StxZ6JcxKKbS1GE1pDWe691JLVW2L/2glZ/FboYMVJWzw6kUbGP/9+bgakLmjjriHYBAETfYc3EScYTXJUtF8PbxVTSvC58sQET3SYouwL/YOEW6g35lt75J7WhMgvLmSeiwFxJ7p3G3zb7/MFjKQXtZ3fwkQ/3LN0GLEYkHjHvIws17/bK8wYY1ZAqnEut2M1achQTyK7DyIwsi7jEo2a+G+G0Xb5A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8SDLsYh; dkim-atps=neutral; spf=pass (client-ip=192.198.163.11; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8SDLsYh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.11; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmwCD3Mjvz2yYq
	for <linux-erofs@lists.ozlabs.org>; Sun, 13 Dec 2026 05:36:54 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797100616; x=1828636616;
  h=date:from:to:cc:subject:message-id;
  bh=bHbntfQDLPfgn2J9kzFqsm6xbd6U+Rgv1dJeDkSJrvY=;
  b=L8SDLsYh9k0eU9FXqk1MFWuEo0GbVS9f9x6eTrIxCXhyYhuJb7GXsIL3
   7S78P2cUTSUx7wmwA6exfIc+NxyaI8sY27pjSJ3C8wdcEMSougDQNH0gb
   CSAUtSiibX5q/nsj5NfQxbTXm/bX4P8LN+FVVMiSUiZzw/rHkO/tYmB/c
   sVpI/l0Z0+j6qRgfvKEZcTiVO+uX+GEwb1/x0J/HJEq/nk8dA/TDUQJEj
   Z0Xc6NgiqWpQevsNKXUFZ/bQxYzXc5ktpV/37/TRDAbsB5ImtmE0nsQ/d
   e5WMRKt4QRJAS/FJsdRWJjnkKfCtML124417DQxbeo8gko2698SWLOCWq
   A==;
X-CSE-ConnectionGUID: HWExCBObSHCuPUUv7hBvJA==
X-CSE-MsgGUID: RGqjY/4aQFu8cdIZBmBO0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6045400"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6045400"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:36:50 -0800
X-CSE-ConnectionGUID: lqrKqLD7TvS9iyXkrgPZSA==
X-CSE-MsgGUID: l/LVJeqkTf+AoGiQQJtLcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16589504"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 12 Dec 2026 10:36:49 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcRxe-00000000DSD-2YRI;
	Sat, 12 Dec 2026 18:36:46 +0000
Date: Sun, 13 Dec 2026 02:36:23 +0800
From: kernel test robot <lkp@intel.com>
To: Gao Xiang <xiang.gao@docker.com>
Cc: Xiang Gao <xiang@kernel.org>, linux-erofs@lists.ozlabs.org
Subject: [xiang-erofs:dev-test] BUILD SUCCESS
 47e03e5322ff90ba651fca07de58daf1a6126066
Message-ID: <20261213023623.erwPLASt-lkp@intel.com>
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

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git dev-test
branch HEAD: 47e03e5322ff90ba651fca07de58daf1a6126066  erofs: accept file descriptors for extra devices

elapsed time: 1568m

configs tested: 659
configs skipped: 13

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                        allnoconfig    gcc-16.2.0
alpha                       allyesconfig    gcc-16.2.0
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261211    gcc-8.5.0
alpha           randconfig-2000-20261212    gcc-8.5.0
alpha           randconfig-2001-20261211    gcc-8.5.0
alpha           randconfig-2001-20261212    gcc-8.5.0
alpha           randconfig-2200-20261211    gcc-8.5.0  smatch
alpha           randconfig-2200-20261212    gcc-10.5.0 smatch
alpha          randconfig-r2104-20261211    gcc-12.5.0 cocci
alpha          randconfig-r2105-20261212    gcc-8.5.0  cocci
alpha          randconfig-r2301-20261211    clang-17   sparse
arc                          allnoconfig    gcc-16.2.0
arc                            defconfig    gcc-16.2.0
arc                    haps_hs_defconfig    gcc-16.2.0
arc                   nsim_700_defconfig    clang-17
arc                nsimosci_hs_defconfig    gcc-16.2.0
arc             randconfig-2000-20261211    gcc-8.5.0
arc             randconfig-2000-20261212    gcc-14.4.0
arc             randconfig-2001-20261211    gcc-8.5.0
arc             randconfig-2001-20261212    gcc-14.4.0
arc             randconfig-2002-20261211    gcc-8.5.0
arc             randconfig-2002-20261212    gcc-14.4.0
arc             randconfig-2003-20261211    gcc-8.5.0
arc             randconfig-2003-20261212    gcc-14.4.0
arc             randconfig-2004-20261211    gcc-8.5.0
arc             randconfig-2004-20261212    gcc-14.4.0
arc             randconfig-2005-20261211    gcc-8.5.0
arc             randconfig-2005-20261212    gcc-14.4.0
arc             randconfig-2006-20261211    clang-19
arc             randconfig-2006-20261212    gcc-8.5.0
arc             randconfig-2007-20261211    clang-19
arc             randconfig-2007-20261212    gcc-8.5.0
arc             randconfig-2200-20261211    gcc-9.5.0  smatch
arc             randconfig-2200-20261212    gcc-8.5.0  smatch
arc            randconfig-r2102-20261211    gcc-12.5.0 cocci
arc            randconfig-r2107-20261211    gcc-8.5.0  cocci
arc            randconfig-r2307-20261212    clang-18   sparse
arc                   vdk_hs38_defconfig    gcc-16.2.0
arm                          allnoconfig    gcc-16.2.0
arm                    bcm2835_defconfig    clang-17
arm                davinci_all_defconfig    gcc-16.2.0
arm                            defconfig    gcc-16.2.0
arm                     ep93xx_defconfig    gcc-16.2.0
arm                     exynos_defconfig    clang-17
arm                 footbridge_defconfig    clang-17
arm                 footbridge_defconfig    gcc-16.2.0
arm                   multi_v5_defconfig    gcc-16.2.0
arm                    mv78xx0_defconfig    gcc-16.2.0
arm                      omap1_defconfig    gcc-16.2.0
arm                  omap2plus_defconfig    gcc-16.2.0
arm                        pxa_defconfig    gcc-16.2.0
arm             randconfig-2000-20261211    clang-21
arm             randconfig-2000-20261211    clang-24
arm             randconfig-2000-20261212    gcc-9.5.0
arm             randconfig-2001-20261211    clang-21
arm             randconfig-2001-20261211    clang-24
arm             randconfig-2001-20261212    gcc-9.5.0
arm             randconfig-2002-20261211    clang-21
arm             randconfig-2002-20261211    clang-24
arm             randconfig-2002-20261212    gcc-9.5.0
arm             randconfig-2003-20261211    clang-19
arm             randconfig-2003-20261212    gcc-8.5.0
arm             randconfig-2004-20261211    clang-19
arm             randconfig-2004-20261212    gcc-8.5.0
arm             randconfig-2005-20261211    clang-19
arm             randconfig-2005-20261212    gcc-8.5.0
arm             randconfig-2006-20261211    clang-19
arm             randconfig-2006-20261212    gcc-8.5.0
arm             randconfig-2200-20261211    gcc-8.5.0  smatch
arm             randconfig-2200-20261212    clang-17   smatch
arm             randconfig-2200-20261212    clang-24   smatch
arm            randconfig-r2101-20261212    gcc-8.5.0  cocci
arm            randconfig-r2104-20261212    gcc-8.5.0  cocci
arm            randconfig-r2111-20261211    gcc-11.5.0 cocci
arm            randconfig-r2302-20261211    clang-24   sparse
arm            randconfig-r2303-20261211    clang-17   sparse
arm            randconfig-r2310-20261212    clang-18   sparse
arm                        rpc_defconfig    gcc-16.2.0
arm                    socfpga_defconfig    gcc-16.2.0
arm                  spear13xx_defconfig    gcc-16.2.0
arm                      spitz_defconfig    gcc-16.2.0
arm                      u8500_defconfig    clang-17
arm                   vexpress_defconfig    gcc-16.2.0
arm               vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                       alldefconfig    clang-17
arm64                        allnoconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261211    clang-21
arm64           randconfig-2000-20261211    clang-24
arm64           randconfig-2000-20261212    gcc-9.5.0
arm64           randconfig-2001-20261211    clang-21
arm64           randconfig-2001-20261211    clang-24
arm64           randconfig-2001-20261212    gcc-9.5.0
arm64           randconfig-2002-20261211    clang-21
arm64           randconfig-2002-20261211    clang-24
arm64           randconfig-2002-20261212    gcc-9.5.0
arm64           randconfig-2003-20261211    gcc-9.5.0
arm64           randconfig-2003-20261212    gcc-14.4.0
arm64           randconfig-2004-20261211    gcc-9.5.0
arm64           randconfig-2004-20261212    gcc-14.4.0
arm64           randconfig-2005-20261211    gcc-9.5.0
arm64           randconfig-2005-20261212    gcc-14.4.0
arm64           randconfig-2006-20261211    gcc-9.5.0
arm64           randconfig-2006-20261212    gcc-14.4.0
arm64           randconfig-2200-20261212    gcc-8.5.0  smatch
arm64          randconfig-r2100-20261212    gcc-11.5.0 cocci
arm64          randconfig-r2102-20261212    gcc-11.5.0 cocci
arm64          randconfig-r2108-20261212    gcc-14     cocci
csky                        allmodconfig    gcc-16.2.0
csky                         allnoconfig    gcc-16.2.0
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261211    gcc-11.5.0
csky            randconfig-2001-20261211    gcc-11.5.0
csky            randconfig-2002-20261211    gcc-9.5.0
csky            randconfig-2002-20261212    gcc-14.4.0
csky            randconfig-2003-20261211    gcc-9.5.0
csky            randconfig-2003-20261212    gcc-14.4.0
csky            randconfig-2200-20261211    gcc-9.5.0  smatch
csky            randconfig-2200-20261212    gcc-10.5.0 smatch
csky           randconfig-r2101-20261211    gcc-12.5.0 cocci
csky           randconfig-r2102-20261212    gcc-10.5.0 cocci
csky           randconfig-r2103-20261211    gcc-12.5.0 cocci
csky           randconfig-r2105-20261211    gcc-12.5.0 cocci
csky           randconfig-r2107-20261212    gcc-14     cocci
csky           randconfig-r2108-20261212    gcc-11.5.0 cocci
csky           randconfig-r2109-20261212    gcc-15.3.0 cocci
csky           randconfig-r2308-20261212    gcc-16.2.0 sparse
hexagon                     allmodconfig    gcc-16.2.0
hexagon                      allnoconfig    gcc-16.2.0
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261211    gcc-11.5.0
hexagon         randconfig-2001-20261211    gcc-11.5.0
hexagon         randconfig-2002-20261211    clang-24
hexagon         randconfig-2002-20261212    clang-24
hexagon         randconfig-2003-20261211    clang-24
hexagon         randconfig-2003-20261212    clang-24
hexagon         randconfig-2200-20261211    clang-20   smatch
hexagon         randconfig-2200-20261212    clang-17   smatch
hexagon         randconfig-2200-20261212    clang-24   smatch
hexagon        randconfig-r2101-20261212    clang-24   cocci
hexagon        randconfig-r2103-20261212    gcc-8.5.0  cocci
hexagon        randconfig-r2106-20261211    clang-17   cocci
hexagon        randconfig-r2106-20261212    gcc-11.5.0 cocci
hexagon        randconfig-r2109-20261212    gcc-14     cocci
hexagon        randconfig-r2110-20261211    clang-17   cocci
hexagon        randconfig-r2111-20261211    clang-17   cocci
hexagon        randconfig-r2300-20261212    clang-24   sparse
hexagon        randconfig-r2311-20261212    clang-18   sparse
i386                         allnoconfig    gcc-16.2.0
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261211    clang-22
i386            randconfig-2000-20261212    clang-22
i386            randconfig-2001-20261211    clang-22
i386            randconfig-2001-20261212    clang-22
i386            randconfig-2002-20261211    clang-22
i386            randconfig-2002-20261212    clang-22
i386            randconfig-2003-20261211    clang-22
i386            randconfig-2003-20261212    clang-22
i386            randconfig-2004-20261211    clang-22
i386            randconfig-2004-20261212    clang-22
i386            randconfig-2005-20261211    clang-22
i386            randconfig-2005-20261212    clang-22
i386            randconfig-2006-20261211    gcc-14
i386            randconfig-2006-20261212    clang-22
i386            randconfig-2006-20261212    clang-23
i386            randconfig-2007-20261211    gcc-14
i386            randconfig-2007-20261212    clang-22
i386            randconfig-2007-20261212    clang-23
i386            randconfig-2008-20261211    gcc-14
i386            randconfig-2008-20261212    clang-22
i386            randconfig-2008-20261212    clang-23
i386            randconfig-2009-20261211    gcc-14
i386            randconfig-2009-20261212    clang-22
i386            randconfig-2009-20261212    clang-23
i386            randconfig-2010-20261211    gcc-14
i386            randconfig-2010-20261212    clang-22
i386            randconfig-2010-20261212    clang-23
i386            randconfig-2011-20261211    gcc-14
i386            randconfig-2011-20261212    clang-22
i386            randconfig-2011-20261212    clang-23
i386            randconfig-2012-20261211    gcc-14
i386            randconfig-2012-20261212    clang-22
i386            randconfig-2012-20261212    clang-23
i386            randconfig-2100-20261211    clang-22   cocci
i386            randconfig-2100-20261212    clang-22   cocci
i386            randconfig-2100-20261212    clang-23   cocci
i386            randconfig-2101-20261211    clang-22   cocci
i386            randconfig-2101-20261212    clang-22   cocci
i386            randconfig-2101-20261212    clang-23   cocci
i386            randconfig-2102-20261211    clang-22   cocci
i386            randconfig-2102-20261212    clang-22   cocci
i386            randconfig-2102-20261212    clang-23   cocci
i386            randconfig-2103-20261211    clang-22   cocci
i386            randconfig-2103-20261212    clang-22   cocci
i386            randconfig-2103-20261212    clang-23   cocci
i386            randconfig-2104-20261211    clang-22   cocci
i386            randconfig-2104-20261212    clang-22   cocci
i386            randconfig-2104-20261212    clang-23   cocci
i386            randconfig-2105-20261211    clang-22   cocci
i386            randconfig-2105-20261212    clang-22   cocci
i386            randconfig-2105-20261212    clang-23   cocci
i386            randconfig-2200-20261211    clang-22   smatch
i386            randconfig-2200-20261211    clang-23   smatch
i386            randconfig-2200-20261212    gcc-14     smatch
i386            randconfig-2300-20261211    gcc-14     sparse
i386            randconfig-2300-20261212    clang-22   sparse
i386            randconfig-2301-20261211    gcc-14     sparse
i386            randconfig-2301-20261212    clang-22   sparse
i386            randconfig-2302-20261211    gcc-14     sparse
i386            randconfig-2302-20261212    clang-22   sparse
i386           randconfig-r2103-20261212    gcc-11.5.0 cocci
i386           randconfig-r2105-20261212    gcc-11.5.0 cocci
i386           randconfig-r2109-20261211    clang-17   cocci
i386           randconfig-r2110-20261212    gcc-14     cocci
i386           randconfig-r2305-20261211    clang-24   sparse
i386           randconfig-r2305-20261212    clang-24   sparse
loongarch                    allnoconfig    gcc-16.2.0
loongarch                      defconfig    clang-22
loongarch                      defconfig    clang-24
loongarch       randconfig-2000-20261211    gcc-9.5.0
loongarch       randconfig-2000-20261212    gcc-10.5.0
loongarch       randconfig-2001-20261211    gcc-9.5.0
loongarch       randconfig-2001-20261212    gcc-10.5.0
loongarch       randconfig-2002-20261211    clang-24
loongarch       randconfig-2002-20261212    clang-24
loongarch       randconfig-2003-20261211    clang-24
loongarch       randconfig-2003-20261212    clang-24
loongarch       randconfig-2200-20261211    clang-21   smatch
loongarch       randconfig-2200-20261212    clang-24   smatch
loongarch      randconfig-r2100-20261211    gcc-12.5.0 cocci
loongarch      randconfig-r2102-20261212    clang-24   cocci
loongarch      randconfig-r2106-20261211    gcc-11.5.0 cocci
loongarch      randconfig-r2106-20261212    gcc-15.3.0 cocci
loongarch      randconfig-r2107-20261212    gcc-15.3.0 cocci
loongarch      randconfig-r2109-20261211    gcc-16.2.0 cocci
loongarch      randconfig-r2111-20261212    gcc-14     cocci
m68k                        allmodconfig    gcc-16.2.0
m68k                         allnoconfig    gcc-16.2.0
m68k                           defconfig    clang-22
m68k                           defconfig    clang-24
m68k                     hp300_defconfig    gcc-16.2.0
m68k                   m5272c3_defconfig    gcc-16.2.0
m68k                  m5329evb_defconfig    clang-17
m68k                       mac_defconfig    gcc-16.2.0
m68k                   mvme16x_defconfig    gcc-16.2.0
m68k            randconfig-2000-20261211    gcc-8.5.0
m68k            randconfig-2000-20261212    gcc-8.5.0
m68k            randconfig-2001-20261211    gcc-8.5.0
m68k            randconfig-2001-20261212    gcc-8.5.0
m68k            randconfig-2200-20261211    gcc-16.2.0 smatch
m68k            randconfig-2200-20261212    gcc-15.3.0 smatch
m68k           randconfig-r2101-20261212    gcc-10.5.0 cocci
m68k           randconfig-r2101-20261212    gcc-11.5.0 cocci
m68k           randconfig-r2105-20261212    clang-24   cocci
m68k           randconfig-r2108-20261211    clang-17   cocci
m68k           randconfig-r2111-20261212    gcc-8.5.0  cocci
microblaze                   allnoconfig    gcc-16.2.0
microblaze                  allyesconfig    gcc-16.2.0
microblaze                     defconfig    clang-22
microblaze                     defconfig    clang-24
microblaze      randconfig-2000-20261211    gcc-8.5.0
microblaze      randconfig-2000-20261212    gcc-8.5.0
microblaze      randconfig-2001-20261211    gcc-8.5.0
microblaze      randconfig-2001-20261212    gcc-8.5.0
microblaze      randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze      randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze     randconfig-r2100-20261211    gcc-12.5.0 cocci
microblaze     randconfig-r2103-20261212    gcc-10.5.0 cocci
microblaze     randconfig-r2107-20261211    clang-17   cocci
microblaze     randconfig-r2301-20261212    clang-24   sparse
mips                         allnoconfig    gcc-16.2.0
mips                        allyesconfig    gcc-16.2.0
mips                     ath79_defconfig    gcc-16.2.0
mips                cu1000-neo_defconfig    clang-17
mips                      ip30_defconfig    gcc-16.2.0
mips                     malta_defconfig    gcc-16.2.0
mips           malta_qemu_32r6_defconfig    gcc-16.2.0
mips                 maltaaprp_defconfig    clang-17
mips             maltasmvp_eva_defconfig    gcc-16.2.0
mips               maltaup_xpa_defconfig    gcc-16.2.0
mips                   omega2p_defconfig    clang-17
mips            randconfig-2000-20261211    gcc-15.3.0
mips            randconfig-2000-20261212    clang-22
mips            randconfig-2000-20261212    clang-24
mips            randconfig-2001-20261211    gcc-15.3.0
mips            randconfig-2001-20261212    clang-22
mips            randconfig-2001-20261212    clang-24
mips            randconfig-2002-20261211    gcc-15.3.0
mips            randconfig-2002-20261212    clang-22
mips            randconfig-2002-20261212    clang-24
mips            randconfig-2200-20261211    clang-18   smatch
mips            randconfig-2200-20261211    clang-24   smatch
mips            randconfig-2200-20261212    clang-20   smatch
mips           randconfig-r2100-20261212    gcc-10.5.0 cocci
mips           randconfig-r2102-20261212    gcc-8.5.0  cocci
mips           randconfig-r2110-20261212    gcc-11.5.0 cocci
mips           randconfig-r2110-20261212    gcc-15.3.0 cocci
mips           randconfig-r2110-20261212    gcc-8.5.0  cocci
mips           randconfig-r2310-20261211    gcc-13.5.0 sparse
mips                     rb532_defconfig    gcc-16.2.0
mips                    rt305x_defconfig    gcc-16.2.0
mips                 sf19a2890_defconfig    gcc-16.2.0
nios2                       allmodconfig    clang-24
nios2                        allnoconfig    clang-24
nios2                          defconfig    clang-22
nios2                          defconfig    clang-24
nios2           randconfig-2000-20261211    gcc-9.5.0
nios2           randconfig-2000-20261212    gcc-10.5.0
nios2           randconfig-2001-20261211    gcc-9.5.0
nios2           randconfig-2001-20261212    gcc-10.5.0
nios2           randconfig-2002-20261211    clang-24
nios2           randconfig-2002-20261212    clang-24
nios2           randconfig-2003-20261211    clang-24
nios2           randconfig-2003-20261212    clang-24
nios2           randconfig-2200-20261211    gcc-8.5.0  smatch
nios2           randconfig-2200-20261212    gcc-10.5.0 smatch
nios2          randconfig-r2107-20261212    gcc-8.5.0  cocci
nios2          randconfig-r2108-20261211    gcc-16.2.0 cocci
nios2          randconfig-r2109-20261212    gcc-11.5.0 cocci
nios2          randconfig-r2309-20261211    gcc-13.5.0 sparse
nios2          randconfig-r2309-20261212    clang-18   sparse
openrisc                    allmodconfig    clang-24
openrisc                     allnoconfig    clang-24
openrisc              de0_nano_defconfig    gcc-16.2.0
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc               or1ksim_defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261211    gcc-15.3.0
openrisc        randconfig-2000-20261212    clang-22
openrisc        randconfig-2000-20261212    clang-24
openrisc        randconfig-2001-20261211    gcc-15.3.0
openrisc        randconfig-2001-20261212    clang-22
openrisc        randconfig-2001-20261212    clang-24
openrisc        randconfig-2002-20261211    gcc-15.3.0
openrisc        randconfig-2002-20261212    clang-22
openrisc        randconfig-2002-20261212    clang-24
openrisc        randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc        randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc       randconfig-r2104-20261212    gcc-10.5.0 cocci
openrisc       randconfig-r2110-20261211    gcc-16.2.0 cocci
parisc                       allnoconfig    clang-24
parisc                      allyesconfig    clang-24
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261211    gcc-9.5.0
parisc          randconfig-2000-20261212    gcc-10.5.0
parisc          randconfig-2001-20261211    gcc-9.5.0
parisc          randconfig-2001-20261212    gcc-10.5.0
parisc          randconfig-2002-20261211    gcc-10.5.0
parisc          randconfig-2002-20261212    clang-24
parisc          randconfig-2003-20261211    gcc-10.5.0
parisc          randconfig-2003-20261212    clang-24
parisc          randconfig-2200-20261211    gcc-15.3.0 smatch
parisc          randconfig-2200-20261212    gcc-12.5.0 smatch
parisc         randconfig-r2108-20261211    gcc-8.5.0  cocci
parisc64                       defconfig    clang-22
parisc64                       defconfig    clang-24
powerpc               adder875_defconfig    gcc-16.2.0
powerpc                      allnoconfig    clang-24
powerpc               amigaone_defconfig    gcc-16.2.0
powerpc                  eiger_defconfig    gcc-16.2.0
powerpc             iss476-smp_defconfig    gcc-16.2.0
powerpc            mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                 pcm030_defconfig    gcc-16.2.0
powerpc                 ppc44x_defconfig    clang-17
powerpc                 ppc64e_defconfig    clang-17
powerpc                 ppc64e_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261211    gcc-16.2.0
powerpc         randconfig-2000-20261212    gcc-8.5.0
powerpc         randconfig-2001-20261211    gcc-16.2.0
powerpc         randconfig-2001-20261212    gcc-8.5.0
powerpc         randconfig-2002-20261211    gcc-16.2.0
powerpc         randconfig-2002-20261212    gcc-8.5.0
powerpc         randconfig-2003-20261211    gcc-10.5.0
powerpc         randconfig-2003-20261212    clang-24
powerpc         randconfig-2004-20261211    gcc-10.5.0
powerpc         randconfig-2004-20261212    clang-24
powerpc         randconfig-2200-20261211    clang-17   smatch
powerpc         randconfig-2200-20261211    clang-24   smatch
powerpc        randconfig-r2108-20261212    gcc-8.5.0  cocci
powerpc        randconfig-r2109-20261211    gcc-8.5.0  cocci
powerpc        randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc        randconfig-r2307-20261212    gcc-16.2.0 sparse
powerpc        randconfig-r2308-20261211    gcc-13.5.0 sparse
powerpc        randconfig-r2309-20261212    gcc-16.2.0 sparse
powerpc               sam440ep_defconfig    gcc-16.2.0
powerpc               socrates_defconfig    gcc-16.2.0
powerpc                tqm8555_defconfig    clang-17
powerpc                tqm8555_defconfig    gcc-16.2.0
powerpc                   warp_defconfig    clang-17
powerpc            xes_mpc85xx_defconfig    gcc-16.2.0
powerpc64       randconfig-2000-20261211    gcc-16.2.0
powerpc64       randconfig-2000-20261212    gcc-8.5.0
powerpc64       randconfig-2001-20261211    gcc-16.2.0
powerpc64       randconfig-2001-20261212    gcc-8.5.0
powerpc64       randconfig-2002-20261211    gcc-16.2.0
powerpc64       randconfig-2002-20261212    gcc-8.5.0
powerpc64       randconfig-2003-20261211    gcc-10.5.0
powerpc64       randconfig-2003-20261212    clang-24
powerpc64       randconfig-2004-20261211    gcc-10.5.0
powerpc64       randconfig-2004-20261212    clang-24
powerpc64       randconfig-2200-20261211    clang-24   smatch
powerpc64       randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64      randconfig-r2106-20261211    gcc-16.2.0 cocci
powerpc64      randconfig-r2106-20261212    gcc-8.5.0  cocci
powerpc64      randconfig-r2109-20261211    gcc-11.5.0 cocci
powerpc64      randconfig-r2306-20261212    clang-18   sparse
powerpc64      randconfig-r2311-20261211    gcc-13.5.0 sparse
riscv                        allnoconfig    clang-24
riscv                          defconfig    gcc-16.2.0
riscv           randconfig-2000-20261211    clang-24
riscv           randconfig-2000-20261212    gcc-11.5.0
riscv           randconfig-2001-20261211    clang-24
riscv           randconfig-2001-20261212    gcc-11.5.0
riscv           randconfig-2002-20261211    clang-24
riscv           randconfig-2002-20261212    gcc-11.5.0
riscv           randconfig-2003-20261211    clang-24
riscv           randconfig-2003-20261212    gcc-11.5.0
riscv           randconfig-2004-20261211    clang-24
riscv           randconfig-2004-20261212    gcc-11.5.0
riscv           randconfig-2005-20261211    clang-24
riscv           randconfig-2005-20261212    gcc-11.5.0
riscv           randconfig-2006-20261211    clang-24
riscv           randconfig-2006-20261212    gcc-11.5.0
riscv           randconfig-2007-20261211    clang-24
riscv           randconfig-2007-20261212    gcc-11.5.0
riscv           randconfig-2200-20261211    gcc-12.5.0 smatch
riscv           randconfig-2200-20261212    gcc-15.3.0 smatch
riscv          randconfig-r2101-20261211    gcc-12.5.0 cocci
riscv          randconfig-r2104-20261212    gcc-11.5.0 cocci
riscv          randconfig-r2105-20261212    gcc-10.5.0 cocci
riscv          randconfig-r2108-20261211    gcc-11.5.0 cocci
riscv          randconfig-r2304-20261212    clang-24   sparse
riscv          randconfig-r2306-20261212    gcc-16.2.0 sparse
s390                        allmodconfig    clang-24
s390                         allnoconfig    clang-24
s390                     debug_defconfig    clang-17
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261211    gcc-14.4.0
s390            randconfig-2000-20261212    gcc-13.5.0
s390            randconfig-2001-20261211    gcc-14.4.0
s390            randconfig-2001-20261212    gcc-13.5.0
s390            randconfig-2002-20261211    gcc-14.4.0
s390            randconfig-2002-20261212    gcc-13.5.0
s390            randconfig-2003-20261211    gcc-14.4.0
s390            randconfig-2003-20261212    gcc-13.5.0
s390            randconfig-2004-20261211    gcc-14.4.0
s390            randconfig-2004-20261212    gcc-13.5.0
s390            randconfig-2005-20261211    gcc-14.4.0
s390            randconfig-2005-20261212    gcc-13.5.0
s390            randconfig-2006-20261211    clang-24
s390            randconfig-2006-20261212    gcc-11.5.0
s390            randconfig-2007-20261211    clang-24
s390            randconfig-2007-20261212    gcc-11.5.0
s390            randconfig-2200-20261211    gcc-8.5.0  smatch
s390            randconfig-2200-20261212    clang-19   smatch
s390           randconfig-r2104-20261212    clang-24   cocci
s390           randconfig-r2107-20261211    gcc-11.5.0 cocci
s390           randconfig-r2307-20261211    gcc-13.5.0 sparse
sh                          allmodconfig    gcc-16.2.0
sh                           allnoconfig    clang-24
sh                          allyesconfig    clang-24
sh                             defconfig    gcc-14
sh              randconfig-2000-20261211    gcc-16.2.0
sh              randconfig-2000-20261212    gcc-16.2.0
sh              randconfig-2001-20261211    gcc-16.2.0
sh              randconfig-2001-20261212    gcc-16.2.0
sh              randconfig-2002-20261211    gcc-16.2.0
sh              randconfig-2002-20261212    gcc-16.2.0
sh              randconfig-2003-20261211    gcc-16.2.0
sh              randconfig-2003-20261212    gcc-16.2.0
sh              randconfig-2004-20261211    gcc-16.2.0
sh              randconfig-2004-20261212    gcc-16.2.0
sh              randconfig-2005-20261211    gcc-16.2.0
sh              randconfig-2005-20261212    gcc-16.2.0
sh              randconfig-2006-20261211    clang-24
sh              randconfig-2006-20261212    gcc-11.5.0
sh              randconfig-2007-20261211    clang-24
sh              randconfig-2007-20261212    gcc-11.5.0
sh              randconfig-2200-20261211    gcc-13.5.0 smatch
sh              randconfig-2200-20261212    gcc-10.5.0 smatch
sh             randconfig-r2106-20261211    gcc-8.5.0  cocci
sh             randconfig-r2302-20261212    clang-24   sparse
sh             randconfig-r2304-20261211    clang-24   sparse
sh             randconfig-r2306-20261211    gcc-13.5.0 sparse
sh                     sdk7780_defconfig    gcc-16.2.0
sh                     sdk7786_defconfig    gcc-16.2.0
sh                      se7721_defconfig    gcc-16.2.0
sh                      se7780_defconfig    gcc-16.2.0
sh                sh7710voipgw_defconfig    gcc-16.2.0
sh             sh7785lcr_32bit_defconfig    clang-17
sh                         ul2_defconfig    gcc-16.2.0
sh                     urquell_defconfig    gcc-16.2.0
sparc                        allnoconfig    clang-24
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261211    clang-24
sparc           randconfig-2000-20261212    gcc-8.5.0
sparc           randconfig-2001-20261211    clang-24
sparc           randconfig-2001-20261212    gcc-8.5.0
sparc           randconfig-2002-20261211    clang-18
sparc           randconfig-2002-20261211    clang-24
sparc           randconfig-2002-20261212    clang-24
sparc           randconfig-2003-20261211    clang-18
sparc           randconfig-2003-20261211    clang-24
sparc           randconfig-2003-20261212    clang-24
sparc           randconfig-2200-20261211    gcc-13.5.0 smatch
sparc           randconfig-2200-20261212    gcc-16.2.0 smatch
sparc          randconfig-r2100-20261212    clang-24   cocci
sparc          randconfig-r2102-20261211    gcc-12.5.0 cocci
sparc          randconfig-r2111-20261212    gcc-11.5.0 cocci
sparc          randconfig-r2303-20261211    clang-24   sparse
sparc          randconfig-r2303-20261212    clang-24   sparse
sparc                  sparc64_defconfig    gcc-16.2.0
sparc64                     allmodconfig    clang-24
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261211    clang-24
sparc64         randconfig-2000-20261212    gcc-8.5.0
sparc64         randconfig-2001-20261211    clang-24
sparc64         randconfig-2001-20261212    gcc-8.5.0
sparc64         randconfig-2002-20261211    clang-18
sparc64         randconfig-2002-20261211    clang-24
sparc64         randconfig-2002-20261212    clang-24
sparc64         randconfig-2003-20261211    clang-18
sparc64         randconfig-2003-20261211    clang-24
sparc64         randconfig-2003-20261212    clang-24
sparc64         randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64         randconfig-2200-20261212    clang-20   smatch
sparc64         randconfig-2200-20261212    clang-24   smatch
sparc64        randconfig-r2107-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2111-20261211    gcc-16.2.0 cocci
sparc64        randconfig-r2300-20261211    clang-24   sparse
sparc64        randconfig-r2305-20261211    clang-17   sparse
sparc64        randconfig-r2308-20261212    clang-18   sparse
sparc64        randconfig-r2310-20261212    gcc-16.2.0 sparse
um                          allmodconfig    clang-24
um                           allnoconfig    clang-24
um                          allyesconfig    gcc-16.2.0
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um              randconfig-2000-20261211    clang-24
um              randconfig-2000-20261212    gcc-8.5.0
um              randconfig-2001-20261211    clang-24
um              randconfig-2001-20261212    gcc-8.5.0
um              randconfig-2002-20261211    clang-18
um              randconfig-2002-20261211    clang-24
um              randconfig-2002-20261212    clang-24
um              randconfig-2003-20261211    clang-18
um              randconfig-2003-20261211    clang-24
um              randconfig-2003-20261212    clang-24
um              randconfig-2200-20261211    gcc-14     smatch
um              randconfig-2200-20261212    clang-24   smatch
um             randconfig-r2106-20261212    gcc-14     cocci
um             randconfig-r2110-20261211    gcc-8.5.0  cocci
um             randconfig-r2300-20261211    clang-17   sparse
um             randconfig-r2301-20261211    clang-24   sparse
um             randconfig-r2304-20261211    clang-17   sparse
um                      x86_64_defconfig    gcc-14
um                      x86_64_defconfig    gcc-16.2.0
x86_64                       allnoconfig    clang-24
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-22
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261211    gcc-14
x86_64          randconfig-2000-20261212    clang-22
x86_64          randconfig-2000-20261212    clang-23
x86_64          randconfig-2001-20261211    gcc-14
x86_64          randconfig-2001-20261212    clang-22
x86_64          randconfig-2001-20261212    clang-23
x86_64          randconfig-2002-20261211    gcc-14
x86_64          randconfig-2002-20261212    clang-22
x86_64          randconfig-2002-20261212    clang-23
x86_64          randconfig-2003-20261211    gcc-14
x86_64          randconfig-2003-20261212    clang-22
x86_64          randconfig-2003-20261212    clang-23
x86_64          randconfig-2004-20261211    gcc-14
x86_64          randconfig-2004-20261212    clang-22
x86_64          randconfig-2004-20261212    clang-23
x86_64          randconfig-2005-20261211    gcc-14
x86_64          randconfig-2005-20261212    clang-22
x86_64          randconfig-2005-20261212    clang-23
x86_64          randconfig-2006-20261211    clang-22
x86_64          randconfig-2006-20261212    clang-22
x86_64          randconfig-2007-20261211    clang-22
x86_64          randconfig-2007-20261212    clang-22
x86_64          randconfig-2008-20261211    clang-22
x86_64          randconfig-2008-20261212    clang-22
x86_64          randconfig-2009-20261211    clang-22
x86_64          randconfig-2009-20261212    clang-22
x86_64          randconfig-2010-20261211    clang-22
x86_64          randconfig-2010-20261212    clang-22
x86_64          randconfig-2011-20261211    clang-22
x86_64          randconfig-2011-20261212    clang-22
x86_64          randconfig-2100-20261211    gcc-14     cocci
x86_64          randconfig-2100-20261212    clang-22   cocci
x86_64          randconfig-2100-20261212    clang-23   cocci
x86_64          randconfig-2101-20261211    gcc-14     cocci
x86_64          randconfig-2101-20261212    clang-22   cocci
x86_64          randconfig-2101-20261212    clang-23   cocci
x86_64          randconfig-2102-20261211    gcc-14     cocci
x86_64          randconfig-2102-20261212    clang-22   cocci
x86_64          randconfig-2102-20261212    clang-23   cocci
x86_64          randconfig-2103-20261211    gcc-14     cocci
x86_64          randconfig-2103-20261212    clang-22   cocci
x86_64          randconfig-2103-20261212    clang-23   cocci
x86_64          randconfig-2104-20261211    gcc-14     cocci
x86_64          randconfig-2104-20261212    clang-22   cocci
x86_64          randconfig-2104-20261212    clang-23   cocci
x86_64          randconfig-2105-20261211    gcc-14     cocci
x86_64          randconfig-2105-20261212    clang-22   cocci
x86_64          randconfig-2105-20261212    clang-23   cocci
x86_64          randconfig-2200-20261211    gcc-14     smatch
x86_64          randconfig-2200-20261212    clang-22   smatch
x86_64          randconfig-2200-20261212    clang-23   smatch
x86_64          randconfig-2300-20261211    gcc-14     sparse
x86_64          randconfig-2300-20261212    clang-22   sparse
x86_64          randconfig-2301-20261211    gcc-14     sparse
x86_64          randconfig-2301-20261212    clang-22   sparse
x86_64          randconfig-2302-20261211    gcc-14     sparse
x86_64          randconfig-2302-20261212    clang-22   sparse
x86_64         randconfig-r2104-20261211    gcc-12.5.0 cocci
x86_64         randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64         randconfig-r2109-20261212    gcc-8.5.0  cocci
x86_64         randconfig-r2311-20261212    gcc-16.2.0 sparse
x86_64                          rhel-9.4    clang-22
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-22
x86_64                      rhel-9.4-bpf    clang-23
x86_64                      rhel-9.4-bpf    gcc-14
x86_64                     rhel-9.4-func    clang-22
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-22
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-22
x86_64                    rhel-9.4-kunit    clang-23
x86_64                    rhel-9.4-kunit    gcc-14
x86_64                      rhel-9.4-ltp    clang-22
x86_64                      rhel-9.4-ltp    clang-23
x86_64                      rhel-9.4-ltp    gcc-14
x86_64                     rhel-9.4-rust    clang-22
x86_64                     rhel-9.4-rust    clang-23
xtensa                       allnoconfig    clang-24
xtensa                      allyesconfig    clang-24
xtensa                  common_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261211    gcc-11.5.0
xtensa          randconfig-2001-20261211    gcc-11.5.0
xtensa          randconfig-2002-20261211    clang-18
xtensa          randconfig-2002-20261211    clang-24
xtensa          randconfig-2002-20261212    clang-24
xtensa          randconfig-2003-20261211    clang-18
xtensa          randconfig-2003-20261211    clang-24
xtensa          randconfig-2003-20261212    clang-24
xtensa          randconfig-2200-20261211    gcc-8.5.0  smatch
xtensa          randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa         randconfig-r2100-20261212    gcc-8.5.0  cocci
xtensa         randconfig-r2103-20261212    clang-24   cocci
xtensa         randconfig-r2107-20261212    gcc-11.5.0 cocci
xtensa         randconfig-r2111-20261211    gcc-8.5.0  cocci
xtensa         randconfig-r2111-20261212    gcc-15.3.0 cocci
xtensa               smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

