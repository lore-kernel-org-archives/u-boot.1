Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B80606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 01:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zcliE69w;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hFllwixX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1727880A4C;
	Sun, 29 Nov 2026 01:34:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6sPCXbd6-Z2z; Sun, 29 Nov 2026 01:34:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D7B0480AAE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795916077;
	b=l818tuwnA8Vkm1N0EX5R+ic6Ir2tEtaBV0ekVIgZwfP0fK63RtdA4Wzpcu+zhsTm27zi
	 OmZhbg+7f/OL6CV50KBJJsF2+13xvYOFnLq8oZYFzr+LUVmj6m2UHnhrDalpdYh15FsVX
	 mSGb1g+2Bn5hM0YnOLI5E2mFeNa1YDPI9vVnA6kVyFV+WtL5DtplbsNOF6Yc873niUEVC
	 AtFyWF3FEB0OAWyQS1mb0Qf0i3nkLzaSygsznWeLSUZuzZYEaha1HzFDAllL+6BV1DZ9P
	 h976iaTt+JCUb2MCSW0mXZbz5Vt31owR0TqY6oxGekmk1mtw5Wd06CUOIXp6moRQ9pA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795916077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=26C1/d+Oi7hSEPLCGCBq77lUBAVZexQeM53TqDZ06ec=;
	b=kyy89XBWQxHIAHSvFZvUfY9mANnNSYZQ3DGXP63T5egbcWGtKhV4a7WRNXmhpn9Fadjx
	 8pf8SGweJlNfSOGZY5u/Nb440BuiAZPq6uSq3ZBdYEeg2e09W+AEgxc4ELQL+lq5zi/c2
	 KtJmz5mw5vxLdPgT7+H+iPWeTeYR47HWoGA4/dBNcX9vKFuUvgy8g+nDf8ybalwiOhK4J
	 lagCOgowcQki/dbpd/kdFr+eZhcb5o+hitL/3fD5hWjkn+4ae37Gbo1Qec0XWHL4sa3FZ
	 eSzJcLUUPm5bJGHTyM7c4kLCuExLhsrY2+R/E/IhCsxBzz249PG/aAMfCmQO2pN87ug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=hFllwixX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795916077;
	bh=26C1/d+Oi7hSEPLCGCBq77lUBAVZexQeM53TqDZ06ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zcliE69w1V3FES5nHdPx6FJBK9JofEQgmtvhe93/fTGiM6e5mwJnSJAEyU7FjyH90
	 MihrOUs5XkudePe/q8SbNvw0C65qbJuJ3raxN2LKE0GkAG/jy6ThXCO+jrfdSaxVrC
	 rBAlv1LVsO1nLAy45gauonSfgbUSE45XP48z0bwShjmm12riYSSB+96ZWo+CigoZL0
	 fQnN3VO00d7k6dKQM2gxNheHraTEMXPG86xZDnIvveUrSDqSBUQyTm3vGZQJdGs3pX
	 usMVVck95K0vfsFCWwTHWp4Ej+7OKvKc+e+FA/n/1EuzVTYNis0cKRFbsOulAnFEaY
	 /59jQ5I8FcVfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7B0480AAE;
	Sun, 29 Nov 2026 01:34:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 53D8026D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:34:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5196980A4C
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:34:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I6eVRott3Uqm for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 01:34:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB7E980AAE
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=hFllwixX
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BB7E980AAE
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=26C1/d+Oi7hSEPLCGCBq77lUBAVZexQeM53TqDZ06ec=;
 b=hFllwixXQC57GZfIcErAgC1DLJ9phto2I67SK6yLiort7tShWu8WJqxiOG4KHyjTjvJ8pKSvheCtbskPEOfJQIrAsQQM9YcCF4hz393FPnyJvCFlOXu736p97tiggiScwC6SOHWI6UNO6FeELV9A1kyLYiRNlmMppriNI8NxKNql2NpGR/5LhB1xbDT+sCuCd0ixkUDt5UMGRthd9CZUEWvPdKcsrvOpmPCxuKO7j02e2kkYtg6jdjMeKMKr883j6l1+sPd+Q9Jd9r1kze2cTMh06X3Wu+dvE7vCvoYVLsmfuaDF/tniIO+6AL1KkC+I0DzLGOW3u4VUyrzOY2M4Iw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by VI0PR04MB10590.eurprd04.prod.outlook.com
 (2603:10a6:800:264::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 01:34:26 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%3]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 01:34:26 +0000
From: marouene.boubakri@oss.nxp.com
To: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>,
	Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v3 2/2] doc: board: add OpenHW Group CVA6 APU on Digilent
 Genesys 2
Date: Sun, 29 Nov 2026 02:48:17 +0100
Message-Id: <20261129014817.986989-3-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129014817.986989-1-marouene.boubakri@oss.nxp.com>
References: <20261129014817.986989-1-marouene.boubakri@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P191CA0018.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:21a::23) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|VI0PR04MB10590:EE_
X-MS-Office365-Filtering-Correlation-Id: 75e183ea-8c75-4efe-a8f1-08df4db8e7c5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|376014|23010399003|1800799024|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|11063799006|5023799004|261028144727099003|261102123227099003|261102130727099003|261026140227099003|261026121527099003|261021123027099003|261022115727099003|261022075727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: JpJLg3aHVZ7SQuIiYB+8E7tyAU0fnNGGQdjBFGbCo+HqPzZDn0Ew6PkNqe13MoNwdnK5z97uVAsKi3X+gBHJU/BdHtyIcb7PxBrxp2mV2D7hi6GjLfF8xQ7fKh5mSYteEox1QkONSj0/0xlMQLe39fMneGK92ARIkXIV1r9Y0HnyskmyEoTdlNL5q2E7C3RdiYXhCuVaF47PzFUV1r9pXMrpOHn9hN4xUxWi77U1BK4SzFw3tvpxqsSWGFUsK4hQnhB8W+HEoEAEAfPGBvzgpT1lIavSZwbNbWyoVRWUWU5cZORajzSk46I3XbqvlTN8NflCwdCUAehMLijx1pwu9nDqlvn5dajp/F/gaPA+5F6cyFioypXJHU3oolh6BfCDtnaM26tdMF8X7O56pKLgFrnn6E3MkznH+4kiTemb9nfQP5ZlAnJBbnNN/PSsZFEh1hK8yVeGHVApOKLylt5bNzV45VgyZgp4uvyZE6CyHEnV7yPdY/MRWGMojmtPBN9tVHTSK6tFxOtK2jLbE4SzUpbcHFtHesjG/YaWlPf3wd9pKfGvb5MWOVzeXqPss8rv8MlW9eVcHM+WJb1rZ1GqPxDpNdnar3dK4EjNMheMJdhdwX63AKYx+2vRN8PYO12kdvHwQudwPmXRGWxGqtGr5I8yXH+hPYYUA1hF25NjGqw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11203.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(5023799004)(261028144727099003)(261102123227099003)(261102130727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?l0j1cq4aXry8CSUgoHwZQT6L0Tsp+XgAPNcLQQ/D1ZUUoNYrPw9jL9LXJJuF?=
 =?us-ascii?Q?GqZtquG7s/ys+ZIomk/Fa6qwItJ54zdeZWhvnCIes00rESUE2ahYF6DKbJwz?=
 =?us-ascii?Q?ajhlDC4cAxU7DFPpQJ8aSmnyDN3d4lx6NZYKeiWaHCCNGHM43wm8P4cBuOKv?=
 =?us-ascii?Q?m+9m67Gqrm6wibFI+IBEbs6iJfHxjv0uMHliMVP7sEtXJlxXJzrqqPH1cZPf?=
 =?us-ascii?Q?Qme4CzScKiLLGwbPdYMEG9kHIKNCbkHNOw875ygKazBh7hegfAF6tq9zqq8M?=
 =?us-ascii?Q?RGxXnSQLeNGILJFVitroqzFmehiyrsIrcQ/1KXiLWSvEwcaTHdZoWnK1YUpD?=
 =?us-ascii?Q?Y8faoZ3HasNBZPp5BOoe39GPaApij7xowG8S2NQEZgcACKIgPDvQ1O41uicB?=
 =?us-ascii?Q?BAYvQpZO2PRo1ab7wwti/uQZ2NbRD6I/eOq6VMM/UxjfVdmsQZ7p0UB/VifG?=
 =?us-ascii?Q?Sl0lZmJ4LP5eIVLfKdjFVqenLnIUhjLToWRTgO1MVD9AZ4FnLGsSbJTpqRJr?=
 =?us-ascii?Q?HcZHCgiqFsoHN6MEsNUCIwTu41/JRAV3nYbAJgX7vd5j8bqdyk9q9E3RF9Ff?=
 =?us-ascii?Q?xGKlYnayW3/ktqIxFAEu1EgO7b+pqpJN6Lb9aS89FpjbTuCHZpQI0aJEq9s/?=
 =?us-ascii?Q?XB2ZBnNTRYV5PJ54yxet6becsJVmQVxWylMpk8nKfbWO0gvl/RYEWr6ZR8re?=
 =?us-ascii?Q?cyRm66L2JdOlAR0wBuoIagiyJ+ftJ9fIAseimUt47NmHNF6IH9yEJ66nu4HG?=
 =?us-ascii?Q?LGlqdszd3f/4jXUGIE0WXZAL7Zb4+r7AJGaV879LYiOklkszMBPEdoQevYwG?=
 =?us-ascii?Q?MX6ukwO9VGVVsbIluoHSGr9miBV/dm05gbEODs+8kcsSplc0QnpUogUcUWhu?=
 =?us-ascii?Q?7EezcCZ5bi5BgNMzqOsbgUbbiPslSc+B0Ot3LKJXirgDjmniC70JKX72XZ1J?=
 =?us-ascii?Q?oEYM14TO+A27omtX1XuAtotAqD2x1ynoFv6LZ+Dnf8YLl2IG+4vgMY+mxpY+?=
 =?us-ascii?Q?3gZi2ikcyb86Dikw5PObkdaGHsebGr7S2yoT9mcvgYoet/SG3MIkRNSUmMnd?=
 =?us-ascii?Q?HmqcFPbm9zZhNrJqAx3zP8HSU8Thr6qNBztOYOX3h6lR3o+jJVFT6sPNN+Mg?=
 =?us-ascii?Q?LytHQQtvFpSo+N5dwArKTPHYTE1agEYhn4rwcizeylGTbtOE5nXumWtIuFwr?=
 =?us-ascii?Q?xGyR/b9Y7f25WDepv/SjMBVAbP8RPf+HlASMpUv2eFo82Ps/5qp7MQ+BEuCq?=
 =?us-ascii?Q?qnQWdZ6LxvspUoRiK848qsPf6L7L6eye8dD25OZvfSduuXmGEzV+FBoh86v0?=
 =?us-ascii?Q?lVV8oeMEdOApPL7UaUB4CG1QqdCpjoRO8J1JHqyj3xSRxzR+Ca5+5aNpfu5M?=
 =?us-ascii?Q?Zd+gFxN0ENqfZrjfz+7FKY1oArJE4pbJ6eWFMdZx8pfuHxoCfYIJo3nVKeqc?=
 =?us-ascii?Q?PT97LpBEIqka7VVk7hpzi1oZNHLIkVd+UyNRt+wOhSM02RG2Qy3mNbQnKiQh?=
 =?us-ascii?Q?XEc79Lfyi7wMNsYY3khyZ8vAjjQrL0YJiw02/k5WryjM26v+T1J7oZ14D8QQ?=
 =?us-ascii?Q?84A074SFuHiNQZH9JCKFgEC7nn2Pv6J8uvcGJVTZTzgAkTthThuLQU8qv3qQ?=
 =?us-ascii?Q?T7ANBfEbkafNqrI1Q/GqK/Bd1x34BOf7Lfe0jXDoZwKZRCtBOc06rzXJtgCl?=
 =?us-ascii?Q?V9nlAKuF+kJU0rHfM29cCzT1kOcCbtvvZYVNt4HqNbKWL6vxuPH1lyQ3B+O4?=
 =?us-ascii?Q?uQ1D0cCeO3377P6At61LuGCPn6E/LtiIGXGHjxNsoKVhX7MvBLc0e6ufWS3D?=
X-MS-Exchange-AntiSpam-MessageData-1: 62iMxcKaxSiDvg==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75e183ea-8c75-4efe-a8f1-08df4db8e7c5
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 01:34:26.8745 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TPV9RwoKpcCaNF1y2BBT/4EaYp8lVQw+FTvaVpmU9rwnG3tCMhKnVYCoNws3uYp3gn5Cglpa34WwzqvEgowLzwJbpWYWVLHaHcsu74Qjys7Y/q7v9M/K3ORKrjq0N63ahIM9V7PzjelW1OGdrGuDHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10590
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>

Describe the two boot flows, the memory layout, how to build U-Boot for
the cv64a6 and cv32a6 configurations and how to prepare the SD card.

Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
---

Notes:
    Changes in v3:
    - Booting section: replace the example log by one captured on the board,
      which boots Linux through standard boot and extlinux instead of
      stopping at the U-Boot prompt, and document that OpenSBI does not
      print its banner by default
    
    Changes in v2:
    - None

 doc/board/index.rst                     |   1 +
 doc/board/openhwgroup/cva6_genesys2.rst | 179 ++++++++++++++++++++++++
 doc/board/openhwgroup/index.rst         |   9 ++
 3 files changed, 189 insertions(+)
 create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
 create mode 100644 doc/board/openhwgroup/index.rst

diff --git a/doc/board/index.rst b/doc/board/index.rst
index cc1d181a8e1..e307ce53a64 100644
--- a/doc/board/index.rst
+++ b/doc/board/index.rst
@@ -45,6 +45,7 @@ Board-specific doc
    motorola/index
    nvidia/index
    nxp/index
+   openhwgroup/index
    openpiton/index
    ouya/index
    pegatron/index
diff --git a/doc/board/openhwgroup/cva6_genesys2.rst b/doc/board/openhwgroup/cva6_genesys2.rst
new file mode 100644
index 00000000000..bbea96f10d3
--- /dev/null
+++ b/doc/board/openhwgroup/cva6_genesys2.rst
@@ -0,0 +1,179 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+CVA6 APU on Digilent Genesys 2
+==============================
+
+CVA6 is an application class RISC-V core maintained by the OpenHW Group. The
+CVA6 APU is the FPGA SoC built around it in the CVA6 repository
+(https://github.com/openhwgroup/cva6, ``corev_apu/fpga``). It targets the
+Digilent Genesys 2 board and provides a CLINT, a PLIC, a 16550 UART, a Xilinx
+SPI controller connected to the SD card slot, a Xilinx GPIO block driving the
+LEDs and a lowRISC Ethernet controller.
+
+Two configurations of the core are supported:
+
+* ``cv64a6``: 64-bit core, ``rv64imafdc``, Sv39 MMU, 1 GiB of DDR3
+* ``cv32a6``: 32-bit core, ``rv32ima``, Sv32 MMU, 128 MiB of DDR3
+
+Boot flow
+---------
+
+The boot ROM of the CVA6 APU parses the GPT of the SD card, copies the first
+partition to DRAM at 0x80000000 and jumps to it. Two boot flows are
+supported from there, selected by the defconfig.
+
+With the ``*_spl_defconfig`` variants, the first partition holds the U-Boot
+SPL::
+
+    Boot ROM -> U-Boot SPL (M-mode) -> OpenSBI (fw_dynamic) -> U-Boot (S-mode) -> Linux
+
+The SPL loads ``u-boot.itb`` from the FAT file system on the second partition
+of the SD card. This FIT image is generated by binman and contains OpenSBI
+``fw_dynamic``, U-Boot proper and the device tree. The SPL runs OpenSBI,
+which in turn starts U-Boot proper in S-mode with the device tree taken
+from the FIT.
+
+Memory layout::
+
+    0x80000000  U-Boot SPL
+    0x80100000  OpenSBI fw_dynamic
+    0x80400000  U-Boot proper
+    0x81000000  SPL BSS and malloc pool
+
+With the plain ``*_defconfig`` variants, the first partition holds OpenSBI
+``fw_payload`` with U-Boot proper embedded as its payload::
+
+    Boot ROM -> OpenSBI (fw_payload) -> U-Boot (S-mode) -> Linux
+
+U-Boot is then entered at 0x80200000 (cv64a6) or 0x80400000 (cv32a6) and
+uses the device tree handed over by OpenSBI, which is the one the boot ROM
+provides.
+
+Building
+--------
+
+SPL variant
+~~~~~~~~~~~
+
+Build OpenSBI for the generic platform first and point ``OPENSBI`` at the
+resulting ``fw_dynamic.bin``:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv64-linux-gnu- PLATFORM=generic
+    export OPENSBI=<opensbi>/build/platform/generic/firmware/fw_dynamic.bin
+
+Then build U-Boot for the 64-bit core:
+
+.. code-block:: bash
+
+    make openhwgroup_cv64a6_genesys2_spl_defconfig
+    make CROSS_COMPILE=riscv64-linux-gnu-
+
+or for the 32-bit core, with a 32-bit OpenSBI build:
+
+.. code-block:: bash
+
+    make openhwgroup_cv32a6_genesys2_spl_defconfig
+    make CROSS_COMPILE=riscv32-linux-gnu-
+
+This produces ``spl/u-boot-spl.bin`` and ``u-boot.itb``.
+
+OpenSBI payload variant
+~~~~~~~~~~~~~~~~~~~~~~~
+
+Build U-Boot proper alone:
+
+.. code-block:: bash
+
+    make openhwgroup_cv64a6_genesys2_defconfig
+    make CROSS_COMPILE=riscv64-linux-gnu-
+
+or ``openhwgroup_cv32a6_genesys2_defconfig`` with a 32-bit toolchain. Then
+build OpenSBI ``fw_payload`` with ``u-boot.bin`` as the payload:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv64-linux-gnu- PLATFORM=generic \
+        FW_PAYLOAD_PATH=<u-boot>/u-boot.bin
+
+The default payload offsets (0x200000 for RV64, 0x400000 for RV32) match
+``CONFIG_TEXT_BASE`` of the two defconfigs. The resulting
+``fw_payload.bin`` is written to the first partition instead of the SPL.
+
+Flashing
+--------
+
+Create a GPT partition table on the SD card with:
+
+1. a raw partition starting at 1 MiB holding ``spl/u-boot-spl.bin``, or
+   OpenSBI ``fw_payload.bin`` with the U-Boot payload
+2. a FAT partition holding ``u-boot.itb`` (SPL variant only), the kernel
+   image, the device tree and an ``extlinux/extlinux.conf`` for the standard
+   boot flow
+3. the root file system
+
+For example:
+
+.. code-block:: bash
+
+    sgdisk --clear \
+        --new=1:2048:4095 --change-name=1:spl \
+        --new=2:4096:69631 --typecode=2:0700 --change-name=2:boot \
+        --new=3:69632:0 --typecode=3:8300 --change-name=3:rootfs \
+        /dev/sdX
+    dd if=spl/u-boot-spl.bin of=/dev/sdX1
+    mkfs.vfat /dev/sdX2
+    mount /dev/sdX2 /mnt
+    cp u-boot.itb Image cv64a6-genesys2.dtb /mnt
+    mkdir -p /mnt/extlinux
+
+With the following ``/mnt/extlinux/extlinux.conf``::
+
+    label linux
+        kernel /Image
+        fdt /cv64a6-genesys2.dtb
+        append root=/dev/mmcblk0p3 rootwait console=ttyS0,115200
+
+Booting
+-------
+
+Connect to the Genesys 2 UART at 115200 baud and power on the board. The SPL
+loads ``u-boot.itb`` and runs OpenSBI, which does not print its banner
+unless ``CONFIG_SPL_OPENSBI_SCRATCH_OPTIONS`` is changed. U-Boot proper then
+runs the default boot command, ``bootflow scan``: standard boot finds
+``extlinux/extlinux.conf`` on the FAT partition and boots Linux::
+
+    U-Boot SPL 2026.10 (Nov 29 2026 - 01:00:51 +0100)
+    Trying to boot from MMC1
+
+
+    U-Boot 2026.10 (Nov 29 2026 - 01:00:51 +0100)
+
+    CPU:   openhwgroup,cv64a6
+    Model: OpenHW Group CVA6 cv64a6 on Digilent Genesys 2
+    DRAM:  1 GiB
+    Core:  19 devices, 13 uclasses, devicetree: separate
+    MMC:   spi@20000000:mmc@0: 0
+    Loading Environment from nowhere... OK
+    In:    serial@10000000
+    Out:   serial@10000000
+    Err:   serial@10000000
+    Net:   No ethernet found.
+    Hit any key to stop autoboot: 0
+    Cannot persist EFI variables without system partition
+    ** Booting bootflow '<NULL>' with efi_mgr
+    Loading Boot0000 'mmc 0' failed
+    EFI boot manager: Cannot load any image
+    Boot failed (err=-14)
+    ** Booting bootflow 'mmc@0.bootdev.part_2' with extlinux
+    1:      linux
+    Retrieving file: /Image
+    ...
+    Starting kernel ...
+
+The EFI boot manager is tried first and fails, which is expected as the SD
+card holds no EFI application. The kernel image is then read over SPI, which
+takes some time during which nothing is printed.
diff --git a/doc/board/openhwgroup/index.rst b/doc/board/openhwgroup/index.rst
new file mode 100644
index 00000000000..fe70360e1df
--- /dev/null
+++ b/doc/board/openhwgroup/index.rst
@@ -0,0 +1,9 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+OpenHW Group
+============
+
+.. toctree::
+   :maxdepth: 2
+
+   cva6_genesys2
-- 
2.43.0

