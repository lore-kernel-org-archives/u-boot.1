Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CFE606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OWiQwzFe;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=V4LSOB3E
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 95642405DA;
	Tue,  8 Dec 2026 09:02:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ukt5cZQ-31y2; Tue,  8 Dec 2026 09:02:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B0A9E405C9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796720564;
	b=YcaoHNZdKTmlP0jlQRzr7PAfmD/e3whjzgxPD9GANkgataE2XnWmRUEEZI9XfEKUqs8U
	 Frpe5W36Kd0ONFJvMvcAKI+wSkzQ2SbTuBp297NAzk7xkwF8EbzjaDTNWDEGX8/At+tGk
	 s83u6wqUi68lmb/uXl0GEaOs3Xeh0Alyt+B0hxw6miFbF8XDQkCY2nvgYHral5Cr77mKZ
	 HYsaaZHroerUJdms1iVpUHq4GMjTHeTLQoYCVgYbq5Uu5PW+Wejw/lq9TGS2Zz1sfCaky
	 YX7RdvYhFp8ZXmf2kJobc/kUPQu9l7URiI9C/mVfgzsgVcJ7QFzMVN4eZAsCqgCYdWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720564;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rJV5sM4c8ttKjYNBjRk4jzfhfiHl9Ms9KgkYwFcI4VE=;
	b=ZdBSElCE0TWf7cUXlXB6JBuvubXTCMrGXyi6uaCdDY46eo3TudjkmVmIu979Cpt9KpsG
	 cLgXGOnR8gTfVCUAU4AHP6WKex5TZsMD6aWpfkOrfYy8Umo58XLH+G0qGqV/3cRAZISnw
	 yjDV1OSW/ivZfMVLmn/fNuSfow2HsLVeXWqUgiqzSaBN649y/or5sbKUcPkHnw2OFO1Fc
	 qE/aWDEn1vAi3QGAgUAuL8fwWqsKEkEUSwqpO5UWHedKF/FiWsSgaSci8Q5/ToDs2jxgS
	 tf2cLWux1ztCuTSuvIktIBpZK/9FurG0JwuTvBF01kymkUocu2cdvzX9B23KdW28T0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796720564;
	bh=rJV5sM4c8ttKjYNBjRk4jzfhfiHl9Ms9KgkYwFcI4VE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OWiQwzFeQMxFxB3Yfirt283BWEtxZgDC2DdcbUcgYnJnoYtxxh/p1u5ISYdRvCRWu
	 Zo7SSxRviprACTbWjhzYrCbfiximxwPfyHEcSRrGbn2pUwGITtCVphIle8EoWeHTUr
	 j2mljkDLQnv2HGTNotFswEFJmo241DYOow89M4hGtaI9vpopK+Ee6ZNPX0UXKP/V8o
	 b9UE89hdt18NO4x2fih8DcmVrFW8OPT13nsOP0l/0v+RpTWJRBEIgCgal4JHIunIGH
	 1W6IUVe3cX5EXsvOZVx4lkt5PP0eURIg0NvrUIoMreml2Wx6gxKwXc7tQNhH9OCXSs
	 W7svVUaXt6vEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0A9E405C9;
	Tue,  8 Dec 2026 09:02:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 26C0D18CC
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 18EA96067C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t0riHJUikjrN for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:00:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D8329606EA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=V4LSOB3E
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D8329606EA
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rJV5sM4c8ttKjYNBjRk4jzfhfiHl9Ms9KgkYwFcI4VE=;
 b=V4LSOB3EjzqzYxZDQK4XR8vm0RUgdBXhinW7SS0CTQ8IGjE9E9JNb659zpJKa6b5FADBsQMn2X0QImU/geB1AfhhhyfazslVWPrxawvLaEm3EZSbI2yzTc9+u+i/acZUkdK4Ptj1BwikF8hrrjz7XizSB5EMkq7CV5/uC22pSC/4COBdp1Sbbk/2Qe9fxuUqyh12bk4rcyMwtKlP64Z6a0GtNq0Pc5Gc/9dK83pAaYLl1ZAKc//rdif+q/MZ0ySrSu6vMukKzLLdk7FSm4I49O4OKFZJZua96S3onY3Ql4gkH5gRvEUoXWCMuhAyRgwgYQ/46xStElMNCDngRs2jtg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by GV1PR08MB8258.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 09:00:30 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:00:30 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 hristian Marangi <ansuelsmth@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 3/4] arm: dts: an7583: fix scu node compatible
Date: Tue,  8 Dec 2026 12:00:11 +0300
Message-ID: <20261208090012.3602409-4-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZR2P278CA0041.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::10) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|GV1PR08MB8258:EE_
X-MS-PublicTrafficType: Email
client-request-id: 594f86ec-cca8-4200-b584-38bd56e1fcd2
request-id: 085c7684-11f1-4df5-4722-08df5509b56d
X-MS-Office365-Filtering-Correlation-Id: 085c7684-11f1-4df5-4722-08df5509b56d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|52116014|376014|18002099003|22082099003|10067099003|38350700014|56012099006|261026140227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 2h7GPdI4/No7ghpbRf1sOw78yzrLC0j4JP6VytWPFfvOpGczhdw2lKLgrQFrcTrFXheFfpud+zRywgR/yghurHLvR1gGNIFcnP7kj5wcvLf53eoDPHG6XV6pkG3EqBGB2ODAsUW1ykX4iteC/wTf5lwDcs1YeXnZOc7LTNt3tL375DILVTHcnnAvKvt4S02sDMNw5XcV0bXZY0gvld3H3nn8OZxPNX00prjCVcPnAEoyfEwrKsHLGbOmNlt5/h49/k+ieGGBVJvYg0pBhgwUmmw1+Htt6KGNi8S46cQIjY8+g/MRc1Hyp38krXAVAOCCcarGSVYz3NkenL/KNGAz4L3Hh8CRZWH0LCOokQQxJCOkZT30jupDRbXWgfFtp5GLhXe8WcCgoNc4xQJCoBnLIZpT71EcEBCgk6TVIzDsMSNOzdrc7QUEnJuil59MuJlgwZgBoceDcZD0Zh6H+KbiAzNiZdyLL5YvIaKr1135HDN5j46YbZ6cQ+Sr5RhyPEXlJON9tyU45fffW23T92Tq0NskUTxReQdXnpuRQqAPtiA6WT9RPD9SLVGVQo4AzMhwMkIDsFb+qZ2YXm5HAcKwOAT2vQMfWRe6PneWX16wPkSypl+uxDgcU2GcLA/8M2c9zpC8KMcaMpd8ZS4MTtp7EQaiyWm5lYImCSj+ui7arBB48SMIWFvD5WZaIkBUgmg5EYa6h6wms8qfJXnR4zCTMrku5x9J2Q8vfEUrVGQ/P+E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(18002099003)(22082099003)(10067099003)(38350700014)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U451sShgBiC+JRu0yMQgN9ndE/jZ6zX0bWmr9nBkyaZ+nKWM5P1FZZPGK1QQ?=
 =?us-ascii?Q?SKDczHorCX3XGqatP3Tsfu/nzBUS3+VnUOAq5LzNbABoT7CuPKtyMxhgElnp?=
 =?us-ascii?Q?qbjz34QJeoIWTs414Z+rKV/0+zKmmlamtHtVWwBb2auhVdpgcDxFGOldK2EV?=
 =?us-ascii?Q?M+mLZzOSDFtf2Kl81uQLD5RE5Mk2o0ZJB3oCLFiCsCieJZ5ZSXiQPIowNffN?=
 =?us-ascii?Q?zgLPd6nxs94aCRUmjY7yLl7j7S2TxP6VikMo7FA2pnlOcABphZw78YpecHO3?=
 =?us-ascii?Q?y9refxHnBmgy3Ph0RGMFdzmlSzwURsN96ZSksggI9h/WTgTF4cMnrGWWKs6p?=
 =?us-ascii?Q?hknqaqYciNh6FrmIVXemIofgIoocTydbH2U/E/xFMU4Secypm98LO3EGyXDR?=
 =?us-ascii?Q?H6/FZv+zeVXZR1EDWoWuZ9LDHVjLVRGw0o98nlbF5EkwSbo8GRSFoz8glOrF?=
 =?us-ascii?Q?LX0busW4EovATvoAVhcGIBinV95siOfnZKuTI/exuxjSP7KGC1yA3erSOEFs?=
 =?us-ascii?Q?9obFrtwtsNp9nEn6TlASJb/4kfVHYHcOIt6jyQaWutfQ1t18ylxY3VIWaIqa?=
 =?us-ascii?Q?hMKhRu3wKByrRbdfzbXRJIzsntelq+fMrnrwqEnwijZuXnH/Jcod34ym8hIi?=
 =?us-ascii?Q?h85sCzBCp+OoJ1yOxvcstYem4SUvzFBVu3gNfOcuhUlFS/CI3jHc4854/O1k?=
 =?us-ascii?Q?cq5fpygXezu6GfMm2ugMWNvsOdUn9xqzDk79eoPeDWVTX5/DU3I+V9+/Cv3G?=
 =?us-ascii?Q?C/fc/ILuwFwHAqQFHFHDhYLlNEtx56mwiIIcJAo6S3VmDpIvEpTjLOsK7LYH?=
 =?us-ascii?Q?tXsSlvxgjE1eByDNY7oVDfYkb9BEGZ/pvZQhHEsCvA6Pzn+wSD+A6cs8i7qV?=
 =?us-ascii?Q?qe+3PP8LdUTSxpV3aYRRlzofSj2JsnNoIaYPBIUhoAz+ivm2zlDI5daDjaAl?=
 =?us-ascii?Q?rhJ7ylICuMeI/Zh6qgadJu15+rpUp9mO2xkdIZKwCJoryOEN2kVFgL53JzEJ?=
 =?us-ascii?Q?+d6n22K6BrgGz28wPUz6kkfYSsmfcTZxVOYBonWnN3HHC4arE5TgeMnTeZYN?=
 =?us-ascii?Q?qo8C7dDwM2W0ihSoxZ28wHLU9jAMxVqbsM2uLVAOZtEoEWUk9nDyVtieOae/?=
 =?us-ascii?Q?BGinuRE7jmnB17U44GAiADtJ1cBhgOTUQHlM7/lUOXBtirQGlf5A1gfLNbRX?=
 =?us-ascii?Q?uEGHZOA2GzdrcSJiD8PZdqxCk5KaUJAt1QhtkKQxcxeR2KlrJD4JS6Z6ITFZ?=
 =?us-ascii?Q?HKq5U2+hGns0h2QsIkBdSHzD7ibdBM+HX7CYuRatVyYiDz38y/I/aJb7Dz9n?=
 =?us-ascii?Q?2HBygGm1t7N6lbPR0aZGlwGutnCS9d51EySO2hiX56ocafh9K1gNbKpV0iIx?=
 =?us-ascii?Q?KfmDppwJOmtnmz2vyMyomGpIiA1cZ8k3IHpxYOwDJO+b6O1I+81X0l9CcG+M?=
 =?us-ascii?Q?XmQgPVAE2b/QHj3f69oLdDo9GePgV9zh7mne8tsoYLg1Zodgo1blb/O0LmcG?=
 =?us-ascii?Q?i2jTFoqDsPSkE4O1D7Qp+mFmY4JxYB1DqUAIEBQRccoi7BHH89PkrJmistK+?=
 =?us-ascii?Q?vc/61rmVZqUwu99tCWjUW+5afYQNEOvoF2L6s6n6cBW2367enp+C/Q89FvI2?=
 =?us-ascii?Q?4C7fzMpvYaPSXrXNnQKARgLL40xb85i2eUj0NHkeEIA9oH/SkYn9SghzU088?=
 =?us-ascii?Q?iuzK6RakfktI5KOdoDyt2H5Klx6gg2XhZbZgEnqW+OZoPLBsTPHrcfXWjdal?=
 =?us-ascii?Q?Ai3zl3WeGjXCXc3d0gphCWThMEsekGs=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 085c7684-11f1-4df5-4722-08df5509b56d
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:00:30.0238 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kuECGKKCUFFJBPhA6EEi2gmmEB+SG3Sh1dvtfqrDY/yAP5f+OnVrAU4mnLx2CN3/iWUJ9gfSk6IFKNLxKhHJSbF8o1jQfgc23l/BF8OEWOQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB8258
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without a fix a lot of drivers (mostly network related) will not be loaded/probed.
Here is a "dm tree" output before dts was fixed:

  U-Boot> dm tree
   Class     Seq    Probed  Driver                Name
  -----------------------------------------------------------
   root          0  [ + ]   root_driver           root_driver
   firmware      0  [   ]   psci                  |-- psci
   clk           0  [ + ]   fixed_clock           |-- oscillator
   regulator     0  [ + ]   regulator_fixed       |-- regulator-vmmc-3v3
   simple_bus    0  [ + ]   simple_bus            |-- soc
   syscon        0  [ + ]   syscon                |   |-- syscon@1fa20000
   misc          0  [   ]   airoha-pcs            |   |-- pcs@1fa08000
   misc          1  [   ]   airoha-pcs            |   |-- pcs@1fa09000
   misc          2  [   ]   airoha-eth            |   |-- ethernet@1fb50000
   syscon        1  [   ]   syscon                |   |-- syscon@1fbe3400
   clk           1  [ + ]   clk-airoha            |   |-- system-controller@1fb00000
   reset         0  [   ]   airoha-reset          |   |   `-- reset
   syscon        2  [ + ]   syscon                |   |-- system-controller@1fbf0200
   pinctrl       0  [ + ]   airoha-an7583-pinctr  |   |   `-- pinctrl
   gpio          0  [ + ]   airoha_pinctrl_gpio   |   |       |-- airoha_pinctrl_gpio
   pinconfig     0  [   ]   pinconfig             |   |       |-- pcie0-rst-pins
   pinconfig     1  [   ]   pinconfig             |   |       |   `-- conf
   pinconfig     2  [   ]   pinconfig             |   |       `-- pcie1-rst-pins
   pinconfig     3  [   ]   pinconfig             |   |           `-- conf
   clk           2  [   ]   fixed_clock           |   |-- i2cclock@0
   spi           0  [   ]   airoha-snfi-spi       |   |-- spi@1fa10000
   mtd           0  [   ]   spi_nand              |   |   `-- nand@0
   mmc           0  [ + ]   mtk_sd                |   |-- mmc@1fa0e000
   blk           0  [   ]   mmc_blk               |   |   |-- mmc@1fa0e000.blk
   bootdev       0  [   ]   mmc_bootdev           |   |   `-- mmc@1fa0e000.bootdev
   serial        0  [ + ]   ns16550_serial        |   `-- serial@1fbf0000
   bootstd       0  [   ]   bootstd_drv           `-- bootstd
   bootmeth      0  [   ]   bootmeth_extlinux         `-- extlinux

And this is after the fix:

  U-Boot> dm tree
   Class     Seq    Probed  Driver                Name
  -----------------------------------------------------------
   root          0  [ + ]   root_driver           root_driver
   firmware      0  [   ]   psci                  |-- psci
   clk           0  [ + ]   fixed_clock           |-- oscillator
   regulator     0  [ + ]   regulator_fixed       |-- regulator-vmmc-3v3
   simple_bus    0  [ + ]   simple_bus            |-- soc
   syscon        0  [ + ]   syscon                |   |-- syscon@1fa20000
   misc          0  [ + ]   airoha-pcs            |   |-- pcs@1fa08000
   misc          1  [ + ]   airoha-pcs            |   |-- pcs@1fa09000
   misc          2  [ + ]   airoha-eth            |   |-- ethernet@1fb50000
   mdio          2  [ + ]   mt7531-mdio-mmio      |   |   |-- mt7531-mdio
   ethernet      0  [ + ]   airoha-eth-port       |   |   |-- airoha-gdm1
   bootdev       1  [   ]   eth_bootdev           |   |   |   `-- airoha-gdm1.bootdev
   ethernet      1  [ + ]   airoha-eth-port       |   |   |-- airoha-gdm2
   bootdev       2  [   ]   eth_bootdev           |   |   |   `-- airoha-gdm2.bootdev
   ethernet      2  [ + ]   airoha-eth-port       |   |   `-- airoha-gdm3
   bootdev       3  [   ]   eth_bootdev           |   |       `-- airoha-gdm3.bootdev
   syscon        1  [   ]   syscon                |   |-- syscon@1fbe3400
   clk           1  [ + ]   clk-airoha            |   |-- system-controller@1fb00000
   reset         0  [ + ]   airoha-reset          |   |   |-- reset
   syscon        3  [ + ]   syscon                |   |   `-- system-controller@1fb00000
   mdio          0  [   ]   airoha-mdio           |   |       |-- mdio-bus@c8
   mdio          1  [   ]   airoha-mdio           |   |       `-- mdio-bus@cc
   syscon        2  [ + ]   syscon                |   |-- system-controller@1fbf0200
   pinctrl       0  [ + ]   airoha-an7583-pinctr  |   |   `-- pinctrl
   gpio          0  [ + ]   airoha_pinctrl_gpio   |   |       |-- airoha_pinctrl_gpio
   pinconfig     0  [   ]   pinconfig             |   |       |-- pcie0-rst-pins
   pinconfig     1  [   ]   pinconfig             |   |       |   `-- conf
   pinconfig     2  [   ]   pinconfig             |   |       `-- pcie1-rst-pins
   pinconfig     3  [   ]   pinconfig             |   |           `-- conf
   clk           2  [   ]   fixed_clock           |   |-- i2cclock@0
   spi           0  [   ]   airoha-snfi-spi       |   |-- spi@1fa10000
   mtd           0  [   ]   spi_nand              |   |   `-- nand@0
   mmc           0  [ + ]   mtk_sd                |   |-- mmc@1fa0e000
   blk           0  [   ]   mmc_blk               |   |   |-- mmc@1fa0e000.blk
   bootdev       0  [   ]   mmc_bootdev           |   |   `-- mmc@1fa0e000.bootdev
   serial        0  [ + ]   ns16550_serial        |   `-- serial@1fbf0000
   bootstd       0  [   ]   bootstd_drv           `-- bootstd
   bootmeth      0  [   ]   bootmeth_extlinux         `-- extlinux

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 arch/arm/dts/an7583.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/dts/an7583.dtsi b/arch/arm/dts/an7583.dtsi
index 47d356d4389..31ccba8aeec 100644
--- a/arch/arm/dts/an7583.dtsi
+++ b/arch/arm/dts/an7583.dtsi
@@ -255,7 +255,7 @@
 		};
 
 		scuclk: system-controller@1fb00000 {
-			compatible = "airoha,an7583-scu", "simple-mfd";
+			compatible = "airoha,an7583-scu", "syscon";
 			reg = <0x0 0x1fb00000 0x0 0x970>;
 
 			#address-cells = <1>;
-- 
2.53.0

