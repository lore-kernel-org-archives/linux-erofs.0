Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380B6606A31D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 00:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=S1c3Rg88;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=lNG21WHR
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjzl447CCz2y71;
	Tue, 08 Dec 2026 11:05:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=66.159.254.51 arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796688352;
	cv=pass; b=HWOAJZYsB1Cqu0R78tAie/vFNGYqmBVmMDL4vJ7AGZf2+0feBilETTeeKFVhPMy+g4aH1rIFAsUz1FZG8gCKs3di2z1Dzo/iG9u+oC/K+yklT/KH5HxsoYO+SOrRnZsjpnJh6caD26X4xDIcAMLFqGLKeSEByTQ8YclvaRd5eoK8uGehuFqjQrhSeNbDSN5dtVDZmbD+m/CqIHIlPKp8l9jvZVzaWuWDJTqAqrmnmyvr7SooBVVymwEfad8aDRXahOq0zB5bY5jRaCC50OR1d2OU86L1jWaXlseKjh6oGjAfjzizCyjARTyyY09PSkmSYeANV51PoTurSuNX+hF0xg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796688352; c=relaxed/relaxed;
	bh=3w54lGDC8A170N3mtCo/zcMHNMX95YvaJSyTNnUwMGc=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:MIME-Version; b=OmDpiY+knOzXLhk1ru4Ebox9eWuS697Y6ODhfoVEq5hzTiENmpqxmznDicZQscoBJaeP9Jngo+KzErlvOt6fc0m3pmcn70W5uHpb07FNsPyiPwhj1zAUs63MFmuoieHIk3aahEFuQA4su3tacIznPnPdNwexLAkUhX9WlOBFMrszRDky+WTT6HokZM6x9pbPd6+jg3S49mkletKLhVaNVnvjYLDsdI5/V/IptMOFbrD6NKgpoCs4vpU7OdX6YYvnYdZ8AA+bDVD1L0kG2XUvO91JfplwP65ijGLXEGOHDrKbiX5Fubh+rLe6Geu3uLiz/tYaoDcPfmlTX1G4qyZ1/A==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae; dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=S1c3Rg88; dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=lNG21WHR; dkim-atps=neutral; spf=pass (client-ip=66.159.254.51; helo=mx18-00a35602.pphosted.com; envelope-from=cody.wu@mbzuai.ac.ae; receiver=lists.ozlabs.org) smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=S1c3Rg88;
	dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=lNG21WHR;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mbzuai.ac.ae (client-ip=66.159.254.51; helo=mx18-00a35602.pphosted.com; envelope-from=cody.wu@mbzuai.ac.ae; receiver=lists.ozlabs.org)
X-Greylist: delayed 703 seconds by postgrey-1.37 at boromir; Tue, 08 Dec 2026 11:05:50 AEDT
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjzl21gcbz2xqL
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 11:05:49 +1100 (AEDT)
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Mc9oM3976156;
	Tue, 8 Dec 2026 04:05:26 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=sel1; bh=3w54lGDC8A170N3mtCo/zcMHNMX95
	YvaJSyTNnUwMGc=; b=S1c3Rg88kvREEyYCztOpLt9H/2FG0rHrWoLIwIhNrOhPo
	VeAE3jQ9i7VgkrCbdx3+axw5pVutbVX+ET13+J3K7wkknIdW2tr4vTlCcLyEwyTA
	mPId827TRMz4qcgwx0qG9OmPuM/W2YdegyF7LuG9r2rs4CcBMcVDC/XyM9tacL3i
	D77NI0dlRZ/vCIKKffAj3+0X+lxy9ktmq3s6Ad6Xhv3FvYBWYoJ2SXLZu/kHHUqF
	G8O3GASpZeb4HRCKuhNLNnWz4g3TiCwnnfbZR40EAcpOB7Qdu7GGkZtQLjLVJ6Z1
	u8bWXq5JWI2psm2zUX3HCTTm084jZmzH6Uiu8mUjA==
Received: from dxzp273cu001.outbound.protection.outlook.com (mail-uaenorthazon11021082.outbound.protection.outlook.com [40.107.54.82])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4jcsb6hf56-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 04:05:25 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kCkQIIPD5gE+MewqD51ogRKtSF63FEip+9JKeJq1VlJUrnSCXvP7RxvX026DBK3keW1DDCiGscm6kFORek9HXBTbFfAsPNWWUsHIgrfmZpKEWxCvI30T1ynHxttCLlBBbKjebwt996u3cTImBBS+5sDtf87MmO/WoVijW3cUaq1SeKCvY210WcopCZqaNcYKLUxspVIY5wYSbCPByMt9dJfDvmj7r0XLptU+BR/m9lD24gWKRv02gyGb7Yh7tSpZoG7jQFrGDC1d2f35BObque0rMt1sQvkPh+C7/FmkxezTPz35gYBaL+X2LvgYZPkUvh8km2oUpLbZvla8Lpfxcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3w54lGDC8A170N3mtCo/zcMHNMX95YvaJSyTNnUwMGc=;
 b=K6EZK5SgPPmvRb4sCJ280HKXqXBAWbARDTKGYITpN4C2KmMcXySfm3jIprE/mkCQc9Hkqscw2alMPUxS0DoBLVTKBUkcqF5YQScpdm3JuWdxqF6XupGEDdk1zbNxAPnJV60FXAUz6dQ8vZn6HFQyfEmVhqABTJvBenbFTm8UaxeSVkBIRLHdZAcwn+Cx9NhpWfJGzM8LL/50u9f8w7LNvrx53P2n2tUtAx/ZwDrkiC7Rc06qxSxsSY5PMMZWxrahV2B4QyVnFFLlicmzpyXI774GDIpFDzkLpIl9t+AGsamNCO5lXiENCbkJEK81ueRmhCbgg+o3Xu+B4PKtohCWew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3w54lGDC8A170N3mtCo/zcMHNMX95YvaJSyTNnUwMGc=;
 b=lNG21WHRvM/eZsINsEOU21AuejKbmnv81o3WwgoDHVV7Ji06KKOwpkKUu62nFl3uDtHjSZNmckCcY4HWnk7+gM21K3wiw7vxlC4QAoV1TJ1+fJ7hK0PljD9gG7wTs0wOZuleuiQ459TIEdi3Mw78FE9fo/OfbG4P9eurskU7PG0=
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM (2603:1086:300:c1::5) by
 AU1P273MB2309.AREP273.PROD.OUTLOOK.COM (2603:1086:200:74::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 00:05:22 +0000
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815]) by DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:05:22 +0000
From: Cody Wu <Cody.Wu@mbzuai.ac.ae>
To: Andrew Morton <akpm@linux-foundation.org>
CC: Gao Xiang <xiang@kernel.org>,
        "linux-erofs@lists.ozlabs.org"
	<linux-erofs@lists.ozlabs.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        Greg <gregkh@linuxfoundation.org>
Subject: [PATCH 0/3] lib/zlib_inflate: sync inflate_fast() with zlib's faster
 loops
Thread-Topic: [PATCH 0/3] lib/zlib_inflate: sync inflate_fast() with zlib's
 faster loops
Thread-Index: AQHdhqYjjlUkxaY4OU2Xq4Jh/1ygerdSQZ5z
Date: Tue, 8 Dec 2026 00:05:22 +0000
Message-ID:
 <DX6P273MB2314FF6A0764F103F2953D86C9562@DX6P273MB2314.AREP273.PROD.OUTLOOK.COM>
References: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
In-Reply-To: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX6P273MB2314:EE_|AU1P273MB2309:EE_
x-ms-office365-filtering-correlation-id: 7d9533f8-ce64-49ce-72a5-08df54bef41d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|786006|366016|376014|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|260925021311599003|260925022911599003|260925021911599003|261026135527099003|261022113327099003|261022105027099003|261022075727099003|261026130827099003|261026121527099003|261026140227099003|261022115727099003|261028144727099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261021135927099003|261009223027099003|11063799006|5023799004|13003099007|8096899003|3023799007|4133799003;
x-microsoft-antispam-message-info:
 Zswh9+rbTmBBCmS4OYPCf8Q4TorRtSCkRUrJyZrKDlGT4Xi0+vPF6Jcty7gBrmvALjpK30HJghi2oln9plJvsQhTI17DjWvCdYdvIl2LpAeRJgfMN0sduCXHhK0g4oWSDCc0I+m1IttNmll+CgobrVELgCtYkIxHWxOXWJwibC5v8EImfbRrFRvuMEwx31vGIZtWiWbG3tVBtqphMBcrXc9PkL13jXMoNDE+qlfab1okaoS7kvuVrU1n+3/n87ZA/fwqC2g6U5ppuh0fZmwF6b4VPf2xhCYXgpTivTLQKX0MIyVEZgQ9jEmzuEmy1GoXISnSe9fJOhUPQ3R6+iw83wR5m5FscmeIenDdVrd6IqMuI0HB0zWr93aU89I1okYiFri5XY5JixbjKK4m8HnBfDuAT6J76IoxISV+fSb46SAQC6V+Ow+OPkgwP407eiZl5ZWCPtFWZX0SWYO413jop+/3iNcEuHMW/0Dk4Ut2p5yM8oiWFfbQ7LioP2nhCxvaTM8e7cfaARZXI8WfO3WtWHUUnPnsqVBUOxWM7AmGRMDvmlw2+7J3MWD5t9Jl4yLIBhQtGmk0q30cYwqyevj/2AFS9hUaTctzCC5Brl5qVSPgddGq6mN6uYiczr0+vZqZLKf2SPsz4WAu7TD+ijyydll2LHam5LrQji7Z9STCKL0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX6P273MB2314.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(786006)(366016)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026135527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261026130827099003)(261026121527099003)(261026140227099003)(261022115727099003)(261028144727099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261009223027099003)(11063799006)(5023799004)(13003099007)(8096899003)(3023799007)(4133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?NEgLQsx8aWpj3j9O/VPypEUAu+nIU+b/b959RWJD6gjl2HaPBVudtf/z7bUf?=
 =?us-ascii?Q?u3vtweI4c9vm+mr22NXBWVhJGmNUqQ/r+BxzGGv8ySd50NLoyDxvy/SS7GDV?=
 =?us-ascii?Q?uKmHnqWu7NYg2N9Z4oWO/wzh2y89ZIcO5WuoTJNayf/NeLb7nXWVea49cJuT?=
 =?us-ascii?Q?MVwFoXSvXOZWzuVuEWRpKP/i0iOAqWpv8c9h2nX/bPsmc7pJMnJD+NKltzpN?=
 =?us-ascii?Q?4ywywA7sGcclvAik61E87Rd9cAEU/WXal8u0hzbZBz178Tl+p+MuCHDhP9qa?=
 =?us-ascii?Q?NzwjgUMsXekubY7RfksggqdhzHYOa6WFx/IwPlDrY837KLRvM9v0nzityIZs?=
 =?us-ascii?Q?CxB/TYwf8NaXdu62IakPZgTH+rLtYxUvcqAbKLCbuH8de8PAOK9952OO1PGp?=
 =?us-ascii?Q?bXEIHXz2LK1XP5db6vy2rRC2Df6uAj4jkhRo9Z7owtWE/TtA2lP9N6eSKr/+?=
 =?us-ascii?Q?p63uo68bDpWPcv4puh+143txKzKIgGtaJ7bKg9Vsyg4c2iWLdw0S1H8td/89?=
 =?us-ascii?Q?OugcUZJUXzB+RpA9BjfACttUTKaaqevw9rJAMDZF1W6ScDBkp1Fq2GqO7eHi?=
 =?us-ascii?Q?5y+96eNOos9jwenck4IGTj6rW4gZupGUnoDug2mR2Z8TzjII41/YSGic42M5?=
 =?us-ascii?Q?V8dxV7+NJt4mWRrqG4DlwF78Bahl0KOdSiPHXlQclL8Lzkna4d/SusT7fZsE?=
 =?us-ascii?Q?T0GTXYstmcwVNBpi4nBt6B9HmNzHp0UqC+s09XPA+I82JapR8ASr7J4DKWE6?=
 =?us-ascii?Q?1ZQ3EvikS+gqFmqTbLC8d2YxbuQQ1AgAGDcAR87O/EnXZvJhR0Mo25LRT7wm?=
 =?us-ascii?Q?pwyV0ahlUKekb85/umfMCSy8KDkMQVzI1L5f3xlbYmFMFakCCmZIqbOcgIno?=
 =?us-ascii?Q?XZ3DEwDE0mOYOYG4BSPK9uNhBoTmV4ZceG/75EsJanHl2J8cowDw5fk062sK?=
 =?us-ascii?Q?ihqfjpJdl/oXj3svgTjP7WVLNVEtwkZnrjDT7/JLo5JX70vU98DVmSE+/FG5?=
 =?us-ascii?Q?JDARRplFRWbQuk2lE50Sp7Sz4Wqe2+RXb4CyJsxn6O+LhN/RJYGUYMukAeI0?=
 =?us-ascii?Q?DlDkJYCypxsIEsOnrvnZxGAFeBuY/uVWJx+yUCJrNB7BNp9cHRCfP3J3nIVw?=
 =?us-ascii?Q?iOHGy7H2p02PWVSOsblIvVDZXv1t2VnAb8aICRXlfkhgUbfxY5ogrL2RkbSa?=
 =?us-ascii?Q?qaRFry/H0G+tDThiviMZ0jaqqxhGOT6iKS34QdpJ9DL2+G16IpwY8BhKJHGt?=
 =?us-ascii?Q?ap7Q0KlO6X7BF5usbtDFFWPA7VuxVkKLdBq1pDUjlGiEawRrWn3x1+7Fq/pQ?=
 =?us-ascii?Q?SCWbFRZNqjo+nsQbqxEEIuRRKZmVWlv+QZEbu50Sbw9Bf+23Kexp8dFgD/Bq?=
 =?us-ascii?Q?BsDlMVrtCXqBCSjpjpgMbaJSkp8amHytY/KJiUFR5OJ9E2DkKJN8i852tn+o?=
 =?us-ascii?Q?9PnAsbJ/WPKII/icUvQ/ynao19adsNDcXeMLtBZmZQ0fSThjFhPJSXBw51SN?=
 =?us-ascii?Q?Ehv7VglbunXS+vmOGzFRTS2RfnC7lHLrY+nobiBQ1SpdnXqBnU02ADAp/kzx?=
 =?us-ascii?Q?6csETrx0m3CGszkbwTYLLOZ6hgBZJq1+vn6r/R0otwWAwnFyQKiGFqtyNRcZ?=
 =?us-ascii?Q?eNXoCmpcyU0PdsAXgR19C68TZYfXwuT9nUtt0c++lXEJBvd4aG9oTjwtO1O+?=
 =?us-ascii?Q?s4zq6AUcQQSAbeEeiYefoEFuJPCWHW1lUUC+X3nF5uFQ8aZ225sq3gcn8KID?=
 =?us-ascii?Q?3OgU37YJew=3D=3D?=
Content-Type: multipart/alternative;
	boundary="_000_DX6P273MB2314FF6A0764F103F2953D86C9562DX6P273MB2314AREP_"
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
X-Exchange-RoutingPolicyChecked:
	TxO4Uoqz+1fsZL0356U/wE2p7MGN6Iq3H4tVGoiC1CqzwNoWcbMbGq5kwQHb1MQs7HGzlQRiYJpOaiGf78LjXL23H5CkXYX0m2+JFxAXEhfbFR0PP737yKr5lK6KfPnfDpk4Tr8rleazcOugF4FrGCVpf4y+p60QMYamaG5w4fpfVhPNJDe5lKEQwvzfE48Y+/NZWpE9QTnypULRz/LeF6wl7x/jCzqssnuD1Q7iciYujvax9jN9RuWd8GzTOIfj5i/VQqoNnpjcJZTxCqoPdor3v+MuKjbLt1pp93X5hSKtusrYyGeI21B7QIkJF+IwANxH3UpN/d6d4+FKWD32VA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	PKtcDdQ7FO1RC8xcVkDGJraA1BhO+OFzdIiTCCx4B4Y1Q3ZnCoX1jgRpDMUY/6elSrYpjiI3v6zvRj7ZnjgOgO9Nn/ZB026s+hXSoDlUJiGV7qWaw2QZMAj7DnHm402a34KGEj8+SB/N57ytkP4MiG3lUdu3gBSin5BYOD/szlIkLfFK65azZFQknt5ptFXvbBY+D3lW9MKv6JF0WSpuiXR60XXvFJpK7Z98u79yFpagF0cImjL72tHmcZyXVrxlgbKTKZhQBrc/RH7vRNJ+NB+L00pJDCxIOjniqBb7pWe8ZIMgbL//8I1Zagi6hJ0+yEdTztNtRhRv5VoRy6hYqqpP8XIJN9BPaM2VWc2TBugGI+Vbj5b1aBcKPFV7LD7hrluYGo2CuKeEXEMjanHNhW1oVqqpRT+cFZWZVbXBc8m+YYZjDNRc3P15AB49/mvA9VBOb35Gvvg2WD5BUzj3wkbJrKFGS414UPXPCjpwI/GAZUaNNESeeVyFciJLl4UIjlyvqyk1IeVx4m2kXojt3x3FoWZfI0pOgBfIKogiOH/ZxkPyJhGFlg6sjUcm8+262nO+Ocl6ix1bBl/crczuKO0N+a1raLoCphnB2UHsV/EOdaTMqSDqPRTsua0Q9nIP
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 7d9533f8-ce64-49ce-72a5-08df54bef41d
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 00:05:22.4888
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: d10mWEg6sf0H6QrNn8H/cRl76NhcJ6FG2j505X0MM3T4O11443yT7Lt0EhnEv98UahpI+6MDvPzCCGldp0qUdw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AU1P273MB2309
X-Authority-Analysis: v=2.4 cv=D8HSufRj c=1 sm=1 tr=0 ts=6b1749c5 cx=c_pps
 a=+z0yL4hXxKFNhFaVk6kaIQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22 a=UqCG9HQmAAAA:8
 a=NEAV23lmAAAA:8 a=Z4Rwk6OoAAAA:8 a=VwQbUJbxAAAA:8 a=voM4FWlXAAAA:8
 a=ClsuWyggrt8KM-vzvCkA:9 a=CjuIK1q_8ugA:10 a=NKmnialOfEdnW1dl:21
 a=frz4AuCg-hUA:10 a=_W_S_7VecoQA:10 a=HkZW87K1Qel5hWWM3VKY:22
 a=IC2XNlieTeVoXbcui8wp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX6mpNsFvT7BMR
 VsBkGsjsXZbo2LwE/2vw5m1pMQHi+Ep1Hf7yMrB/ydnz4J8jAtw5roHFMaFbxxYkhqnHjJoZizc
 HfP7VC2EahTx5Fu77vUgnjUuZsxyIFDy6FZN22aGeSpos7m1PIZJjA3UX15K2qNC4N38QkmL8Nz
 nkXMxGroJBgdRgQrjqSdzqCKZNkmBmz2uTHEBrLjCZXTCcb7fbQrB+C/756E09sONmfHIpqLDJc
 X8X/BkFmqqCzl4dN5eyPaiPmUj9ZSGq7cP+tLwA6ZHJIBA1GN5PpwMEBUQacZb0pTV3bxANxf8Q
 BLZYzPTQvSwR+ezpL6PzX2MZesUAjRFv7jqy2sL+8R2SMIj+Gc2vRorNwx0cSBEKD61Nktsp2oX
 FF1RRHIWm3rljT0FLehIXlCUrfUs8uXez637h1R5l5NTxRJDqZxU7TrZUDPgoBeWm+hW5dNxxkS
 OKcpn3jbmDpEuD4lC0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX0pE/fmg1lVWV
 5w5Htg0p5ZI9nKvd61be6KSRpXru42+6XpP2hv4EiWaKVBNasSLJfm9yLJMpF8ehNbWZfeMOr9b
 1/qgVD5stdHq++TE2Mn5h+gKxC7GHE0=
X-Proofpoint-ORIG-GUID: HmvazNM9rGl2E1UqEUgRJCook9aB6gKZ
X-Proofpoint-GUID: HmvazNM9rGl2E1UqEUgRJCook9aB6gKZ
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11989
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	HTTPS_HTTP_MISMATCH,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_DX6P273MB2314FF6A0764F103F2953D86C9562DX6P273MB2314AREP_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Adding Greg.

I missed his series of Dec 3 ("lib/zlib: start to bring
the in-kernel version in sync with upstream"), which lists him for
lib/zlib_inflate/, so this should have gone to him as well.



Greg, these patches touch only lib/zlib_inflate/, so they don't conflict
with your deflate updates.  They take zlib's inflate_fast() changes from
its development branch (since November, not yet in a zlib release), so
they will conflict with a release-by-release update of inflate.  I can
rebase them on top of your inflate updates when those land, or you can
take them first, whichever is easier for you.



Cody

________________________________
From: Cody Wu <Cody.Wu@mbzuai.ac.ae>
Sent: Monday, December 7, 2026 3:52 PM
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Gao Xiang <xiang@kernel.org>; linux-erofs@lists.ozlabs.org <linux-erofs=
@lists.ozlabs.org>; linux-kernel@vger.kernel.org <linux-kernel@vger.kernel.=
org>; Cody Wu <Cody.Wu@mbzuai.ac.ae>
Subject: [PATCH 0/3] lib/zlib_inflate: sync inflate_fast() with zlib's fast=
er loops

zlib's development branch has had faster raw inflate since November:
root tables of 10 and 8 bits for dynamic blocks, and where unaligned loads
are fast, a first loop in inflate_fast() with a 64-bit bit buffer on 64-bit
machines, or a 32-bit one on 32-bit machines, that copies matches eight or
sixteen bytes at a time.  This series brings those changes to
lib/zlib_inflate, one upstream change per patch.  It speeds up the kernel's
raw inflate users, such as EROFS, btrfs and squashfs, and the pre-boot
decompressors of gzip-compressed kernels.  The workspace size does not
change.

Speed of the whole series in MB/s, before -> after: lib/zlib_inflate built
in user space with the kernel's flags, one core of an AMD EPYC 9334, raw
deflate made by zlib at level 6 from the Silesia corpus:

                      whole stream  16K in/64K out  4K in/4K out
  x86-64, GCC 14.2     486 -> 800     453 -> 704     404 -> 549
  x86-64, clang 20     476 -> 806     444 -> 707     394 -> 543
  i386, GCC 11.4       393 -> 618     371 -> 538     335 -> 404
  i386, clang 20       463 -> 720     432 -> 602     382 -> 424

EROFS on x86-64 user-mode Linux, reading the Silesia files with a cold
page cache, in MB/s (best of 10 to 15 passes):

                                         before  patch 1  series
  mkfs.erofs -zdeflate                     243      250     304
  mkfs.erofs -zdeflate,level=3D9 -C65536     342      356     465

Each patch gives its own numbers and tests.  Every call returns what it
returned before, with the same output, the same input and output consumed
and the same message, for valid and damaged streams alike; this was tested
in lockstep with the unpatched code under ASan and UBSan as x86-64 and
32-bit x86 code, and under qemu-user on arm64, ppc64le, s390x (big-endian)
and 32-bit ARM.

Gao Xiang offered to test this for EROFS.  An earlier version of patches
1 and 2 together, sent to him in November, also ran natively on arm64
(Apple M5 Pro, Apple clang 21, -mgeneral-regs-only): +50% to +75% for
whole streams, +36% to +54% in 16K/64K pieces and +10% to +19% in 4K
pieces.  Not tested: a booted arm64 or 32-bit kernel, and the 32-bit
powerpc boot wrapper, which the 32-bit loop now reaches but which I could
not build.

The patches, the tests and the measurements were made with the help of an
AI coding assistant (Claude Opus 5.5).

zlib commits:
https://are01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgithub.=
com%2Fmadler%2Fzlib%2Fcommit%2F22c0866f265d5a20a4d7a30cf4fbe9a49448afe3&dat=
a=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6ec05f08df54bd456a%7Cc=
93272d31b074b3da3b619b34a973915%7C0%7C0%7C639322844024623856%7CUnknown%7CTW=
FpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOI=
joiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3Db1tOT5R22qFAZAn406XAH3i9hb=
ObUkjNBvOZYuNbgZM%3D&reserved=3D0<https://github.com/madler/zlib/commit/22c=
0866f265d5a20a4d7a30cf4fbe9a49448afe3>
https://are01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgithub.=
com%2Fmadler%2Fzlib%2Fcommit%2Ffc3dc8a7c0cba1550bfeb4b815cac87c8f6fe70a&dat=
a=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6ec05f08df54bd456a%7Cc=
93272d31b074b3da3b619b34a973915%7C0%7C0%7C639322844024645485%7CUnknown%7CTW=
FpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOI=
joiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DaDimu7OYa0aFW%2BwD0Uceg0pz=
pjjk6hOxIvTBXwNgblU%3D&reserved=3D0<https://github.com/madler/zlib/commit/f=
c3dc8a7c0cba1550bfeb4b815cac87c8f6fe70a>
https://are01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgithub.=
com%2Fmadler%2Fzlib%2Fcommit%2Ffd3c7155de0e7cae0f129e2fc2fa4d2df07f170d&dat=
a=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6ec05f08df54bd456a%7Cc=
93272d31b074b3da3b619b34a973915%7C0%7C0%7C639322844024664887%7CUnknown%7CTW=
FpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOI=
joiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DMFCtDm47ehawgXY55LFI2%2F6S=
Xb0nv0crwDaFUEWWGhg%3D&reserved=3D0<https://github.com/madler/zlib/commit/f=
d3c7155de0e7cae0f129e2fc2fa4d2df07f170d>
https://are01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgithub.=
com%2Fmadler%2Fzlib%2Fcommit%2F16697f8310ef64707ff25a9c90754ab79431fc6a&dat=
a=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6ec05f08df54bd456a%7Cc=
93272d31b074b3da3b619b34a973915%7C0%7C0%7C639322844024676662%7CUnknown%7CTW=
FpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOI=
joiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DegMPvcL%2FV2G25huTcRmLQZps=
gSh0a8GgfY23hKbhCjo%3D&reserved=3D0<https://github.com/madler/zlib/commit/1=
6697f8310ef64707ff25a9c90754ab79431fc6a>
https://are01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Fgithub.=
com%2Fmadler%2Fzlib%2Fcommit%2F3491b75ad347a8560027750e25b1fb0c9e3e5d0c&dat=
a=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6ec05f08df54bd456a%7Cc=
93272d31b074b3da3b619b34a973915%7C0%7C0%7C639322844024687747%7CUnknown%7CTW=
FpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOI=
joiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DoGNLB%2BlZIinXOrRc1Obtg3r%=
2BToMyCuRkGDyym252lT8%3D&reserved=3D0<https://github.com/madler/zlib/commit=
/3491b75ad347a8560027750e25b1fb0c9e3e5d0c>

Cody Wu (3):
  lib/zlib_inflate: use root tables of 10 and 8 bits for dynamic blocks
  lib/zlib_inflate: speed up inflate_fast() on 64-bit machines
  lib/zlib_inflate: speed up inflate_fast() on 32-bit machines

 lib/zlib_inflate/inffast.c  | 438 ++++++++++++++++++++++++++++++++++++
 lib/zlib_inflate/inffast.h  |  14 ++
 lib/zlib_inflate/inflate.c  |   4 +-
 lib/zlib_inflate/inftrees.h |  16 +-
 4 files changed, 465 insertions(+), 7 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--
2.52.0.windows.1


--_000_DX6P273MB2314FF6A0764F103F2953D86C9562DX6P273MB2314AREP_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<pre class=3D"elementToProof" style=3D"margin: 0px; padding: 8px; border-ra=
dius: 4px; max-width: 100%;"><div class=3D"elementToProof" style=3D"text-al=
ign: left; text-indent: 0px; white-space: normal; font-family: Aptos, Aptos=
_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-si=
ze: 12pt; color: rgb(0, 0, 0);"><code>Adding Greg.</code></div><div class=
=3D"elementToProof" style=3D"text-align: left; text-indent: 0px; white-spac=
e: normal; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Cal=
ibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);"><br></d=
iv><div class=3D"elementToProof" style=3D"text-align: left; text-indent: 0p=
x; white-space: normal; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFon=
tService, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0,=
 0);"><code>I missed his series of Dec 3 (&quot;lib/zlib: start to bring=0A=
the in-kernel version in sync with upstream&quot;), which lists him for=0A=
lib/zlib_inflate/, so this should have gone to him as well.=0A=
</code></div><div class=3D"elementToProof" style=3D"text-align: left; text-=
indent: 0px; white-space: normal; font-family: Aptos, Aptos_EmbeddedFont, A=
ptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; color:=
 rgb(0, 0, 0);"><br></div><div class=3D"elementToProof" style=3D"text-align=
: left; text-indent: 0px; white-space: normal; font-family: Aptos, Aptos_Em=
beddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size:=
 12pt; color: rgb(0, 0, 0);"><code>=0A=
Greg, these patches touch only lib/zlib_inflate/, so they don't conflict=0A=
with your deflate updates.  They take zlib's inflate_fast() changes from=0A=
its development branch (since November, not yet in a zlib release), so=0A=
they will conflict with a release-by-release update of inflate.  I can=0A=
rebase them on top of your inflate updates when those land, or you can=0A=
take them first, whichever is easier for you.=0A=
</code></div><div class=3D"elementToProof" style=3D"text-align: left; text-=
indent: 0px; white-space: normal; font-family: Aptos, Aptos_EmbeddedFont, A=
ptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; color:=
 rgb(0, 0, 0);"><br></div><div class=3D"elementToProof" style=3D"text-align=
: left; text-indent: 0px; white-space: normal; font-family: Aptos, Aptos_Em=
beddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size:=
 12pt; color: rgb(0, 0, 0);"><code>=0A=
Cody</code></div></pre>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div id=3D"appendonsend"></div>
<hr style=3D"display:inline-block;width:98%" tabindex=3D"-1">
<div id=3D"divRplyFwdMsg" dir=3D"ltr"><font face=3D"Calibri, sans-serif" st=
yle=3D"font-size:11pt" color=3D"#000000"><b>From:</b> Cody Wu &lt;Cody.Wu@m=
bzuai.ac.ae&gt;<br>
<b>Sent:</b> Monday, December 7, 2026 3:52 PM<br>
<b>To:</b> Andrew Morton &lt;akpm@linux-foundation.org&gt;<br>
<b>Cc:</b> Gao Xiang &lt;xiang@kernel.org&gt;; linux-erofs@lists.ozlabs.org=
 &lt;linux-erofs@lists.ozlabs.org&gt;; linux-kernel@vger.kernel.org &lt;lin=
ux-kernel@vger.kernel.org&gt;; Cody Wu &lt;Cody.Wu@mbzuai.ac.ae&gt;<br>
<b>Subject:</b> [PATCH 0/3] lib/zlib_inflate: sync inflate_fast() with zlib=
's faster loops</font>
<div>&nbsp;</div>
</div>
<div class=3D"BodyFragment"><font size=3D"2"><span style=3D"font-size:11pt;=
">
<div class=3D"PlainText">zlib's development branch has had faster raw infla=
te since November:<br>
root tables of 10 and 8 bits for dynamic blocks, and where unaligned loads<=
br>
are fast, a first loop in inflate_fast() with a 64-bit bit buffer on 64-bit=
<br>
machines, or a 32-bit one on 32-bit machines, that copies matches eight or<=
br>
sixteen bytes at a time.&nbsp; This series brings those changes to<br>
lib/zlib_inflate, one upstream change per patch.&nbsp; It speeds up the ker=
nel's<br>
raw inflate users, such as EROFS, btrfs and squashfs, and the pre-boot<br>
decompressors of gzip-compressed kernels.&nbsp; The workspace size does not=
<br>
change.<br>
<br>
Speed of the whole series in MB/s, before -&gt; after: lib/zlib_inflate bui=
lt<br>
in user space with the kernel's flags, one core of an AMD EPYC 9334, raw<br=
>
deflate made by zlib at level 6 from the Silesia corpus:<br>
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; whole stream&nbsp; 16K =
in/64K out&nbsp; 4K in/4K out<br>
&nbsp; x86-64, GCC 14.2&nbsp;&nbsp;&nbsp;&nbsp; 486 -&gt; 800&nbsp;&nbsp;&n=
bsp;&nbsp; 453 -&gt; 704&nbsp;&nbsp;&nbsp;&nbsp; 404 -&gt; 549<br>
&nbsp; x86-64, clang 20&nbsp;&nbsp;&nbsp;&nbsp; 476 -&gt; 806&nbsp;&nbsp;&n=
bsp;&nbsp; 444 -&gt; 707&nbsp;&nbsp;&nbsp;&nbsp; 394 -&gt; 543<br>
&nbsp; i386, GCC 11.4&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 393 -&gt; 618&nbs=
p;&nbsp;&nbsp;&nbsp; 371 -&gt; 538&nbsp;&nbsp;&nbsp;&nbsp; 335 -&gt; 404<br=
>
&nbsp; i386, clang 20&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 463 -&gt; 720&nbs=
p;&nbsp;&nbsp;&nbsp; 432 -&gt; 602&nbsp;&nbsp;&nbsp;&nbsp; 382 -&gt; 424<br=
>
<br>
EROFS on x86-64 user-mode Linux, reading the Silesia files with a cold<br>
page cache, in MB/s (best of 10 to 15 passes):<br>
<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp; before&nbsp; patch 1&nbsp; series<br>
&nbsp; mkfs.erofs -zdeflate&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 24=
3&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 250&nbsp;&nbsp;&nbsp;&nbsp; 304<br>
&nbsp; mkfs.erofs -zdeflate,level=3D9 -C65536&nbsp;&nbsp;&nbsp;&nbsp; 342&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; 356&nbsp;&nbsp;&nbsp;&nbsp; 465<br>
<br>
Each patch gives its own numbers and tests.&nbsp; Every call returns what i=
t<br>
returned before, with the same output, the same input and output consumed<b=
r>
and the same message, for valid and damaged streams alike; this was tested<=
br>
in lockstep with the unpatched code under ASan and UBSan as x86-64 and<br>
32-bit x86 code, and under qemu-user on arm64, ppc64le, s390x (big-endian)<=
br>
and 32-bit ARM.<br>
<br>
Gao Xiang offered to test this for EROFS.&nbsp; An earlier version of patch=
es<br>
1 and 2 together, sent to him in November, also ran natively on arm64<br>
(Apple M5 Pro, Apple clang 21, -mgeneral-regs-only): +50% to +75% for<br>
whole streams, +36% to +54% in 16K/64K pieces and +10% to +19% in 4K<br>
pieces.&nbsp; Not tested: a booted arm64 or 32-bit kernel, and the 32-bit<b=
r>
powerpc boot wrapper, which the 32-bit loop now reaches but which I could<b=
r>
not build.<br>
<br>
The patches, the tests and the measurements were made with the help of an<b=
r>
AI coding assistant (Claude Opus 5.5).<br>
<br>
zlib commits:<br>
<a href=3D"https://github.com/madler/zlib/commit/22c0866f265d5a20a4d7a30cf4=
fbe9a49448afe3">https://are01.safelinks.protection.outlook.com/?url=3Dhttps=
%3A%2F%2Fgithub.com%2Fmadler%2Fzlib%2Fcommit%2F22c0866f265d5a20a4d7a30cf4fb=
e9a49448afe3&amp;data=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6e=
c05f08df54bd456a%7Cc93272d31b074b3da3b619b34a973915%7C0%7C0%7C6393228440246=
23856%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsI=
lAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3Db1=
tOT5R22qFAZAn406XAH3i9hbObUkjNBvOZYuNbgZM%3D&amp;reserved=3D0</a><br>
<a href=3D"https://github.com/madler/zlib/commit/fc3dc8a7c0cba1550bfeb4b815=
cac87c8f6fe70a">https://are01.safelinks.protection.outlook.com/?url=3Dhttps=
%3A%2F%2Fgithub.com%2Fmadler%2Fzlib%2Fcommit%2Ffc3dc8a7c0cba1550bfeb4b815ca=
c87c8f6fe70a&amp;data=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6e=
c05f08df54bd456a%7Cc93272d31b074b3da3b619b34a973915%7C0%7C0%7C6393228440246=
45485%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsI=
lAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DaD=
imu7OYa0aFW%2BwD0Uceg0pzpjjk6hOxIvTBXwNgblU%3D&amp;reserved=3D0</a><br>
<a href=3D"https://github.com/madler/zlib/commit/fd3c7155de0e7cae0f129e2fc2=
fa4d2df07f170d">https://are01.safelinks.protection.outlook.com/?url=3Dhttps=
%3A%2F%2Fgithub.com%2Fmadler%2Fzlib%2Fcommit%2Ffd3c7155de0e7cae0f129e2fc2fa=
4d2df07f170d&amp;data=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6e=
c05f08df54bd456a%7Cc93272d31b074b3da3b619b34a973915%7C0%7C0%7C6393228440246=
64887%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsI=
lAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DMF=
CtDm47ehawgXY55LFI2%2F6SXb0nv0crwDaFUEWWGhg%3D&amp;reserved=3D0</a><br>
<a href=3D"https://github.com/madler/zlib/commit/16697f8310ef64707ff25a9c90=
754ab79431fc6a">https://are01.safelinks.protection.outlook.com/?url=3Dhttps=
%3A%2F%2Fgithub.com%2Fmadler%2Fzlib%2Fcommit%2F16697f8310ef64707ff25a9c9075=
4ab79431fc6a&amp;data=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6e=
c05f08df54bd456a%7Cc93272d31b074b3da3b619b34a973915%7C0%7C0%7C6393228440246=
76662%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsI=
lAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3Deg=
MPvcL%2FV2G25huTcRmLQZpsgSh0a8GgfY23hKbhCjo%3D&amp;reserved=3D0</a><br>
<a href=3D"https://github.com/madler/zlib/commit/3491b75ad347a8560027750e25=
b1fb0c9e3e5d0c">https://are01.safelinks.protection.outlook.com/?url=3Dhttps=
%3A%2F%2Fgithub.com%2Fmadler%2Fzlib%2Fcommit%2F3491b75ad347a8560027750e25b1=
fb0c9e3e5d0c&amp;data=3D05%7C02%7Ccody.wu%40mbzuai.ac.ae%7C6ee0004879d44a6e=
c05f08df54bd456a%7Cc93272d31b074b3da3b619b34a973915%7C0%7C0%7C6393228440246=
87747%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsI=
lAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DoG=
NLB%2BlZIinXOrRc1Obtg3r%2BToMyCuRkGDyym252lT8%3D&amp;reserved=3D0</a><br>
<br>
Cody Wu (3):<br>
&nbsp; lib/zlib_inflate: use root tables of 10 and 8 bits for dynamic block=
s<br>
&nbsp; lib/zlib_inflate: speed up inflate_fast() on 64-bit machines<br>
&nbsp; lib/zlib_inflate: speed up inflate_fast() on 32-bit machines<br>
<br>
&nbsp;lib/zlib_inflate/inffast.c&nbsp; | 438 ++++++++++++++++++++++++++++++=
++++++<br>
&nbsp;lib/zlib_inflate/inffast.h&nbsp; |&nbsp; 14 ++<br>
&nbsp;lib/zlib_inflate/inflate.c&nbsp; |&nbsp;&nbsp; 4 +-<br>
&nbsp;lib/zlib_inflate/inftrees.h |&nbsp; 16 +-<br>
&nbsp;4 files changed, 465 insertions(+), 7 deletions(-)<br>
<br>
<br>
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364<br>
-- <br>
2.52.0.windows.1<br>
<br>
</div>
</span></font></div>
</body>
</html>

--_000_DX6P273MB2314FF6A0764F103F2953D86C9562DX6P273MB2314AREP_--

