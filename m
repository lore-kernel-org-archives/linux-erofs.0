Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963BB606A31D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 00:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=ImBiHv77;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=Bdr07+I6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjzvB25Ssz2y71;
	Tue, 08 Dec 2026 11:12:54 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=66.159.255.51 arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796688774;
	cv=pass; b=UdzBQUXpBPOWLWVXRvDl53XTTbJDj3sVgLAz0tYhstAvZufItVefBZ2d0Y+JL6EEyQ4aK31yfoEbotxWygJOlA1iQL3gaOIlfuFfPGttojvlXK0HXv9xyXdx+5w9KUQgSbWp1GrymW9rvy/YueK89KbQREgbW1FVwvfFWxDwnSuMyLvr/phzVlflf/lBP0NBIJfxSJCG5Nq0Tqui6QhqNzwzh7gbES4OyZmaFBn3Naer4L4kOgJImFsrszYeHl7/mD4SSF1BMbsUq5fo3HJ+HNlr+CQFHQl6YRTJPPPaeTHHC+EwpY3VizOYWY1xyqGrYK/YsKFmisKTQ9ySnbrYWw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796688774; c=relaxed/relaxed;
	bh=xVWH90kJ9MHfhG/so4VIgBJ7CQ6TRbXrmjWXbH+CDoo=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=GmBZAZjXnaMHWrsp9vkrwAbcJ0HDrp8GlNrUkFO9PLgMJoI+4GtRX6npf2LkmeIuHTPyhWuRv4gtNmzLo/VHWByTqDvi4k6TtZypV1GCLTYJnL50EXu91K5jLaa5mm3KFbOIsxAj+pN3E879vIenlLxD0scd6GxJ6cvdhx/C1uwU8E/AJKvvspuYHxW+0Mg8OrNkrf7rPtHfqD3ITv74uX0ByaebIz6LMZuw+UZ9Ck3A2/U05crAwm7O1HsOIIzGwMEJp7JT/lLNvNRO4KO62WuFgFP6mWXgyV0arSgayualI12PEUOwgvBqNsDJ2RgabiYLEqMvzGFlJE6TImlIOA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae; dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=ImBiHv77; dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=Bdr07+I6; dkim-atps=neutral; spf=pass (client-ip=66.159.255.51; helo=mx19-00a35602.pphosted.com; envelope-from=cody.wu@mbzuai.ac.ae; receiver=lists.ozlabs.org) smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=ImBiHv77;
	dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=Bdr07+I6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mbzuai.ac.ae (client-ip=66.159.255.51; helo=mx19-00a35602.pphosted.com; envelope-from=cody.wu@mbzuai.ac.ae; receiver=lists.ozlabs.org)
Received: from mx19-00a35602.pphosted.com (mx19-00a35602.pphosted.com [66.159.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjzv944Zhz2xqL
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 11:12:53 +1100 (AEDT)
Received: from pps.filterd (m0510869.ppops.net [127.0.0.1])
	by mx19-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NY9rq3896265;
	Tue, 8 Dec 2026 03:53:24 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=sel1; bh=xVWH90kJ9MHfhG/so4VIgBJ7CQ6
	TRbXrmjWXbH+CDoo=; b=ImBiHv77WHAUxVjRlOU0jZjMID36uqBbxL/dSTWRc0U
	qoWr9zrA0d11zSPYZOE31OcN6qOeCqRODRBiZEWOvVw0Vr35izaW+mIT+OjWKxi3
	JHimJggaL/vrqvB6K7dT5s4b8JrJsLGbxehzLFTKckU2Q2z/6dMJZO2H7ilxWhme
	wYBimCaq4hH+5vhW1h4KurOQJ03GOEE2W5HiXVnR5mfR0EqEZWWg0z3hS/q9LBkr
	H9bjGGoRq6WJC8Gm8hvkOXCiLum1H434NpXXM9i+OsKz3aQvcj6RwtrZDDMBC9K1
	YcnYe1Qh7trljgpkmKXQ5iTsQgfA7xlYYArPuprLXFA==
Received: from au1p273cu002.outbound.protection.outlook.com (mail-uaecentralazon11020122.outbound.protection.outlook.com [52.101.159.122])
	by mx19-00a35602.pphosted.com (PPS) with ESMTPS id 4jcv621ch3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 03:53:23 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZAQKnlrftzBeW//xQJa/CQpBYeNUYTVUf/qY0CMmVkhiyFGlBDrGhFvG7pqXU2+qkMFXh1TiEoDgjCbbLt2drM93pQ2TPTGRzS7GEJXsbY3FyT/RPMk8joJ20CPy0iscUYF4aSfAqYUhXiVM9BQYG3jsKbtWuMTspN5dXBqmOCawkDRzPiOsgM3pOVQU6MYLdLP8pww+FS3NykENyjmnOwRkcDJHsaUZ20KJvxuvkZoxMebxegCVJ9IvyDBSroivDSxGPfKg3kV649jTKLs4xw9iUcai0nzjhBcwk42+5+C6+4IjICu33g5TTHlRJbieTpY4WUUjgwFTu4y7mcJ1/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xVWH90kJ9MHfhG/so4VIgBJ7CQ6TRbXrmjWXbH+CDoo=;
 b=Npv8fnfVezLCRxbnzOo/cFr/r8c+9NQxgXLmKdAPpacIZCFksJVqb3nh6xwIK1d05f8LguQtHNM41olBD9xrbchuvEIakpIWtI1T7oiXN08MgCze0VVbzdyt1n67wCIqAYdKWlk9ydm0SHl3EBMa5t4dXKIoyNZFB4E2qRXszyVC+TW1hE1GyW4Gw7aWpf0lZ1Z7YV4pZS4dNgmD0ZLci1osWWMh0aPxhx/vknd08OO/WGTr2Dxmr2FCP5e42HxisftZbBOv/KQ2v7myNE1uaW1cfpFoEx3Kv0yAxUsIlXJdHOySL/pmkeuvWZ7o14rSmSsaOMvm9dwcUVEQSx2uhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xVWH90kJ9MHfhG/so4VIgBJ7CQ6TRbXrmjWXbH+CDoo=;
 b=Bdr07+I6LJXl59OTv8DQ3KNe4vhlk8nTWHrlvr9iD60DsfvEbXClWyHWtnCxFIDibpEttTBXUlqdwWs0bfJXt3RwgR9SMaR/tthTlud9fuIe70hcDpwwa/FKqrAGpTLeUFG8QOfzKc+WgsocepV/RqrZqkDuhvZ1G0arj3WJxzA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM (2603:1086:300:c1::5) by
 DX1PPFCF1BCDE1C.AREP273.PROD.OUTLOOK.COM (2603:1086:308::1a9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 23:53:20 +0000
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815]) by DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:53:20 +0000
From: Cody Wu <cody.wu@mbzuai.ac.ae>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, Cody Wu <cody.wu@mbzuai.ac.ae>
Subject: [PATCH 0/3] lib/zlib_inflate: sync inflate_fast() with zlib's faster loops
Date: Mon,  7 Dec 2026 15:52:21 -0800
Message-ID: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
X-Mailer: git-send-email 2.52.0.windows.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA9PR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:806:20::8) To DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 (2603:1086:300:c1::5)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DX6P273MB2314:EE_|DX1PPFCF1BCDE1C:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ee00048-79d4-4a6e-c05f-08df54bd456a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|786006|366016|376014|52116014|1800799024|11063799006|5023799004|18002099003|3023799007|260925021311599003|260925021911599003|10067099003|56012099006|260925022911599003|261026140227099003|261022115727099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	npnUcrOiwlRix9euE0Ptkw+zNS4d24kRqH/6w3pVDYJfVGJ8TVyj1+Nzy6fDvyAdM9ZFo1yEQ6NxkpedEYN+dy9iLjce7nIKNy2Kjio3RsJ/98+crtDqSPWI+MICbWOMjWRYf0TjKH+9C8gZaWtW2xq2CQphL9lcDl3+OxriMNl8ZgYJKKkksTKyC6V529ADQfYLpfgsILFV8kCMddAyRUUZgVxWikLS01YBOkAMkF8YgwVD6h54vxEWjzZqZ7i54p1KrPxIF5xN5a8Rpye2S2eGovRabahpI/fIAuyJGk/QSdOh7DmaubFjsWElNavLi5Uw6DZmjrmGhcVCc5jGFRwy9E85LRtiLUDkxdQ0xlWZ6P3r6mE+GU+yA2fhVQdR32B0aYJMU0jrWjqiq0Zgy+XQujsEwifpfoS6vtXwCkOli+lEDMIwiWYSyYLDhxMbclYzQtzS5MszyEWwuvTERm9uIQNU3toS6WUfAbQLCVUx3BlbmX5UWjp40DZhV2kzgOE6p+nmKKE1Mx+aj8rp/748DXPwVzDYSn2AZy7Wtzg0B/bPC+PHZHJfG9cpR8qaa/t/cHx/cndr1nvBxPHcUhSz33e2I6Lml4TUxZlKK5koGUaCJumPABfV+1cj1xLOPEJnfks/HEXqVglhQXghhh08HAcQS0Ofu66qWLkAYo9YzS5qzG+HQfyWtMj85esHFW/7fqi1gq1uk+mLKtSDlvIhv04R1YcMLLrrN2xTaqs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX6P273MB2314.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(786006)(366016)(376014)(52116014)(1800799024)(11063799006)(5023799004)(18002099003)(3023799007)(260925021311599003)(260925021911599003)(10067099003)(56012099006)(260925022911599003)(261026140227099003)(261022115727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ukUvda+v1NwixFz7JCLaNwMOp2RmWj0lCj/9+GVVCNt7A+8/3kd+q2X/fcpP?=
 =?us-ascii?Q?t5qHZvXdIUvE/K0vErtkI061lmvDvsID6GssbBQTv+VJEj6yrAIS/4Hf0Gpi?=
 =?us-ascii?Q?GuFlon/ZFunHdo0dym41SUA1CImi/8/JfEPhffDLPGVBVAwfLXRiMnCRZqNc?=
 =?us-ascii?Q?Sd1EJvqbNozX08595LCQU8ZE6ERd13XehCJnkeVO2r6PP+xAlQFxSDPHFzul?=
 =?us-ascii?Q?H3YII450kAV8bQUv6Sg714DP19RiTj3Ls1/YrUaXKMO443+eTh9nTeJwYGVY?=
 =?us-ascii?Q?bqwuG7reVZxe6CMwm3Htq6XpT/JhapRDNWC+B0vaVsIiEUYpjWwelT65Zc4z?=
 =?us-ascii?Q?/7JDi/HQGRYmOrI5o8AmIvCdUdJxXRtuiYa0ZPnwRBnTSsb1d167J1ifF7KI?=
 =?us-ascii?Q?FGrsbfTz3gNYcFoc9C826bznoi+hrwGnYTF5dyBuYvP+aFUvQZYPJaQZ/KSi?=
 =?us-ascii?Q?B3lMi+95CpRWfB6qQ8cr9FxPCHZWu4Am/uGrTrq53eS8J0UYwgjERU0RsDgd?=
 =?us-ascii?Q?fA9rf0stYOFk+DTcdk6Fkyxy2cHEsWGdM27jhevsYG3Q3sGBeQrwsLnYQo2f?=
 =?us-ascii?Q?g/MWSW2Sr/Ogu0FK7EJ/u84oMUPeMSQS6w1151ClWRrYalOLyCcKA5tEc774?=
 =?us-ascii?Q?pfnCbkzPsM1xVTGBxqhjEWbnCqBuwm46ghoUYzMf8yz0Udt3Wp+uehQsaX9F?=
 =?us-ascii?Q?rHKgv+FrrZQSz67a+yEeOiN4sSlTqF+8/xa2qiQ3AA1D6fpYplozuevLMbxc?=
 =?us-ascii?Q?glV/5DcA8lOnWvfHoXNCDUUtC17Gq4nDYVxb089c4eBaTBe/SryTqzkVRjfe?=
 =?us-ascii?Q?HjhiVvG4ODC3Q1xTWQyaA7ilwylRbHuFzD5CVTG8Gtxt0N9nG41F7lqeH4f5?=
 =?us-ascii?Q?sY50baA++a399aAqSCDt37Zf5xa8tUAq+MsA08B2h+Vs1xsL98G02BcrSY18?=
 =?us-ascii?Q?5i7OwuLl3x9L/dpqdO2Whyh5H5D74X77CshpBr+pt2gHyJDQfj3de1VXltFR?=
 =?us-ascii?Q?6inKFk3Pm4iw1HUvh7/tc5w/4Znic9VvDh9Wi1zZyTpyOQtkkf4hoa2+F4ob?=
 =?us-ascii?Q?hMsLpRzQn5QHWN47CMs6P/914rQi8jmbCqUTbA3ts8vCAcgxuz7QG0JRky9i?=
 =?us-ascii?Q?WISkdJC4HRUM4ZlnWHJD8hwwLd+3ROW5yW3L+dnVvDGH9zvzpy0654yg1pPr?=
 =?us-ascii?Q?KrOv3BlIZdQAK+fBfEi3SzGmzkIdP8XFRj/ea4zvdz2/mcE7DQS6obaa1vbe?=
 =?us-ascii?Q?FRsE1fIrwQvtyDbzQBUVVL7+KENyN06doryGgyMC0Nq8CxsddC8jaPkcE2oC?=
 =?us-ascii?Q?0fNZYj+oXyBOb+NmDiEXDG3xS91mCev7KJlA11c0QZlFTmf1u3gdQLYhAG0l?=
 =?us-ascii?Q?hQg4QPglNnr8u9O8yoRisdJZk68PLw+yf1CJhOgB4bG6yoXNFW/d45pxE3GW?=
 =?us-ascii?Q?E4NPGFgb9BTGeoSIVAy6R6Re2X/6Gj4Ku8yQzaMK413ZtHRtjWvI+awjT8M9?=
 =?us-ascii?Q?3Y7QQjQJLKmxXhBTy/IAB0Yr6M+WXkAvyYpr7k1TMtyf5C+r14D9+S6h8KgG?=
 =?us-ascii?Q?chDQsYPBXSBd2vslg8nlQGAgjsN/tSiOgpaAzh0/XZ1alfenpz3rNYhx3qIv?=
 =?us-ascii?Q?TrYUusgYtEGY+M2Qlpn0YIWAIlOm9OacB5JFqTN5ezY9HzdSy9xHeIFI2okZ?=
 =?us-ascii?Q?nmZAcmgLNRVlTF1nQKH5s4AhY5lArbmC4SHzlMOLYLNg7q8OQJDy8poPIi7+?=
 =?us-ascii?Q?ZlduL1EGzw=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	DHV3DubDoa+L0NTHh0OsYrd/Y0UchEcVQBf8tTPrX8QInTHd9c6Z3PVMiK+vnA6RWnJcmyQS1o5kFTlXW8tfVkFLNj63uuYO+hJmQbt7tyDsKRNNLnPAVaPAi5UZihYuKUCbPHMCWUz2bvoZ+/ZlaL6skxFirXQnDu8BA/OxwO1lm5845vEQArytarjtRCbTduHNRGXT7mhtGNNDWbt7T4SZSTU6nzUQNDciTP/dd5ioN836WzuYo7VEMN589XTLrW+d7Ro9Yh//nSB9NLr9k+sFHg3IVlFlSKzNFc6RsJs/pQuD1lOFycDikw89ecfcNCxZRxzb8Ry8H0Rur92rzg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	SYuf1l0mTNzZhHmVHAY0f4XBffFMTMpJbtVjdKgtj0x0w+3Kw++ctsaGBR1K0skKNVruVAUU7isjVz8q71mjhwmzClhLmUi6IvkrPB7TdCBXVyde5c9DDl/5A8qOgEU9x1CQsPwh09/XmPzTu3PN8/NdHwImA7rT63SjVxX5vCgHej+VlPtbzxqC9/DpcWmN2hu8nbdJ3HwDYKqKqz14b1/H0fIeXW+YWeIOQ0C+77zPeFpy414b1yaWnXaF8qWiAITncECS5TGERn7Z+YmIIldn+++dM+3g5IddJ10keQwoSwyKEUZ8M7TKz1Ltq+Q6tyJ14qqsUkWLFOB+RtVrgKaiVFJbXP/mCmy5lFL8pKdf1Ps85YEPnY6nZnUHgh3LaaBdcY/pgFpeyVQPEexDZhYLY3Xahl18dJmuH9PonLxCB61fzrznscWebZ81cYb9AngQT6vCtKz0oQ4j0ZFv4RETixgcPuobe3cyRy97iig8Sh3QLoXvSMmX0/Zh2dJeo64zIIVOZYDmqY3k5AVb+FvQ2iydCVbQYjWJhnUsXHJb/uJsdUEKK+59Jmx/yJv6TjMbiy0izWpO5U/H2hMxAwmCHE1gV1991r/Oc3tvQzT3fDYtqXvD3EBcr2Yst/5a
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ee00048-79d4-4a6e-c05f-08df54bd456a
X-MS-Exchange-CrossTenant-AuthSource: DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:53:20.6201
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +O9IcL2faztnwI+NCWUW2vqdNdmBccudmGCIHV8MhQ7q88xIvLQZwuuipCAxdGcw9hY3GkCAKsjm48iOb7l69g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX1PPFCF1BCDE1C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX87PP9hoNmh0u
 B4yiWo8xtvZknQ/A/x8DgnGwY1davzdqUhPwCrq5FgjxjefeGR5H1oVYislREOxuOmv5y5uXFrF
 7AndVwvsQHLh0gojdc199WOyE1XZyuU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX86W+8k85Z/QF
 qOOUmTEIqzq08WSohY86Ur7izcl8tyCDxeh4r3kmKEAvLNjD1sc5we7a05aBlInnz3iGf5b8sNF
 5WQ83eOtCv0lmvnclfa5r5Jyz65dmTsnxrL6ptDdXxEyjdijnemV5vaGeJz/pxLI6t4OlChPbG0
 h6xRqx8UfPKJz1TVdBO59SIC2hpd1rkBw9lfghcQ+t/fh/ckPqG3I1waGdv5trVoeb8bnlhwboH
 497WTRC5vcMBihm0idt2/K9l8hcmV+yO4nKRtOlf/HisIqkFm4finDpSpPKiUJPELHp3alPIQ1j
 wumcAaYeEX89go+AgFAGQxidE9wwZiDl1Qg9VEqy22aE1wehnytHvaK8N8MXzK3ipzK9igblnr8
 xphKJjFRKH/Su6fgqJh+97d75X8bjHEmmOboDIvnX8OCUZfAuuzsSA3sV5NDx4Yyxk5Wq4Xf+GO
 AJFsVttf8xxFBhRAmbA==
X-Proofpoint-GUID: 4aaomSCcOL1AleKmXLMci6-ioFzcX4vc
X-Authority-Analysis: v=2.4 cv=GYiCDgXL c=1 sm=1 tr=0 ts=6b1746f3 cx=c_pps
 a=pH+/04ijxwKutgbLOsIcMg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=1OPiFu0_GU543GzHaBlU:22
 a=NEAV23lmAAAA:8 a=bG0fINBBxG0jabCFTpUA:9
X-Proofpoint-ORIG-GUID: 4aaomSCcOL1AleKmXLMci6-ioFzcX4vc
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11989
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
  mkfs.erofs -zdeflate,level=9 -C65536     342      356     465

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
https://github.com/madler/zlib/commit/22c0866f265d5a20a4d7a30cf4fbe9a49448afe3
https://github.com/madler/zlib/commit/fc3dc8a7c0cba1550bfeb4b815cac87c8f6fe70a
https://github.com/madler/zlib/commit/fd3c7155de0e7cae0f129e2fc2fa4d2df07f170d
https://github.com/madler/zlib/commit/16697f8310ef64707ff25a9c90754ab79431fc6a
https://github.com/madler/zlib/commit/3491b75ad347a8560027750e25b1fb0c9e3e5d0c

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


