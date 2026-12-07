Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EC1606A31F
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 01:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gY21xxW3
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjPC54NRKz2xlh;
	Mon, 07 Dec 2026 12:09:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796605777;
	cv=none; b=Px8NnyaY9/KfURZKizE8b25ofLGdW6z9SSnAJpBVNmzlat3ocTGDgEMn6B30oHMTMU1k1z+oUkjMX6LdVeZL731QuL4ZzoEH1PJ+Rb7Hv/IeT6QbKb7BqV0rUIz2ZRFkp/OvCEF7dKvnWuI0qGCMUCP+D3t5t7WFz8TcL2SBamAyoUM30AUhX5JvXz136TpSIlGQLgeGeHcwCiEsMAdEPCXGEcZNOq07c64d0CXrkkWzoA1NOf2lx5FkUa+1d0cNisvS8pSi8T0dxWXasLDaTZf8wGqpu1RlFh98hSPX5AXR2ojreQ4nJ6dPlJITwq3ZHWL92DBE9lA4H5Pv1iOPFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796605777; c=relaxed/relaxed;
	bh=pL9WNXd3mGVIN9FQz26ZuQP4fvZJSQNnVwFGLFJGVAE=;
	h=Date:From:To:Cc:Subject:Message-ID; b=cxXm1zOumqupTcCMKEK3d66yrIzkGuvfp/0qZiMhofrTmbjuj2Yn9DMFSmCJaF4uw4WtR0JEAhyEqcZuBH0rabofRePgA2adC4qIGmaAgPwE6HDm2NNOP4++L6swTKyYT0Yew7ArZtbDnxE1YzMZOFNBri4fN9we21ivZzpO4WWuhH13/lLFkM4kjAURl7duxAbKAG1oxEOZsvGVYBoSOK629v5YK3z2cKW3ckxHCbqlU6b3RG/lcS8gupLNjUZ+YS0dvVAG9tT4sVDcmx/K/BMCLSSKPClGuN1SHE/Y2nTzY/TLMcJuAvOdeX6E7SI5q5JLBoKiqMOKnzhH/YvIjQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gY21xxW3; dkim-atps=neutral; spf=pass (client-ip=192.198.163.5; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gY21xxW3;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.5; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjPC25QwHz2xSN
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 12:09:33 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796605775; x=1828141775;
  h=date:from:to:cc:subject:message-id;
  bh=C8l+w6ZKhNJ325XHAHG8vpMVZMXvsNl/45NCpEgaaOQ=;
  b=gY21xxW3eqb0LSn/G+YNyey8Dqd0IQos2BdLeBm8TFxjhsJsdXkitxMD
   unihQBeCwtXIQvVKcJZc+V1xVxax4mvfM81ClFC5zkC9RgSaIq2/Iymw+
   sKVcZ4hI4L7kHV0e0iENBY695fhhdyN3gEFiDfbNmuJ6ozVZ9C1i+n8at
   tRfD8qaYg1gp8gfNrk6345AHfgoqwW8gPfh8Pl5grWfhKHqJrucjxOOd2
   n8HyuYm8BygVkJ19rcSyfsqQZFy8Z7Isg3H8EioMbb8YGDTPDwLE3eQph
   AhLodp3+QXbJV2egu4trIhGCJezaWujrUoD322OKqcExqBO3mqDh8ndpV
   w==;
X-CSE-ConnectionGUID: fqzix2+PRdGT8Myo87xOIQ==
X-CSE-MsgGUID: W1815c1ZRWipbwMg7g82kw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="148163"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="148163"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 17:09:31 -0800
X-CSE-ConnectionGUID: qlGA/CkDTNiNAvXpIgFcxw==
X-CSE-MsgGUID: p+ZEuEonQbKYHlYVm5jd0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14559855"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 06 Dec 2026 17:09:29 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaNEN-00000001odl-0d0r;
	Mon, 07 Dec 2026 01:09:27 +0000
Date: Mon, 07 Dec 2026 09:08:35 +0800
From: kernel test robot <lkp@intel.com>
To: Gao Xiang <xiang@kernel.org>
Cc: linux-erofs@lists.ozlabs.org
Subject: [xiang-erofs:dev-test] BUILD SUCCESS
 6a23c95c701cb51f2a0d31636ba0751aa05e4b70
Message-ID: <20261207090835.vHv5p7ez-lkp@intel.com>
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
branch HEAD: 6a23c95c701cb51f2a0d31636ba0751aa05e4b70  erofs: keep the current mount options on remount

elapsed time: 758m

configs tested: 343
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261206    gcc-15.3.0
alpha                 randconfig-2001-20261206    gcc-15.3.0
alpha                 randconfig-2200-20261206    gcc-11.5.0 smatch
alpha                randconfig-r2108-20261206    clang-24   cocci
alpha                randconfig-r2109-20261206    clang-24   cocci
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1000-20261207    gcc-8.5.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-1001-20261207    gcc-8.5.0
arc                   randconfig-2000-20261206    gcc-9.5.0
arc                   randconfig-2001-20261206    gcc-9.5.0
arc                   randconfig-2002-20261206    gcc-9.5.0
arc                   randconfig-2003-20261206    gcc-9.5.0
arc                   randconfig-2004-20261206    gcc-9.5.0
arc                   randconfig-2005-20261206    gcc-9.5.0
arc                   randconfig-2200-20261206    gcc-15.3.0 smatch
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1000-20261207    gcc-8.5.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1001-20261207    gcc-8.5.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1002-20261207    gcc-8.5.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-1003-20261207    gcc-8.5.0
arm                   randconfig-2000-20261206    clang-17
arm                   randconfig-2001-20261206    clang-17
arm                   randconfig-2002-20261206    clang-17
arm                  randconfig-r2309-20261206    gcc-10.5.0 sparse
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261206    gcc-11.5.0
arm64                 randconfig-1000-20261207    gcc-10.5.0
arm64                 randconfig-1001-20261206    gcc-11.5.0
arm64                 randconfig-1001-20261207    gcc-10.5.0
arm64                 randconfig-1002-20261206    gcc-11.5.0
arm64                 randconfig-1002-20261207    gcc-10.5.0
arm64                 randconfig-1003-20261206    gcc-11.5.0
arm64                 randconfig-1003-20261207    gcc-10.5.0
arm64                 randconfig-2000-20261206    clang-17
arm64                 randconfig-2001-20261206    clang-17
arm64                 randconfig-2002-20261206    clang-17
arm64                 randconfig-2200-20261206    clang-24   smatch
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261206    gcc-11.5.0
csky                  randconfig-1000-20261207    gcc-10.5.0
csky                  randconfig-1001-20261206    gcc-11.5.0
csky                  randconfig-1001-20261207    gcc-10.5.0
csky                  randconfig-2000-20261206    clang-17
csky                  randconfig-2001-20261206    clang-17
csky                  randconfig-2200-20261206    gcc-15.3.0 smatch
csky                 randconfig-r2107-20261206    clang-24   cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1000-20261207    gcc-11.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261207    gcc-11.5.0
hexagon               randconfig-2000-20261206    clang-17
hexagon               randconfig-2001-20261206    clang-17
hexagon               randconfig-2200-20261206    clang-17   smatch
hexagon              randconfig-r2105-20261206    clang-24   cocci
hexagon              randconfig-r2307-20261206    gcc-10.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261206    clang-22
i386        buildonly-randconfig-1000-20261207    clang-22
i386        buildonly-randconfig-1001-20261206    clang-22
i386        buildonly-randconfig-1001-20261207    clang-22
i386        buildonly-randconfig-1002-20261206    clang-22
i386        buildonly-randconfig-1002-20261207    clang-22
i386        buildonly-randconfig-1003-20261206    clang-22
i386        buildonly-randconfig-1003-20261207    clang-22
i386        buildonly-randconfig-1004-20261206    clang-22
i386        buildonly-randconfig-1004-20261207    clang-22
i386        buildonly-randconfig-1005-20261206    clang-22
i386        buildonly-randconfig-1005-20261207    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1000-20261207    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1001-20261207    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1002-20261207    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1003-20261207    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1004-20261207    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1005-20261207    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-1006-20261207    gcc-14
i386                  randconfig-2000-20261206    clang-22
i386                  randconfig-2001-20261206    clang-22
i386                  randconfig-2002-20261206    clang-22
i386                  randconfig-2003-20261206    clang-22
i386                  randconfig-2004-20261206    clang-22
i386                  randconfig-2005-20261206    clang-22
i386                  randconfig-2100-20261206    gcc-14     cocci
i386                  randconfig-2101-20261206    gcc-14     cocci
i386                  randconfig-2102-20261206    gcc-14     cocci
i386                  randconfig-2103-20261206    gcc-14     cocci
i386                  randconfig-2104-20261206    gcc-14     cocci
i386                  randconfig-2105-20261206    gcc-14     cocci
i386                  randconfig-2200-20261206    clang-22   smatch
i386                 randconfig-r2100-20261206    clang-24   cocci
i386                 randconfig-r2310-20261206    gcc-10.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1000-20261207    gcc-11.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261207    gcc-11.5.0
loongarch             randconfig-2200-20261206    gcc-16.2.0 smatch
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261206    gcc-15.3.0
m68k                  randconfig-2001-20261206    gcc-15.3.0
m68k                  randconfig-2200-20261206    gcc-10.5.0 smatch
m68k                 randconfig-r2110-20261206    clang-24   cocci
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261206    gcc-15.3.0
microblaze            randconfig-2001-20261206    gcc-15.3.0
microblaze            randconfig-2200-20261206    gcc-15.3.0 smatch
microblaze           randconfig-r2104-20261206    clang-24   cocci
microblaze           randconfig-r2308-20261206    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                       malta_kvm_defconfig    clang-17
mips                       maltaaprp_defconfig    clang-17
mips                  randconfig-2000-20261206    gcc-13.5.0
mips                  randconfig-2001-20261206    gcc-13.5.0
mips                  randconfig-2002-20261206    gcc-13.5.0
mips                  randconfig-2200-20261206    clang-21   smatch
mips                 randconfig-r2311-20261206    gcc-10.5.0 sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1000-20261207    gcc-11.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261207    gcc-11.5.0
nios2                 randconfig-2200-20261206    gcc-11.5.0 smatch
nios2                randconfig-r2111-20261206    clang-24   cocci
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261206    gcc-13.5.0
openrisc              randconfig-2001-20261206    gcc-13.5.0
openrisc              randconfig-2002-20261206    gcc-13.5.0
openrisc              randconfig-2200-20261206    gcc-11.5.0 smatch
parisc                            alldefconfig    clang-17
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    clang-17
parisc                randconfig-1000-20261206    gcc-8.5.0
parisc                randconfig-1000-20261207    clang-24
parisc                randconfig-1001-20261206    gcc-8.5.0
parisc                randconfig-1001-20261207    clang-24
parisc                randconfig-2200-20261206    gcc-9.5.0  smatch
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      asp8347_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    clang-17
powerpc               randconfig-1000-20261206    gcc-8.5.0
powerpc               randconfig-1000-20261207    clang-24
powerpc               randconfig-1001-20261206    gcc-8.5.0
powerpc               randconfig-1001-20261207    clang-24
powerpc               randconfig-2000-20261206    gcc-8.5.0
powerpc               randconfig-2001-20261206    gcc-8.5.0
powerpc               randconfig-2002-20261206    gcc-8.5.0
powerpc               randconfig-2200-20261206    gcc-8.5.0  smatch
powerpc                      skiroot_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261206    gcc-8.5.0
powerpc64             randconfig-1000-20261207    clang-24
powerpc64             randconfig-1001-20261206    gcc-8.5.0
powerpc64             randconfig-1001-20261207    clang-24
powerpc64             randconfig-2000-20261206    gcc-8.5.0
powerpc64             randconfig-2001-20261206    gcc-8.5.0
powerpc64             randconfig-2002-20261206    gcc-8.5.0
powerpc64             randconfig-2200-20261206    clang-24   smatch
powerpc64            randconfig-r2103-20261206    clang-24   cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1000-20261207    gcc-13.5.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261207    gcc-13.5.0
riscv                 randconfig-2000-20261206    clang-24
riscv                 randconfig-2001-20261206    clang-24
riscv                 randconfig-2002-20261206    clang-24
riscv                 randconfig-2003-20261206    clang-24
riscv                 randconfig-2004-20261206    clang-24
riscv                 randconfig-2005-20261206    clang-24
riscv                 randconfig-2200-20261206    gcc-10.5.0 smatch
riscv                randconfig-r2106-20261206    clang-24   cocci
riscv                randconfig-r2108-20261206    gcc-12.5.0 cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1000-20261207    gcc-13.5.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-1001-20261207    gcc-13.5.0
s390                  randconfig-2000-20261206    clang-18
s390                  randconfig-2001-20261206    clang-18
s390                  randconfig-2002-20261206    clang-18
s390                  randconfig-2003-20261206    clang-18
s390                  randconfig-2004-20261206    clang-18
s390                  randconfig-2005-20261206    clang-18
s390                  randconfig-2200-20261206    gcc-14.4.0 smatch
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                           lboxre2_defconfig    gcc-16.2.0
sh                           polaris_defconfig    clang-17
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1000-20261207    gcc-13.5.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-1001-20261207    gcc-13.5.0
sh                    randconfig-2000-20261206    gcc-16.2.0
sh                    randconfig-2001-20261206    gcc-16.2.0
sh                    randconfig-2002-20261206    gcc-16.2.0
sh                    randconfig-2003-20261206    gcc-16.2.0
sh                    randconfig-2004-20261206    gcc-16.2.0
sh                    randconfig-2005-20261206    gcc-16.2.0
sh                    randconfig-2200-20261206    gcc-15.3.0 smatch
sh                            sh2007_defconfig    clang-17
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1000-20261207    clang-17
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-1001-20261207    clang-17
sparc                 randconfig-2000-20261206    gcc-14
sparc                 randconfig-2001-20261206    gcc-14
sparc                 randconfig-2200-20261206    gcc-8.5.0  smatch
sparc                randconfig-r2111-20261206    gcc-12.5.0 cocci
sparc                randconfig-r2306-20261206    gcc-10.5.0 sparse
sparc                        sparc64_defconfig    gcc-16.2.0
sparc64                           alldefconfig    gcc-16.2.0
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1000-20261207    clang-17
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-1001-20261207    clang-17
sparc64               randconfig-2000-20261206    gcc-14
sparc64               randconfig-2001-20261206    gcc-14
sparc64               randconfig-2200-20261206    clang-20   smatch
sparc64              randconfig-r2101-20261206    clang-24   cocci
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1000-20261207    clang-17
um                    randconfig-1001-20261206    clang-17
um                    randconfig-1001-20261207    clang-17
um                    randconfig-2000-20261206    gcc-14
um                    randconfig-2001-20261206    gcc-14
um                    randconfig-2200-20261206    clang-24   smatch
um                   randconfig-r2102-20261206    clang-24   cocci
um                   randconfig-r2107-20261206    gcc-12.5.0 cocci
um                   randconfig-r2110-20261206    gcc-12.5.0 cocci
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261206    gcc-12
x86_64      buildonly-randconfig-1000-20261207    clang-22
x86_64      buildonly-randconfig-1001-20261206    gcc-12
x86_64      buildonly-randconfig-1001-20261207    clang-22
x86_64      buildonly-randconfig-1002-20261206    gcc-12
x86_64      buildonly-randconfig-1002-20261207    clang-22
x86_64      buildonly-randconfig-1003-20261206    gcc-12
x86_64      buildonly-randconfig-1003-20261207    clang-22
x86_64      buildonly-randconfig-1004-20261206    gcc-12
x86_64      buildonly-randconfig-1004-20261207    clang-22
x86_64      buildonly-randconfig-1005-20261206    gcc-12
x86_64      buildonly-randconfig-1005-20261207    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261207    clang-22
x86_64                randconfig-1001-20261207    clang-22
x86_64                randconfig-1002-20261207    clang-22
x86_64                randconfig-1003-20261207    clang-22
x86_64                randconfig-1004-20261207    clang-22
x86_64                randconfig-1005-20261207    clang-22
x86_64                randconfig-2200-20261206    gcc-14     smatch
x86_64               randconfig-r2106-20261206    gcc-12.5.0 cocci
x86_64               randconfig-r2109-20261206    gcc-12.5.0 cocci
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
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1000-20261207    clang-17
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-1001-20261207    clang-17
xtensa                randconfig-2000-20261206    clang-17
xtensa                randconfig-2001-20261206    clang-17
xtensa                randconfig-2200-20261206    gcc-13.5.0 smatch

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

