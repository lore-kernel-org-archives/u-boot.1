Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B31606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rX5weh62;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=Chv2G09u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD5E382273;
	Thu, 17 Dec 2026 13:33:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K3d_kue7euR8; Thu, 17 Dec 2026 13:33:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 188108220A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514405;
	b=hsBWeC8EjOG7Ee1Mqc9IkqwOVsxZ41Ro5861L/eBxEGRWovkIDVWl7wTesLEKg9CsDRx
	 AcTwB7U0AlFzXYbtb68Rchx9jys0phBd6/aP8h88XU4UJjJ1nZMDy970RaNZr9tjhH0R2
	 XsniogsK1bX2KWQW04kXivjEmPO/aO8uKjwXTrm4mt9o1DeiwdsdRa4B5WLq3TzJU9jHx
	 irEts7p1v2nA8St16MQ6kRNE3A48o0MEpw0TSvlYr3ZN5STgSqMZEYNlFdZ/dApneLtMA
	 DVN1E+KPV5ch0rQ5nNEO5rZBMkdxaB198vrHsRJfnbp1Ei1SAYfCAZRzw/IWOFQQfbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514405;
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
	bh=vSd1iTufQeJiRB6Mzx6AAkbHMf1vnMHrdlL16zRfCWs=;
	b=TXchbTCLV8VKBvSF3q++BAobb1YFEBJnZU0j1aMq0ikwNT8WyAm2SlhkSKBMyhQ0KL8U
	 OBMzC/sgzztluZreLtraVYvFehIxpjd1c9ACjlnccGimsfhTmyKTASWXES7xBKpfS5XoE
	 FLaeaM5He+fzgRkyQZdTKvOnT9XU2J3GRsn5rMIga2yhPfMOBdmdoVLu+Ily31+vi0Tlj
	 44kKYXw5n4OCpi1QQ3FS33LuOD0ADVZ3pOsobECPBsRZpGU9Az7cFBzXTzEXslYP9q6KJ
	 6OWNn+miAVgrdSCqWKV5l87SwvLFx/56KT01zs9kmsnUM6Xh5U7l6uPS28F61ThQqHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514405;
	bh=vSd1iTufQeJiRB6Mzx6AAkbHMf1vnMHrdlL16zRfCWs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rX5weh62GRL+pDBto7O6p9g80yWvnmPLbhVV6urtMkqzMBPOWDuHkBjHi4mr7LQWQ
	 0aj9orbFS3zFPKj51DUL6M/9iiOhsBBwSryu4DWlICU0uoNsZj9Jf3NQMoiJ5n7mhG
	 burk6C2lFKOrBaQucWhpmK3ZMUDtnhIAyXcc/Bi5ASYv++Ed/oCBCPuy1da4g+gwsx
	 Wirs78dvvMT5ONJD1h9k48W7fdzE/2SnpPtFHpfS74fkACPVv+z1XobFivZgp+KIaJ
	 8iE58YpU5xmlN7mGO59ACb7+GOXs/OhQK2cnrbFKFH+5nBmhjIuJ3qFxtapfPv03kr
	 o4+gRKKscQE6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 188108220A;
	Thu, 17 Dec 2026 13:33:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D172C111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2B4A406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AOKq56S5SMzM for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5E3464067E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=Chv2G09u
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5E3464067E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vSd1iTufQeJiRB6Mzx6AAkbHMf1vnMHrdlL16zRfCWs=;
 b=Chv2G09uUHhaJrnfxdBPYjRFyDqBRyVv3vIf7Hg7FFYxT3pTPu9E5k8qqJeOD4V8J5qz+plLQfz2CrP7mn1jyOdibfeeDuyOSzFlVrbkIbOH7A7ZL8etEKV86vZNgSgS1aIY8K2tdbZb2STx3pP/DboJ4jxVzekSDTgByMRDIBIoDyagIFqF/9pOnAfTk1vNE4xYAi2NxZe52QC93cgqedhG8IKFKWjtr2ByhQrnPaD/zIAiB4r0QDVYu/yb0aUlWjSF5xVcJcWsjEVczFy8tJvA7hN3EyGdDk6fSi0iYZy78FnxvM5sPViXEx8ob0oAUqupK013WXfImpTMTUqNXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS4PR08MB7407.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:16:19 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:16:19 +0000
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
 Zunyi Hu <roberhu001@163.com>, Mark Brown <broonie@kernel.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Raymond Mao <raymond.mao@riscstar.com>, Alexander Koch <akoch@initse.com>,
 Yuho Choi <oss.patchbox@gmail.com>, Michal Simek <michal.simek@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Boon Khai Ng <boon.khai.ng@altera.com>, Cole Munz <Munzzyy1@proton.me>,
 u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH v7 8/9] mtd: spinand: switch flash to SSDR mode just before OS
 start
Date: Thu, 17 Dec 2026 13:15:46 +0300
Message-ID: <20261217101547.4063930-9-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261217101547.4063930-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM0P190CA0001.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:208:190::11) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS4PR08MB7407:EE_
X-MS-PublicTrafficType: Email
client-request-id: e8b2b921-f994-4e46-a6bf-2c61f18937b4
request-id: 993d0e99-af7a-43f7-5320-08df5c26cabb
X-MS-Office365-Filtering-Correlation-Id: 993d0e99-af7a-43f7-5320-08df5c26cabb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|52116014|18002099003|22082099003|921020|38350700014|10067099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: PzRGOzPhsyKZ/SJUtRWDrNpcHNNS5oaaDencQxiIQEwN9tXEXAxP2PEXW7XPqBlK+05s2Dw2rbPGSiVAqMov5AnVlbj9STeW93A/sUSRENU3FxMm8Srn8DykWOMHO4nu+3jwe1l+1XXSScn1OlY0vd6yec5KH37Uipw6FdSACDKH17dz9OPU8vu8m14KnKFBSiA/TdtjPWFh4ngubhvhqsU+NSM1w+9lb4LmS/RGb5xTJCHTHN4a69ljUsdYhTvMaZ52I95mMHVCTQ0/vGyGCPGJcpDax7dmraEn67tj3zdAv3GmRkckMCBKRJ/qJwekA2FYwMikOwJmffB6ert7bCbHBNelD8ap276zXhEgx4xGSzpEE9U4whtJRSYZs99GVq6UquObPaIlydULXoOBNet/ymR+y55PsgbV9TpyP7l9c1VTV9iudGDet3WAH3aPj02rWxv4lF35aw5/c4kT3wywuV5yC8+ZP71+57Mkn7T0UzbdHuNNTXUsK6nmnXqL9DGTlEAJMccxHLa0KSWedC5AFz3IHijbbd8ew1ZN0dTjM5YEu/QPL8ijVbcdbCDz6U3PxPLzAXQPYiKxKxHNc7GiJnlGavgdMgbLNWL7MVMDi2BvE4L1mqUesKSizayPO/RujIN+09Cer4mR2Gd3+mBJZKvOzVEiDkhsbKNLIBJgdAZA5oPQ2Y8vdlIKS/CDQCVanre8vc8UqpGaA+T2iDVOK9souHtaYZfeaZzJnDTMFT/dJtrAaCUaGHJgmFcG
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(52116014)(18002099003)(22082099003)(921020)(38350700014)(10067099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?anz/MzIBOUHZNQkiH0lgi089/it42ovTzRT2H+ZvYk5WwxjZ9KratR0jCaYG?=
 =?us-ascii?Q?tDxTDrX56rJd3zat8a4HSZbj/rUvhn2tTWrTDGsjWLHamSkX7RqcowiDiF+K?=
 =?us-ascii?Q?h1uAjjG6V2oB1etdAMUmr3cIZLFgMf5yF6Zt6vSOIb7zfmCDO+1QfalVuTSj?=
 =?us-ascii?Q?igRz6V/sbA3Ifh/PKCFZYxgc3ik2HyRAl2gjiSUsMjB4laOvZrSjeyt7SLRG?=
 =?us-ascii?Q?OCStoQ//+fnIIGnJ7qb9XW91CnrswZxqjKY15XtnOIodGVlga+KTVT6TV4rX?=
 =?us-ascii?Q?z2suBuSDiemsn8oF238mioScgcTpiaOr7dLn7CpuEnTV0b3SZKhS6UuH+1MC?=
 =?us-ascii?Q?W8m4jeDL2Decg3V+H4qgWFqcHfYGVAcLcZjPAdZHQBkRk/YknfPCjUaOMtYW?=
 =?us-ascii?Q?arycuLYBk9g9gjtFREcCzk25bLuaYzj4jkm6gSvsPRq4oXNxcO2MZIYH5qt8?=
 =?us-ascii?Q?YEJZaAfUoHdS8U/k0uDXBifmt7yQnoVv0hCcoM04lHcZxNIepVpmcI70sy+Q?=
 =?us-ascii?Q?xHAJ7IAteHH33pJbHu/oquQbY3+zU59R2VxImJi2d3hyty+ukEP4FUm0xxjT?=
 =?us-ascii?Q?B5eDZ6UruEd8vRBwMfvAZkLmcxkVIYgHHNzL96zA99dgogsWwffsDMC7KzC3?=
 =?us-ascii?Q?D1XsJhhOhOBCGLDzDRuxdMZcTPLJgUV9zZxtRB/lIaKiwZhOpCe1xVs7dtQW?=
 =?us-ascii?Q?HQHwZWq1Uxcwgdmv+L6IQ5H2WxhF1rMjcI/25MVoZ4CLlT6+BZn5lqZmgSol?=
 =?us-ascii?Q?RZlH0TwueHbRIpzalU66gfU7py2EBEH+656NEqIJv42WZ53gSwrXF84ojC0T?=
 =?us-ascii?Q?+K4mkGfSC2O2extjwYHtvox/KWpMKH678zwOZ1SPjkrUXVGCaiXO+KdUs0/1?=
 =?us-ascii?Q?RYx4mTi4SWDqtE5E8EFWfOIuf8e1qNPcNryMlTtGI0zclltayjIvP4deOmzQ?=
 =?us-ascii?Q?9Y0skJ3VV0cy6WMWyCfFR/DeuBf/XYHpUAX5X788B8A/nscQZzQt5O+TacVQ?=
 =?us-ascii?Q?EtqZpdOtqAghAS1uPZw1LgQoRZQJrVtnFQM0ygfoYrrssMUX/VjaVHVBW40g?=
 =?us-ascii?Q?rUJfWjirn0HXJ4DqZJgLi3lclZ+3zlxR4lxIe6lAxGSNV5ZjpClvLm+2CpVs?=
 =?us-ascii?Q?N0t0AImOUbIrjB0prS11X0zZ4mjDvyDAm7appNUjz3rxk7QvMspCnn0nY1qP?=
 =?us-ascii?Q?IMzKz/PDbITa6wUkamCpuq/56PL5wdbqdaxvmJ0WJKK2aK1vjaYUbYQlPmFQ?=
 =?us-ascii?Q?JeBv0E/clQSgJE0oogljcTII0y82OW5lFqAhDNoiW7GhVx0z0wGp0PnrTuFq?=
 =?us-ascii?Q?fs175pqGcwUJJwseFYvbKK7lKRyZWNgkF5fWlilcBLX8ZUt2ZGMVBXoE5zcK?=
 =?us-ascii?Q?qRThIHC+pB8oUgAn0iIOgNfxoLtLIaoMMSMAecistb9PURT09ILcf5UJ1Elz?=
 =?us-ascii?Q?0pG97WfJG91LA397eF9TPKdNZTNNPfbj+VXPulLqhNGuHxeMRtLg0G9yO2gZ?=
 =?us-ascii?Q?mI8aMDJ3cT7mJJhR6YItitxHHzvi7/TzHOTXFFovz/bw2ltN4Q5s4yRyrqyi?=
 =?us-ascii?Q?a+nh4fcs0xKeEztrITxKAy/Wsd7pDUrON2nHqbA9KvA+iwihBU3H1Fwk54gK?=
 =?us-ascii?Q?n/jzCjYqX/TxvdcgQL4v0RKiVYQvqm1gDm5NAX7bdIZg/UjukXsxgtz8enSx?=
 =?us-ascii?Q?qf004ftgeUSFV5JnNMFXaj5MNo/mn4JYwWetNhR4d4OF/FZWAnctI+JRA97K?=
 =?us-ascii?Q?1Nadjwm7Q/TIs4df6TXsVjEi3zLuEds=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 993d0e99-af7a-43f7-5320-08df5c26cabb
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:16:19.1112 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FpmMWjkK+qaOtAGthW55XW0lXHLM/5VGpuVbGabzpmjxFgyhI8drzgDR9ZHTxOs6kMFJ5qxSKx7l+1hVeTGgfZfJ9JSmNTAKnbsATOGhgGM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR08MB7407
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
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

Some flashes (ex: Winbond W35N01JW) may switch to ODTR mode.

On initialization, OS spinand driver expects flash devices
operating in SSDR mode. Thus devices operating in ODTR mode
will not be detected.

To fix this issue, the flash must be switched back to SSDR mode
before OS starts.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/mtd/nand/spi/core.c | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index 35bb9cc4fd1..6a2fabad8e3 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -2136,7 +2136,31 @@ module_spi_mem_driver(spinand_drv);
 MODULE_DESCRIPTION("SPI NAND framework");
 MODULE_AUTHOR("Peter Pan<peterpandong@micron.com>");
 MODULE_LICENSE("GPL v2");
-#endif /* __UBOOT__ */
+
+#else
+
+static int spinand_remove(struct udevice *dev)
+{
+	struct spinand_device *spinand = dev_get_priv(dev);
+	int ret;
+
+	/*
+	 * spinand OS driver expects flash operating in SSDR mode,
+	 * so we need return flash to SSDR mode just before OS start.
+	 */
+	if (spinand->bus_iface == ODTR) {
+		ret = spinand->configure_chip(spinand, SSDR);
+		if (ret) {
+			dev_err(dev, "failed to switch flash to SSDR mode\n");
+			return ret;
+		}
+
+		spinand->op_templates = &spinand->ssdr_op_templates;
+		spinand->bus_iface = SSDR;
+	}
+
+	return 0;
+}
 
 static const struct udevice_id spinand_ids[] = {
 	{ .compatible = "spi-nand" },
@@ -2149,6 +2173,9 @@ U_BOOT_DRIVER(spinand) = {
 	.of_match = spinand_ids,
 	.priv_auto	= sizeof(struct spinand_device),
 	.probe = spinand_probe,
+	.remove = spinand_remove,
 	.bind = spinand_bind,
 	.plat_auto = sizeof(struct spinand_plat),
+	.flags  = DM_FLAG_OS_PREPARE,
 };
+#endif /* __UBOOT__ */
-- 
2.53.0

