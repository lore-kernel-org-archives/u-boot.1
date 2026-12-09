Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EA3606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jsDq4o9d;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=K4pqljK2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 94E3060ADA;
	Wed,  9 Dec 2026 22:10:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eXbX7MPG_awL; Wed,  9 Dec 2026 22:10:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C7ACA60AD8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854203;
	b=jH2sSS1+gMcKdgitfgUI5+W1FZqDL/SslnHslFj9KvV3RAypjIwIgozokJ0CRoTUMePH
	 z4PdEKG92L/bpaBHGLqIYfwz1ofpwk3zyl72rDQq8X4Zq3EEpkHuaJCmVNCV04iwJLh0Q
	 iIfqIrxzw1z2Q7Rd6Afg4dx/ejUpCvlFeLj6TxtkOEtU6qtVGeZEKR0LZi8ptXm+XdfSa
	 7LB0MTaiS9kx3X8p44YXugnho1Fy3WB/ETOzmuNM9ptIonUi6l7OpGqWKgc67sBW1Gs5M
	 W0kqm9sh2K9/Tn6reJNhJnB+qgYtEcX5Ww5Fm/iD4/g5fd99efKLc+HzeJN9fFNB8Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854203;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zj71ed5xnn2jxC+Hx4fOq51uJ00Ycc8tWrQLzQiUdfM=;
	b=XGr530utoWdfFPqEHI3CDUhfrM51AR6+ewOiSoSxrDoGBsnEh8Vvx0qPNyow9SaYHQKj
	 DYH/Mm2pI1gCHEvqZZdWmut3o3CK9Uc+w1CMJHLDpuQNuBCxEoCPNlNiTRA9DSv0WL1WS
	 stTLDZDeXOMC/TC5g7Awb+qaanlf9ahubZRGfUjk5qytzTu+6x5aUkqzGozprGPuKf8yT
	 tab0zKeJ0PJ0GyyDHdhMcSJmjR/i9e/+pUaJ1t1Xvn0GlEWCw3qGGt+ckL+YgoXisqpf4
	 N8dsACkrWeh0r1Rj131l/KHWeeZsHse3SwaJ53xLvchwTf/3FBKVmGGkNGhrETiLBjQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854203;
	bh=zj71ed5xnn2jxC+Hx4fOq51uJ00Ycc8tWrQLzQiUdfM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jsDq4o9dDAQpmvyqKQUuGCi0OwiDAhOySvtPS1GdA7nIZEakae67B8GqtCqTdT5M/
	 6XyzqoXWCs9F6q8oM/DzwtnshhNMrlCYzEUiUlkC5X/RqoCWdo2aGTCAihXU0o44tj
	 iMJrRhw39D3AIvQ3Wk+Na8DZDDWOFEQGwCtIhDkTlzGJRqe5Zn1+9yi3vvJZJKHfQm
	 I0frDxAR4Pd6KWhlJc6guPM1hqQY5Sq+zSkqyrJrtEgsE7CBOdoSBWgBS4YDkFNKK+
	 72R6WCSYI1JIXU9s40nu7WLD9iXzvZWtYuzqQEm7vEtVeoChaX4uYNs8PslNcqADro
	 Hw53PJsQVuTaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7ACA60AD8;
	Wed,  9 Dec 2026 22:10:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AACA425E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9105A40C4A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a-zs9_q4JaMw for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:12:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 86C6E40C1F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=K4pqljK2
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 86C6E40C1F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:12:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zj71ed5xnn2jxC+Hx4fOq51uJ00Ycc8tWrQLzQiUdfM=;
 b=K4pqljK2R1sOa/M0BZ/hvUPWHMtdgxYLF8pRPmYcLWeJizaS/Jycszdg4ZFj5qWwAE8nLosybazsGDLtt6JIYhkJfHC6QWbZDTgsJmCPPHcS3iP+glaO4RUbGWJErXMesK+PnI4Q4yzkMX72Pny5Lvjii3R5/lXDG3BW1xZVVRKeFx579BFVf+ZBwBqzjEVEgOYMQvNzS85oDSLaGo8PhyuiDq33/pSe45+cUTETPApXyCMpqvxJXqa51fYxci2b11qhhqTT2TcZuBsmM2wl5TR8jVxRyFUPAi2m3kNh2U41y+AVyK1J+I702frLoCyJ4DhgEBXVlOKow08T1moZtg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by PAWPR08MB9830.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:12:43 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:12:43 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>,
 Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Alexander Koch <akoch@initse.com>,
 Michal Simek <michal.simek@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Mark Brown <broonie@kernel.org>, Quentin Schulz <quentin.schulz@cherry.de>,
 Cole Munz <Munzzyy1@proton.me>, Boon Khai Ng <boon.khai.ng@altera.com>,
 u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH v4 2/9] spi: spi-mem: allow odd len data for dtr reading
Date: Thu, 10 Dec 2026 00:12:15 +0300
Message-ID: <20261209211222.3871071-3-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GVZP280CA0057.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:271::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|PAWPR08MB9830:EE_
X-MS-PublicTrafficType: Email
client-request-id: 87872201-90c1-4a78-b196-7c767a10f898
request-id: e3774a03-8503-4482-0210-08df56392a03
X-MS-Office365-Filtering-Correlation-Id: e3774a03-8503-4482-0210-08df56392a03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|52116014|7416014|56012099006|11063799006|261009223027099003|38350700014|921020|18002099003|22082099003|10067099003|261102123227099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 4HDbVZ1A0R2d5mve/7FGbznQOWb52aI07zccEWblC3aaStjSTeZK9RLQmhvLx0CNcqZRtpr66I8anDhXQWQ8Qfi2qLn8LgDNhVhETG17YeqUa/Ablk3fwA+zLQpbbPwr0eRDqmld4hMCz5XueIemadDmVjKY10PcwXUiykNQ/3mswgqq9M46fgXsNbqQ2uZ0ziw8icrSWbDloE3TCflErqRDExbsNMJyDfYi3mEBh6KTHdFu8eOUVCMOf1yztt69gVAeSDVOQe8SjBq/XnPWeigVJkaSXgcEi2PdqQefJVP/ZKfzVJDpFQ4Bu4raymTdfJ2pmpNzeplgpssCqLE3XT2MRs889VHxx0HyPqj48gMH4AHNReBCqyZTyruKAk8zkYMmAV15YrJ154UN4r10zZg1M3Py4Lyd9Fzn8qhbmeguX7pRM25/CLfjuYVAdJhHNpB7+2PMPFM+KUC9JqZpcg+Lh0kujAOKcOpaO9ComeUiHCA937nkJYXmhWMLydBRbRXentrOqi4zgjwEnm1m+/dNr9RyBEgvTIWbQrZU+PVId0E140XNLthpzmey671lqCj/DOKMYReTkcgP+fuK2oFCJj9OD7iTBsRx1DeSNjzMJ//INWoHCkpVE2V66DQ0072yfMTkYe7j3Yi72oNrsxq2dppwUkvVmrVJN2Eq/iSx7ENyzU/sIuSE8hoKaPDiwS/h1/oazE4n23tQNlpR8obZ4+/QLnrrQxIbFJdizn4uEXKfSFlnSLreq6tMc3A1
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(52116014)(7416014)(56012099006)(11063799006)(261009223027099003)(38350700014)(921020)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/AG9nP4UDrJoGt6ZsiqQwzKWaoRIIBcnUCM+t2lxle5qM1V+h0zyJQ4wJEeH?=
 =?us-ascii?Q?0FIT3t0OUEtytG4tLMGQbg92bxqOrbwJCmBahInLVkj9NSiEUqQi4Agxet9i?=
 =?us-ascii?Q?7GkHgJJp/dEdjs9ANA53/cH6Ih7hhgiOqNHWKYV4qJjOZBajUkBRuA7r1MIo?=
 =?us-ascii?Q?ouXjxa0ejhek8CqBpZEUVs1HRwSgenIQ56SzMxCkz3OgVr9iRNp4DorAj4jn?=
 =?us-ascii?Q?NRPeubq5GBd65Na46Et1kBKgBKzwxSGV/ZhMec1FU7e8PhEoQmwtrG70J0GJ?=
 =?us-ascii?Q?J/o8XpVGS5Orp/j9CCuHPZapSFjDaTxFQA1Q3TCZl/siMzpJFfpQdtpaTPEv?=
 =?us-ascii?Q?z40KO0UIdo+xFflB6rB+iQygP2thx/ftXr1Ool/djGvej8hqoLYv995fJhut?=
 =?us-ascii?Q?AU+XHK0BpUrr4fst8RDjFZlTx6yr9Pc6jZWvOk0u12px0ICAMGiW9iNHu2Eo?=
 =?us-ascii?Q?3haJvjMtmX+NOWqN9nREx+imrkY9s2UYan1gKQxaxbgA2/gHMvSiBQIhysAG?=
 =?us-ascii?Q?jXTEEK53yvwuaoYZhL+MRz3SftKd8Eo3772K+SfIIVLgCaBo8D/wyVs/UFyh?=
 =?us-ascii?Q?rOF4A6N+8MZy4+pywzty0bLDT9vLVSPIxW6KGrXwl8keSiItvlGegH5IyRy8?=
 =?us-ascii?Q?g2YUTIPDvpsEe58quVRCcZiJV2iPBys7c15SMo8AopRjVzOXyZfUnAjIND3n?=
 =?us-ascii?Q?KJWuTK7bUTnarNi1g9MdPB+W6huacRMEeO0oWmd+LgZ3H8T2FR4hmgGUePSH?=
 =?us-ascii?Q?9vUFT3vPEgP3HsZZFNFUjrJSut63NBzWMlw22bSd5TsUE4K1XppdzW9JZwUG?=
 =?us-ascii?Q?jl74TLhzu5P1zajoZYvzSHUP6l3N5DBQanflKV6JATbJD5p1oyNjU2Bs+U34?=
 =?us-ascii?Q?ObUIXc09syvjcDN2RgfN7Ydnbi6PBYbJCr6q9376LQMuv/fpqxxfsVnDhFbz?=
 =?us-ascii?Q?iEuh7Gn1llGfYpDEjFzbfzt39xqYUtA0XkaSclIqhxMZjFWZRCAwXz0RTrOK?=
 =?us-ascii?Q?SJDSQVgZEGqb7mO3OLs2a2pnWOz7DVW8Jf6VJhPsyytzbKqNztkW7c+DCUdK?=
 =?us-ascii?Q?4r34QXNfwa7SDYSDtKG54sd5tNsKqGLmYWH38yfjpIQmDbpHxAirR27JbZmq?=
 =?us-ascii?Q?DHDtiJ9RqqVbzSJZ6BB01TqAukG6o8LX5v+Roe8T+jPq4ngG5cxW8cYkhcY8?=
 =?us-ascii?Q?x435k77wqZw3/Zn0WIp0Cv5BE339qsi0Ov3lhnpuefMaCMu378Tcke64aHms?=
 =?us-ascii?Q?+FuovkNTEpAgsnJUmOOulq3nIA/1qVNm0RVBJ6Avj2Uc4AXOz7hjsek0Z6vR?=
 =?us-ascii?Q?T5ZKe+7uX6iycjsdqmLd2s84HH6vzuFCpaGtNTHPZUdW1DNzHNr8aQ67+yFe?=
 =?us-ascii?Q?tLDf1XzOtHSjKvCZmi8OkHrWiNVkwrfUKBY+bweaGPLMj8IsT09JVMFMejiw?=
 =?us-ascii?Q?UWe5/IGbtJQNEIXRdT/fYmXFXLzQNY9D+mFbAMaPMHxNeR948P0N7PC6aAAj?=
 =?us-ascii?Q?Bzpwg5RR+jRYSNtpP2G3+zobKRpFpC+wOsJFNT9tGskT2U0myJMLHnavuXaE?=
 =?us-ascii?Q?fOtCZzVczadZxFhtylcbYUGvxFm2iWH6WDDNX/f0b9V8d/3JA9qsvRdQWiXC?=
 =?us-ascii?Q?UGPw0V0r27GBHCEtOH0rdTcia60rKnyh1dkUj8loNevzbNngnVYt8GIX1Di/?=
 =?us-ascii?Q?usHR2hES63C69a6M2eCTvDyfFcLhsu7LyYyF65LNIH2C/QC/bphOxyAK9+lq?=
 =?us-ascii?Q?oy4zbLZ3UP0g5ZWkJPoaO/qlwvYTvVY=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: e3774a03-8503-4482-0210-08df56392a03
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:42.9653 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PJn9oUpF+YOwbADP3PhMkOCCDVE5NIW0qWVu8hGpZ8Z/Ua7OT9TU0Ra80c2yB+V9JLTvUOMCWN7EACVYx4ZHIln+x55lv8GUINCNWSpSNcQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB9830
X-Mailman-Approved-At: Wed, 09 Dec 2026 22:09:54 +0000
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

Commit db58dc5438e ("spi: spi-mem: perform odd len check only while
writing data") allows odd len dtr reading. This patch restores previous
behavior for common dtr/non-dtr spi_mem_default_supports_op() function.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 drivers/spi/spi-mem.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 1c23f3d8843..b911134bfa9 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -193,7 +193,8 @@ bool spi_mem_default_supports_op(struct spi_slave *slave,
 
 			if ((op->addr.nbytes % 2) ||
 			    (op->dummy.nbytes % 2) ||
-			    (op->data.nbytes % 2)) {
+			    (op->data.dir != SPI_MEM_DATA_IN &&
+			     op->data.nbytes % 2)) {
 				dev_err(bus,
 					"Even byte numbers not allowed in octal DTR operations\n");
 				return false;
-- 
2.53.0

