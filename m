Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B1F606A31D
	for <linux-erofs@archiver.kernel.org>; Mon, 14 Dec 2026 13:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFjjgiBv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp0sn5GDZz2xxr;
	Tue, 15 Dec 2026 00:10:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797253837;
	cv=none; b=TjyCHqHXzbvCTwrTksZPSLUathWGlzf6YYF1TD4x+L7G7a5z8bNIBx8v6uUl4AqDY68a2WXruDwXHYvOqHfoZFw16+GxMo48nsFZEc62ZewplaBY2C2d2wgaKQlxOFde6Ya7gZxCI/PQkvrlsKNPSiYIm/fRBb9rDxU3LqGAU05xaeRDXyop8BCe28nXlxdUc4Nprz/DVqXoQfiDNbGpnCQtu6CMXlI5ni/aN3RdGIuGNhKveFpNtuX0NuEBoTa/a2lrDVl1rh5ZehcYPAovP75oJQ8ibV7MRzY0IvoU8nSYyKbTi7AFVSZz7F2UwG8ldo7iJFFBaueA658Q5I27gA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797253837; c=relaxed/relaxed;
	bh=biGRQurREr5XYgsAR4IIY1alMFviyhYllrsmFKT0Axs=;
	h=Date:From:To:Cc:Subject:Message-ID; b=eUxoRFW9GbIqXmH3ujB+XA957oTGGM+0DQI55vzpLK4dHurs2ud5inZwDq2Ms5PaGDxq24BuB5c61DgoxQrWRdQoAAo0htMJJOYC1hpK8XcsWksKhtGVP26XA9IXnMozq66D0iimA55ZXp1FjkB+OWoVaArBq3ssEQv+/Qo77JiDnNORP/ZlLxso9E2xGmbGufDbxXJo7bE0gpx4mPfPr9ayK68kdt6jQiXHe8szu7Dr2i3jeU2vfTuFBATS9e/a2MoEWy8VsmQaTxDIV6vJry8GRRXuOkPuO35/LaHVDT3vq1kE3zzHHrqoay37AkleaodJ68U93WJDgolmUkEY3g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFjjgiBv; dkim-atps=neutral; spf=pass (client-ip=192.198.163.18; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RFjjgiBv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.18; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp0sg655Zz2xwN
	for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 00:10:30 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253832; x=1828789832;
  h=date:from:to:cc:subject:message-id;
  bh=biGRQurREr5XYgsAR4IIY1alMFviyhYllrsmFKT0Axs=;
  b=RFjjgiBvK0wc45vCp0nZBHtwz7KK8bI6BU69SXeTohZry/yAY2JuX2on
   +mt9PI6j4q7qjdnrQEP4ctu9lUzmEthdSmA/96gF84hf2XTaSduMAfSpu
   2+5j7UAXkWAj+PZciuhjVoYVs8pCHm+2saqdIAtJX1ldv6tUgzoM//ET5
   vivcCZ12K32FN/7+xBy2P9bRq9fwRf58hKDYWYmmEqiTis8YYk9z9o6tO
   hMDepH1NOIss5Mx2cko21/Hmf9r/hPjlEPEfKGwb0GkU2N5BGDvDZbp6a
   g/nukjXWV3UimUn3ZWc3RfDyCEacpE7k5kvm4RkIQfOydC/ehpqfS2t+2
   w==;
X-CSE-ConnectionGUID: NbxmGmP9T9uwNJHX/Fq2lg==
X-CSE-MsgGUID: k2XNkctIQweq6h/1nzMniQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6269337"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6269337"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:10:28 -0800
X-CSE-ConnectionGUID: 7xxadUVLRJGqyIApXsrVJw==
X-CSE-MsgGUID: NtqDlD5NTuS0FihjefRgvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8151547"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 14 Dec 2026 05:10:27 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd5ot-00000000Gnh-41IR;
	Mon, 14 Dec 2026 13:10:23 +0000
Date: Mon, 14 Dec 2026 21:10:13 +0800
From: kernel test robot <lkp@intel.com>
To: Gao Xiang <xiang.gao@docker.com>
Cc: Xiang Gao <xiang@kernel.org>, linux-erofs@lists.ozlabs.org
Subject: [xiang-erofs:dev] BUILD SUCCESS
 84aeaf3f842490c311df8dd108ec9bc23ef6cc5c
Message-ID: <20261214211013.qMsEATiw-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
branch HEAD: 84aeaf3f842490c311df8dd108ec9bc23ef6cc5c  erofs: fall back to RWF_DONTCACHE for compressed O_DIRECT reads

elapsed time: 1617m

configs tested: 738
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261213    gcc-13.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261213    gcc-15.3.0 smatch
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha       randconfig-r2100-20261213    gcc-14.4.0 cocci
alpha       randconfig-r2103-20261213    gcc-8.5.0  cocci
alpha       randconfig-r2109-20261213    gcc-8.5.0  cocci
alpha       randconfig-r2110-20261213    clang-23   cocci
alpha       randconfig-r2301-20261213    clang-17   sparse
alpha       randconfig-r2307-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2308-20261213    gcc-8.5.0  sparse
alpha       randconfig-r2308-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2310-20261213    gcc-9.5.0  sparse
alpha       randconfig-r2311-20261214    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261213    gcc-11.5.0
arc          randconfig-2000-20261213    gcc-8.5.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261213    gcc-11.5.0
arc          randconfig-2001-20261213    gcc-15.3.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261213    gcc-11.5.0
arc          randconfig-2002-20261213    gcc-13.5.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261213    gcc-11.5.0
arc          randconfig-2003-20261213    gcc-8.5.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261213    gcc-11.5.0
arc          randconfig-2004-20261213    gcc-13.5.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261213    gcc-11.5.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261213    clang-24
arc          randconfig-2006-20261214    gcc-8.5.0
arc          randconfig-2007-20261213    clang-24
arc          randconfig-2007-20261214    gcc-8.5.0
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc          randconfig-2200-20261214    gcc-16.2.0 smatch
arc         randconfig-r2100-20261213    gcc-14.4.0 cocci
arc         randconfig-r2102-20261213    gcc-14.4.0 cocci
arc         randconfig-r2104-20261213    gcc-14.4.0 cocci
arc         randconfig-r2104-20261214    gcc-9.5.0  cocci
arc         randconfig-r2105-20261213    gcc-14.4.0 cocci
arc         randconfig-r2106-20261213    clang-23   cocci
arc         randconfig-r2106-20261213    gcc-8.5.0  cocci
arc         randconfig-r2308-20261213    gcc-9.5.0  sparse
arc         randconfig-r2310-20261213    clang-24   sparse
arm                         defconfig    clang-20
arm                  exynos_defconfig    clang-24
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    clang-17
arm               multi_v4t_defconfig    clang-24
arm                multi_v5_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    clang-22
arm                 mv78xx0_defconfig    gcc-16.2.0
arm          randconfig-2000-20261213    gcc-12.5.0
arm          randconfig-2000-20261213    gcc-15.3.0
arm          randconfig-2000-20261214    gcc-11.5.0
arm          randconfig-2001-20261213    clang-24
arm          randconfig-2001-20261213    gcc-12.5.0
arm          randconfig-2001-20261214    gcc-11.5.0
arm          randconfig-2002-20261213    gcc-11.5.0
arm          randconfig-2002-20261213    gcc-12.5.0
arm          randconfig-2002-20261214    gcc-11.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2003-20261214    gcc-8.5.0
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2004-20261214    gcc-8.5.0
arm          randconfig-2005-20261213    clang-24
arm          randconfig-2005-20261214    gcc-8.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2006-20261214    gcc-8.5.0
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm          randconfig-2200-20261214    gcc-8.5.0  smatch
arm         randconfig-r2106-20261214    gcc-9.5.0  cocci
arm         randconfig-r2107-20261213    gcc-11.5.0 cocci
arm         randconfig-r2305-20261213    clang-17   sparse
arm         randconfig-r2309-20261213    clang-24   sparse
arm         randconfig-r2309-20261213    gcc-12     sparse
arm         randconfig-r2310-20261213    gcc-13.5.0 sparse
arm         randconfig-r2311-20261213    gcc-13.5.0 sparse
arm                 s5pv210_defconfig    gcc-16.2.0
arm                   spitz_defconfig    gcc-16.2.0
arm64                       defconfig    clang-17
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261213    clang-17
arm64        randconfig-2000-20261213    gcc-12.5.0
arm64        randconfig-2000-20261214    gcc-11.5.0
arm64        randconfig-2001-20261213    gcc-12.5.0
arm64        randconfig-2001-20261214    gcc-11.5.0
arm64        randconfig-2002-20261213    clang-24
arm64        randconfig-2002-20261213    gcc-12.5.0
arm64        randconfig-2002-20261214    gcc-11.5.0
arm64        randconfig-2003-20261213    clang-24
arm64        randconfig-2003-20261213    gcc-11.5.0
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2004-20261213    clang-24
arm64        randconfig-2004-20261213    gcc-11.5.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2005-20261213    gcc-11.5.0
arm64        randconfig-2005-20261213    gcc-12.5.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2006-20261213    gcc-11.5.0
arm64        randconfig-2006-20261213    gcc-14.4.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2200-20261213    gcc-16.2.0 smatch
arm64       randconfig-r2103-20261213    clang-24   cocci
arm64       randconfig-r2106-20261213    clang-17   cocci
arm64       randconfig-r2108-20261213    gcc-8.5.0  cocci
arm64       randconfig-r2108-20261214    gcc-9.5.0  cocci
arm64       randconfig-r2109-20261213    clang-17   cocci
arm64       randconfig-r2111-20261213    gcc-8.5.0  cocci
arm64       randconfig-r2303-20261213    clang-17   sparse
arm64       randconfig-r2306-20261213    gcc-16.2.0 sparse
arm64       randconfig-r2310-20261213    gcc-16.2.0 sparse
arm64       randconfig-r2311-20261213    gcc-8.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2000-20261214    gcc-14.4.0
csky         randconfig-2001-20261213    gcc-11.5.0
csky         randconfig-2001-20261213    gcc-13.5.0
csky         randconfig-2001-20261214    gcc-14.4.0
csky         randconfig-2002-20261213    gcc-11.5.0
csky         randconfig-2002-20261213    gcc-16.2.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2003-20261213    gcc-11.5.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2101-20261213    clang-21   cocci
csky        randconfig-r2101-20261213    gcc-16.2.0 cocci
csky        randconfig-r2102-20261213    gcc-16.2.0 cocci
csky        randconfig-r2107-20261213    gcc-14     cocci
csky        randconfig-r2109-20261213    gcc-11.5.0 cocci
csky        randconfig-r2110-20261213    clang-19   cocci
csky        randconfig-r2111-20261213    clang-17   cocci
csky        randconfig-r2111-20261214    gcc-9.5.0  cocci
csky        randconfig-r2300-20261213    clang-17   sparse
csky        randconfig-r2303-20261213    clang-24   sparse
csky        randconfig-r2304-20261213    gcc-10.5.0 sparse
csky        randconfig-r2306-20261214    gcc-16.2.0 sparse
csky        randconfig-r2309-20261213    gcc-8.5.0  sparse
csky        randconfig-r2311-20261213    gcc-12     sparse
csky        randconfig-r2311-20261213    gcc-16.2.0 sparse
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261213    clang-24
hexagon      randconfig-2000-20261213    gcc-13.5.0
hexagon      randconfig-2000-20261214    gcc-14.4.0
hexagon      randconfig-2001-20261213    clang-24
hexagon      randconfig-2001-20261213    gcc-13.5.0
hexagon      randconfig-2001-20261214    gcc-14.4.0
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2002-20261214    clang-18
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2003-20261214    clang-18
hexagon      randconfig-2200-20261213    clang-24   smatch
hexagon      randconfig-2200-20261214    clang-24   smatch
hexagon     randconfig-r2102-20261213    gcc-13     cocci
hexagon     randconfig-r2106-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2108-20261213    gcc-14     cocci
hexagon     randconfig-r2109-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261214    gcc-9.5.0  cocci
hexagon     randconfig-r2306-20261213    gcc-9.5.0  sparse
hexagon     randconfig-r2307-20261213    clang-24   sparse
hexagon     randconfig-r2309-20261213    clang-23   sparse
hexagon     randconfig-r2309-20261213    gcc-16.2.0 sparse
i386                        defconfig    clang-23
i386         randconfig-2000-20261213    clang-23
i386         randconfig-2000-20261213    gcc-14
i386         randconfig-2001-20261213    clang-23
i386         randconfig-2001-20261213    gcc-14
i386         randconfig-2002-20261213    gcc-14
i386         randconfig-2003-20261213    clang-23
i386         randconfig-2003-20261213    gcc-14
i386         randconfig-2004-20261213    clang-23
i386         randconfig-2004-20261213    gcc-14
i386         randconfig-2005-20261213    gcc-14
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2010-20261213    clang-23
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2012-20261213    clang-23
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2100-20261214    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2101-20261214    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2102-20261214    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2103-20261213    gcc-12     cocci
i386         randconfig-2103-20261214    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2104-20261214    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2105-20261213    gcc-14     cocci
i386         randconfig-2105-20261214    clang-23   cocci
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261213    clang-23   sparse
i386         randconfig-2300-20261214    clang-23   sparse
i386         randconfig-2301-20261213    clang-23   sparse
i386         randconfig-2301-20261214    clang-23   sparse
i386         randconfig-2302-20261213    clang-23   sparse
i386         randconfig-2302-20261214    clang-23   sparse
i386        randconfig-r2101-20261213    clang-24   cocci
i386        randconfig-r2103-20261213    clang-21   cocci
i386        randconfig-r2103-20261213    gcc-13     cocci
i386        randconfig-r2107-20261213    clang-17   cocci
i386        randconfig-r2108-20261213    gcc-11.5.0 cocci
i386        randconfig-r2301-20261213    clang-23   sparse
i386        randconfig-r2303-20261213    gcc-8.5.0  sparse
i386        randconfig-r2307-20261213    gcc-8.5.0  sparse
i386        randconfig-r2308-20261213    clang-24   sparse
i386        randconfig-r2309-20261213    clang-22   sparse
i386        randconfig-r2310-20261214    gcc-16.2.0 sparse
i386        randconfig-r2311-20261214    gcc-16.2.0 sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261213    gcc-11.5.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261213    gcc-11.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2002-20261214    clang-18
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2003-20261214    clang-18
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261214    clang-18   smatch
loongarch   randconfig-r2101-20261213    gcc-8.5.0  cocci
loongarch   randconfig-r2101-20261214    gcc-9.5.0  cocci
loongarch   randconfig-r2107-20261213    gcc-11.5.0 cocci
loongarch   randconfig-r2108-20261213    clang-23   cocci
loongarch   randconfig-r2109-20261214    gcc-9.5.0  cocci
loongarch   randconfig-r2302-20261213    clang-18   sparse
loongarch   randconfig-r2303-20261213    gcc-14.4.0 sparse
loongarch   randconfig-r2305-20261213    clang-24   sparse
loongarch   randconfig-r2306-20261213    clang-24   sparse
loongarch   randconfig-r2306-20261214    gcc-16.2.0 sparse
loongarch   randconfig-r2308-20261213    gcc-16.2.0 sparse
loongarch   randconfig-r2309-20261214    gcc-16.2.0 sparse
m68k                        defconfig    gcc-16.2.0
m68k               m5208evb_defconfig    gcc-16.2.0
m68k               m5249evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k               m5475evb_defconfig    gcc-16.2.0
m68k                  multi_defconfig    clang-24
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2000-20261213    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-14.4.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2104-20261213    gcc-8.5.0  cocci
m68k        randconfig-r2105-20261213    gcc-8.5.0  cocci
m68k        randconfig-r2302-20261213    gcc-14.4.0 sparse
m68k        randconfig-r2303-20261213    gcc-15.3.0 sparse
m68k        randconfig-r2310-20261213    gcc-14     sparse
m68k        randconfig-r2310-20261213    gcc-16.2.0 sparse
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze               alldefconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2000-20261213    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261213    gcc-11.5.0 smatch
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze  randconfig-r2100-20261213    gcc-8.5.0  cocci
microblaze  randconfig-r2102-20261213    gcc-8.5.0  cocci
microblaze  randconfig-r2104-20261213    gcc-8.5.0  cocci
microblaze  randconfig-r2107-20261213    clang-23   cocci
microblaze  randconfig-r2108-20261213    clang-17   cocci
microblaze  randconfig-r2108-20261213    gcc-11.5.0 cocci
microblaze  randconfig-r2300-20261213    gcc-14.4.0 sparse
microblaze  randconfig-r2302-20261213    gcc-8.5.0  sparse
microblaze  randconfig-r2303-20261213    clang-17   sparse
microblaze  randconfig-r2305-20261213    gcc-9.5.0  sparse
microblaze  randconfig-r2307-20261213    gcc-12     sparse
microblaze  randconfig-r2307-20261213    gcc-13.5.0 sparse
microblaze  randconfig-r2309-20261213    gcc-13.5.0 sparse
microblaze  randconfig-r2310-20261214    gcc-16.2.0 sparse
mips                   ci20_defconfig    clang-17
mips                   ci20_defconfig    gcc-16.2.0
mips             eyeq6lplus_defconfig    gcc-16.2.0
mips                    gpr_defconfig    clang-21
mips                   ip28_defconfig    gcc-16.2.0
mips                   jazz_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    clang-17
mips         randconfig-2000-20261213    clang-24
mips         randconfig-2000-20261213    gcc-8.5.0
mips         randconfig-2000-20261214    clang-17
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2001-20261214    clang-17
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2002-20261214    clang-17
mips         randconfig-2200-20261213    gcc-9.5.0  smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2103-20261213    gcc-8.5.0  cocci
mips        randconfig-r2105-20261213    clang-24   cocci
mips        randconfig-r2109-20261213    clang-17   cocci
mips        randconfig-r2109-20261213    clang-19   cocci
mips        randconfig-r2110-20261213    gcc-14     cocci
mips        randconfig-r2111-20261213    clang-22   cocci
mips        randconfig-r2111-20261213    gcc-11.5.0 cocci
mips        randconfig-r2302-20261213    clang-23   sparse
mips        randconfig-r2303-20261213    gcc-8.5.0  sparse
mips        randconfig-r2304-20261213    clang-17   sparse
mips        randconfig-r2308-20261213    gcc-12     sparse
mips        randconfig-r2311-20261213    gcc-9.5.0  sparse
mips           sb1250_swarm_defconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261213    gcc-11.5.0
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2001-20261213    gcc-11.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2002-20261214    clang-18
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2003-20261214    clang-18
nios2        randconfig-2200-20261213    gcc-11.5.0 smatch
nios2        randconfig-2200-20261214    gcc-8.5.0  smatch
nios2       randconfig-r2104-20261213    gcc-14.4.0 cocci
nios2       randconfig-r2106-20261213    gcc-14     cocci
nios2       randconfig-r2108-20261213    gcc-11.5.0 cocci
nios2       randconfig-r2110-20261213    clang-17   cocci
nios2       randconfig-r2301-20261213    gcc-15.3.0 sparse
nios2       randconfig-r2304-20261213    gcc-8.5.0  sparse
nios2       randconfig-r2306-20261213    gcc-11.5.0 sparse
openrisc           de0_nano_defconfig    clang-24
openrisc                    defconfig    gcc-16.2.0
openrisc          or1klitex_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261213    clang-24
openrisc     randconfig-2000-20261213    gcc-16.2.0
openrisc     randconfig-2000-20261214    clang-17
openrisc     randconfig-2001-20261213    clang-24
openrisc     randconfig-2001-20261213    gcc-16.2.0
openrisc     randconfig-2001-20261214    clang-17
openrisc     randconfig-2002-20261213    clang-24
openrisc     randconfig-2002-20261213    gcc-13.5.0
openrisc     randconfig-2002-20261214    clang-17
openrisc     randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc     randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc    randconfig-r2100-20261213    gcc-13     cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
openrisc    randconfig-r2106-20261213    clang-24   cocci
openrisc    randconfig-r2106-20261213    gcc-11.5.0 cocci
openrisc    randconfig-r2108-20261213    clang-17   cocci
openrisc    randconfig-r2108-20261213    clang-19   cocci
openrisc    randconfig-r2110-20261213    gcc-8.5.0  cocci
openrisc    randconfig-r2303-20261213    clang-23   sparse
openrisc    randconfig-r2305-20261213    clang-23   sparse
openrisc    randconfig-r2305-20261213    gcc-14.4.0 sparse
openrisc    randconfig-r2305-20261213    gcc-8.5.0  sparse
openrisc    randconfig-r2306-20261213    clang-22   sparse
openrisc    randconfig-r2306-20261213    gcc-12     sparse
openrisc    randconfig-r2306-20261213    gcc-8.5.0  sparse
openrisc    randconfig-r2307-20261214    gcc-16.2.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261213    gcc-11.5.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2001-20261213    gcc-11.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2002-20261213    gcc-16.2.0
parisc       randconfig-2002-20261213    gcc-8.5.0
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261213    gcc-16.2.0
parisc       randconfig-2003-20261213    gcc-9.5.0
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261213    gcc-13     cocci
parisc      randconfig-r2102-20261213    gcc-16.2.0 cocci
parisc      randconfig-r2103-20261213    gcc-14.4.0 cocci
parisc      randconfig-r2104-20261213    clang-24   cocci
parisc      randconfig-r2106-20261213    clang-19   cocci
parisc      randconfig-r2107-20261214    gcc-9.5.0  cocci
parisc      randconfig-r2108-20261213    gcc-16.2.0 cocci
parisc      randconfig-r2110-20261213    gcc-11.5.0 cocci
parisc      randconfig-r2300-20261213    gcc-8.5.0  sparse
parisc      randconfig-r2301-20261213    gcc-8.5.0  sparse
parisc      randconfig-r2310-20261213    gcc-8.5.0  sparse
parisc64                    defconfig    gcc-16.2.0
powerpc             akebono_defconfig    gcc-16.2.0
powerpc            amigaone_defconfig    clang-24
powerpc              arches_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    clang-17
powerpc             ep8248e_defconfig    gcc-16.2.0
powerpc                  g5_defconfig    gcc-16.2.0
powerpc           motionpro_defconfig    gcc-16.2.0
powerpc             mpc5200_defconfig    clang-24
powerpc         mpc836x_rdk_defconfig    clang-24
powerpc               ppc64_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261213    clang-21
powerpc      randconfig-2000-20261213    gcc-8.5.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261213    clang-21
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261213    clang-17
powerpc      randconfig-2002-20261213    clang-21
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261213    clang-24
powerpc      randconfig-2003-20261213    gcc-16.2.0
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261213    clang-24
powerpc      randconfig-2004-20261213    gcc-16.2.0
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc     randconfig-r2100-20261213    clang-21   cocci
powerpc     randconfig-r2102-20261213    gcc-8.5.0  cocci
powerpc     randconfig-r2107-20261213    clang-24   cocci
powerpc     randconfig-r2110-20261213    gcc-11.5.0 cocci
powerpc     randconfig-r2111-20261213    clang-24   cocci
powerpc     randconfig-r2302-20261213    clang-17   sparse
powerpc     randconfig-r2304-20261213    gcc-15.3.0 sparse
powerpc     randconfig-r2309-20261213    gcc-9.5.0  sparse
powerpc     randconfig-r2311-20261213    gcc-13.5.0 sparse
powerpc             redwood_defconfig    gcc-16.2.0
powerpc             taishan_defconfig    gcc-16.2.0
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc                 wii_defconfig    clang-17
powerpc64                alldefconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261213    clang-21
powerpc64    randconfig-2000-20261213    gcc-14.4.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261213    clang-21
powerpc64    randconfig-2001-20261213    clang-23
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261213    clang-21
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261213    gcc-16.2.0
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261213    clang-17
powerpc64    randconfig-2004-20261213    gcc-16.2.0
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2100-20261214    gcc-9.5.0  cocci
powerpc64   randconfig-r2101-20261213    gcc-8.5.0  cocci
powerpc64   randconfig-r2103-20261213    gcc-14.4.0 cocci
powerpc64   randconfig-r2104-20261213    gcc-16.2.0 cocci
powerpc64   randconfig-r2107-20261213    clang-17   cocci
powerpc64   randconfig-r2108-20261213    clang-24   cocci
powerpc64   randconfig-r2301-20261213    gcc-14.4.0 sparse
powerpc64   randconfig-r2304-20261213    clang-24   sparse
powerpc64   randconfig-r2306-20261213    clang-24   sparse
riscv                       defconfig    clang-19
riscv            nommu_virt_defconfig    clang-17
riscv        randconfig-2000-20261213    gcc-12.5.0
riscv        randconfig-2000-20261213    gcc-8.5.0
riscv        randconfig-2000-20261214    clang-20
riscv        randconfig-2001-20261213    clang-17
riscv        randconfig-2001-20261213    gcc-8.5.0
riscv        randconfig-2001-20261214    clang-20
riscv        randconfig-2002-20261213    clang-24
riscv        randconfig-2002-20261213    gcc-8.5.0
riscv        randconfig-2002-20261214    clang-20
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2003-20261214    clang-20
riscv        randconfig-2004-20261213    clang-24
riscv        randconfig-2004-20261213    gcc-8.5.0
riscv        randconfig-2004-20261214    clang-20
riscv        randconfig-2005-20261213    clang-17
riscv        randconfig-2005-20261213    gcc-8.5.0
riscv        randconfig-2005-20261214    clang-20
riscv        randconfig-2006-20261213    clang-23
riscv        randconfig-2006-20261213    clang-24
riscv        randconfig-2006-20261214    gcc-13.5.0
riscv        randconfig-2007-20261213    clang-24
riscv        randconfig-2007-20261214    gcc-13.5.0
riscv        randconfig-2200-20261213    clang-24   smatch
riscv        randconfig-2200-20261214    gcc-8.5.0  smatch
riscv       randconfig-r2105-20261213    gcc-8.5.0  cocci
riscv       randconfig-r2107-20261213    clang-19   cocci
riscv       randconfig-r2109-20261213    clang-23   cocci
riscv       randconfig-r2111-20261213    clang-17   cocci
riscv       randconfig-r2306-20261213    gcc-13.5.0 sparse
riscv       randconfig-r2307-20261213    clang-22   sparse
riscv       randconfig-r2307-20261213    gcc-16.2.0 sparse
riscv       randconfig-r2308-20261213    clang-19   sparse
riscv       randconfig-r2309-20261214    gcc-16.2.0 sparse
riscv       randconfig-r2311-20261213    gcc-14     sparse
s390                        defconfig    clang-23
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2006-20261213    clang-24
s390         randconfig-2006-20261213    gcc-16.2.0
s390         randconfig-2006-20261214    gcc-13.5.0
s390         randconfig-2007-20261213    clang-24
s390         randconfig-2007-20261214    gcc-13.5.0
s390         randconfig-2200-20261213    clang-24   smatch
s390         randconfig-2200-20261214    gcc-13.5.0 smatch
s390        randconfig-r2102-20261213    clang-24   cocci
s390        randconfig-r2103-20261213    gcc-16.2.0 cocci
s390        randconfig-r2104-20261213    clang-17   cocci
s390        randconfig-r2106-20261213    gcc-8.5.0  cocci
s390        randconfig-r2109-20261213    gcc-11.5.0 cocci
s390        randconfig-r2111-20261213    gcc-11.5.0 cocci
s390        randconfig-r2300-20261213    clang-24   sparse
s390        randconfig-r2302-20261213    clang-24   sparse
s390        randconfig-r2305-20261213    clang-24   sparse
s390        randconfig-r2307-20261213    gcc-14     sparse
s390        randconfig-r2311-20261213    clang-22   sparse
sh                          defconfig    gcc-16.2.0
sh                edosk7760_defconfig    gcc-16.2.0
sh                  r7780mp_defconfig    clang-17
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2000-20261214    gcc-10.5.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2001-20261213    gcc-16.2.0
sh           randconfig-2001-20261214    gcc-10.5.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2002-20261213    gcc-16.2.0
sh           randconfig-2002-20261214    gcc-10.5.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2003-20261213    gcc-16.2.0
sh           randconfig-2003-20261214    gcc-10.5.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2004-20261214    gcc-10.5.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2005-20261213    gcc-16.2.0
sh           randconfig-2005-20261214    gcc-10.5.0
sh           randconfig-2006-20261213    clang-24
sh           randconfig-2006-20261213    gcc-16.2.0
sh           randconfig-2006-20261214    gcc-13.5.0
sh           randconfig-2007-20261213    clang-24
sh           randconfig-2007-20261213    gcc-11.5.0
sh           randconfig-2007-20261214    gcc-13.5.0
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2100-20261213    gcc-16.2.0 cocci
sh          randconfig-r2101-20261213    gcc-16.2.0 cocci
sh          randconfig-r2104-20261213    clang-21   cocci
sh          randconfig-r2105-20261214    gcc-9.5.0  cocci
sh          randconfig-r2107-20261213    gcc-11.5.0 cocci
sh          randconfig-r2302-20261213    gcc-15.3.0 sparse
sh          randconfig-r2307-20261213    gcc-9.5.0  sparse
sh          randconfig-r2308-20261213    gcc-14     sparse
sh          randconfig-r2310-20261213    clang-22   sparse
sh          randconfig-r2311-20261213    clang-24   sparse
sh                  rsk7264_defconfig    gcc-16.2.0
sh                  sdk7786_defconfig    clang-24
sh                   se7343_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7721_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh                     sh03_defconfig    gcc-16.2.0
sh                    titan_defconfig    gcc-16.2.0
sh                      ul2_defconfig    clang-24
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261213    clang-20
sparc        randconfig-2000-20261213    gcc-8.5.0
sparc        randconfig-2000-20261214    clang-20
sparc        randconfig-2001-20261213    clang-20
sparc        randconfig-2001-20261213    gcc-11.5.0
sparc        randconfig-2001-20261214    clang-20
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2002-20261213    gcc-8.5.0
sparc        randconfig-2002-20261214    gcc-14
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2003-20261213    gcc-15.3.0
sparc        randconfig-2003-20261214    gcc-14
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc        randconfig-2200-20261214    gcc-12.5.0 smatch
sparc       randconfig-r2100-20261213    clang-24   cocci
sparc       randconfig-r2102-20261213    clang-17   cocci
sparc       randconfig-r2103-20261213    clang-24   cocci
sparc       randconfig-r2109-20261213    gcc-14     cocci
sparc       randconfig-r2110-20261213    clang-24   cocci
sparc       randconfig-r2300-20261213    clang-23   sparse
sparc       randconfig-r2301-20261213    gcc-14.4.0 sparse
sparc       randconfig-r2305-20261213    gcc-15.3.0 sparse
sparc       randconfig-r2308-20261213    gcc-13.5.0 sparse
sparc       randconfig-r2308-20261213    gcc-8.5.0  sparse
sparc       randconfig-r2311-20261213    gcc-16.2.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2000-20261214    clang-20
sparc64      randconfig-2001-20261213    clang-20
sparc64      randconfig-2001-20261213    clang-24
sparc64      randconfig-2001-20261214    clang-20
sparc64      randconfig-2002-20261213    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2002-20261214    gcc-14
sparc64      randconfig-2003-20261213    clang-21
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2003-20261214    gcc-14
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64      randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64     randconfig-r2101-20261213    gcc-14.4.0 cocci
sparc64     randconfig-r2105-20261213    gcc-16.2.0 cocci
sparc64     randconfig-r2107-20261213    gcc-10.5.0 cocci
sparc64     randconfig-r2301-20261213    clang-24   sparse
sparc64     randconfig-r2302-20261213    clang-24   sparse
sparc64     randconfig-r2302-20261213    gcc-14.4.0 sparse
sparc64     randconfig-r2304-20261213    gcc-14.4.0 sparse
um                       alldefconfig    clang-24
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261213    clang-20
um           randconfig-2000-20261213    gcc-12
um           randconfig-2000-20261214    clang-20
um           randconfig-2001-20261213    clang-20
um           randconfig-2001-20261213    clang-24
um           randconfig-2001-20261214    clang-20
um           randconfig-2002-20261213    clang-18
um           randconfig-2002-20261213    gcc-14
um           randconfig-2002-20261214    gcc-14
um           randconfig-2003-20261213    gcc-14
um           randconfig-2003-20261214    gcc-14
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2100-20261213    clang-17   cocci
um          randconfig-r2100-20261213    gcc-8.5.0  cocci
um          randconfig-r2103-20261213    clang-17   cocci
um          randconfig-r2105-20261213    clang-21   cocci
um          randconfig-r2105-20261213    gcc-14.4.0 cocci
um          randconfig-r2109-20261213    clang-19   cocci
um          randconfig-r2300-20261213    gcc-15.3.0 sparse
um          randconfig-r2304-20261213    gcc-14.4.0 sparse
um          randconfig-r2306-20261213    gcc-14     sparse
um          randconfig-r2308-20261214    gcc-16.2.0 sparse
um          randconfig-r2309-20261213    gcc-14     sparse
um          randconfig-r2310-20261213    gcc-12     sparse
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261213    clang-23
x86_64       randconfig-2000-20261214    gcc-14
x86_64       randconfig-2001-20261213    clang-23
x86_64       randconfig-2001-20261214    gcc-14
x86_64       randconfig-2002-20261213    clang-23
x86_64       randconfig-2002-20261213    gcc-14
x86_64       randconfig-2002-20261214    gcc-14
x86_64       randconfig-2003-20261213    clang-23
x86_64       randconfig-2003-20261214    gcc-14
x86_64       randconfig-2004-20261213    clang-23
x86_64       randconfig-2004-20261213    gcc-14
x86_64       randconfig-2004-20261214    gcc-14
x86_64       randconfig-2005-20261213    clang-23
x86_64       randconfig-2005-20261213    gcc-14
x86_64       randconfig-2005-20261214    gcc-14
x86_64       randconfig-2006-20261213    clang-23
x86_64       randconfig-2006-20261213    gcc-14
x86_64       randconfig-2006-20261214    gcc-14
x86_64       randconfig-2007-20261213    gcc-14
x86_64       randconfig-2007-20261214    gcc-14
x86_64       randconfig-2008-20261213    gcc-14
x86_64       randconfig-2008-20261214    gcc-14
x86_64       randconfig-2009-20261213    clang-23
x86_64       randconfig-2009-20261213    gcc-14
x86_64       randconfig-2009-20261214    gcc-14
x86_64       randconfig-2010-20261213    clang-23
x86_64       randconfig-2010-20261213    gcc-14
x86_64       randconfig-2010-20261214    gcc-14
x86_64       randconfig-2011-20261213    gcc-14
x86_64       randconfig-2011-20261214    gcc-14
x86_64       randconfig-2100-20261213    clang-23   cocci
x86_64       randconfig-2100-20261214    clang-23   cocci
x86_64       randconfig-2101-20261213    clang-23   cocci
x86_64       randconfig-2101-20261214    clang-23   cocci
x86_64       randconfig-2102-20261213    clang-23   cocci
x86_64       randconfig-2102-20261214    clang-23   cocci
x86_64       randconfig-2103-20261213    clang-23   cocci
x86_64       randconfig-2103-20261214    clang-23   cocci
x86_64       randconfig-2104-20261213    clang-23   cocci
x86_64       randconfig-2104-20261214    clang-23   cocci
x86_64       randconfig-2105-20261213    clang-23   cocci
x86_64       randconfig-2105-20261214    clang-23   cocci
x86_64       randconfig-2200-20261213    gcc-14     smatch
x86_64       randconfig-2200-20261214    gcc-14     smatch
x86_64       randconfig-2300-20261213    clang-23   sparse
x86_64       randconfig-2300-20261214    clang-23   sparse
x86_64       randconfig-2301-20261213    clang-23   sparse
x86_64       randconfig-2301-20261214    clang-23   sparse
x86_64       randconfig-2302-20261213    clang-23   sparse
x86_64       randconfig-2302-20261214    clang-23   sparse
x86_64      randconfig-r2101-20261213    clang-17   cocci
x86_64      randconfig-r2102-20261213    clang-21   cocci
x86_64      randconfig-r2105-20261213    clang-17   cocci
x86_64      randconfig-r2105-20261213    gcc-14     cocci
x86_64      randconfig-r2106-20261213    gcc-11.5.0 cocci
x86_64      randconfig-r2107-20261213    gcc-8.5.0  cocci
x86_64      randconfig-r2109-20261213    clang-24   cocci
x86_64      randconfig-r2110-20261213    clang-17   cocci
x86_64      randconfig-r2111-20261213    clang-19   cocci
x86_64      randconfig-r2111-20261213    clang-23   cocci
x86_64      randconfig-r2111-20261213    gcc-14     cocci
x86_64      randconfig-r2300-20261213    clang-23   sparse
x86_64      randconfig-r2300-20261213    clang-24   sparse
x86_64      randconfig-r2300-20261213    gcc-14.4.0 sparse
x86_64      randconfig-r2301-20261213    clang-23   sparse
x86_64      randconfig-r2303-20261213    gcc-14.4.0 sparse
x86_64      randconfig-r2304-20261213    clang-23   sparse
x86_64      randconfig-r2307-20261213    gcc-14     sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa          cadence_csp_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261213    gcc-13.5.0
xtensa       randconfig-2000-20261213    gcc-8.5.0
xtensa       randconfig-2000-20261214    gcc-14.4.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2001-20261214    gcc-14.4.0
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2002-20261213    gcc-15.3.0
xtensa       randconfig-2002-20261214    gcc-14
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2003-20261213    gcc-9.5.0
xtensa       randconfig-2003-20261214    gcc-14
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2100-20261213    gcc-16.2.0 cocci
xtensa      randconfig-r2101-20261213    gcc-14.4.0 cocci
xtensa      randconfig-r2102-20261213    gcc-14.4.0 cocci
xtensa      randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2103-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2104-20261213    gcc-13     cocci
xtensa      randconfig-r2104-20261213    gcc-8.5.0  cocci
xtensa      randconfig-r2106-20261213    clang-17   cocci
xtensa      randconfig-r2110-20261213    gcc-13.5.0 cocci
xtensa      randconfig-r2111-20261213    gcc-11.5.0 cocci
xtensa      randconfig-r2308-20261213    clang-22   sparse
xtensa      randconfig-r2309-20261213    gcc-8.5.0  sparse
xtensa                 virt_defconfig    clang-17

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

