Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AC2606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jVMckFWm;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=uCk02SXC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DD27411AA;
	Thu, 17 Dec 2026 13:33:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pl8JjFp4HPmA; Thu, 17 Dec 2026 13:33:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8523541177
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514399;
	b=SMhuW0rq/q+vqCwr0KH3GgH3CBQ1+Co2RtiIvm7Tz3tgn+pU4NcORcst6GfXnt+TtVaq
	 NL4ZPKdqtLNaJTD2ZFzNmcMQMFaPgONz4GOVWNeeUlxNgLaSXVcmnUyzBFdegwP8/Eiiu
	 boNWKYfr4q5wHiNd2PaPvUJG872EGzVhQwvmGigX9KGtKAhz0OAIzhOyFaHCgmezk6cdz
	 924FT70baOjhWGVSoD19wOVV395dUAyzIHZ68tINRR2817JQh4Xji75jW6e1Y17IVN0MX
	 ouK4D65dZGCIlW9Y4CInrXbhtNlRaXcVu0onDAKBYLE+4VPbPVkDazhsyqpoMzUO5HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514399;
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
	bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
	b=e30cRtZzNLjQcaLzFT1/ptsBOq0JcBRo8TIpVboYDPrYg7AamDPgpoDhYeZcgvt8oIg9
	 kY+cimEsj9aCaY+UAkjvy/mTdxpfmWUxdds3BUgAWNzBSRh2T8CfNQNEn9pLDuMgxlmpg
	 HQRaH0PEsdGMj6M4sHa4wrG+teSowYNXw+ossWvvqIHvEZvyMT0ts8Z4q5gQLyiDwymdR
	 yO1GprsbsHAkWAYPZ/XeNzuLdn4i5+uBqY6NH8FqUNSQhigIM/8wUwAkoKwTAKl0NFlFf
	 G7k0W+eCGwX+EWfrMLgNLutO1W8LsdjD83UKv4KRPS/CitdBg+YzK0AeIo68kZTU4lw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=iopsys.eu;
	dkim=pass header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=uCk02SXC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514399;
	bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jVMckFWmiPyV7tMoWNuohLKdG0Y0y1Jop76mErn0od8olz3kPoJNd0Qg54FW+CZrz
	 qgQt1SJtqQxo3h/eX1Ek0T5bdwllx8lWyIfM7W60jeWnlEifG3nZTyi2kuolNDYGA5
	 6vhqLb5G0E09l49bWs2RLHp/xGvPbMQ0Gr6LVoaqLXgDyCSnKYCqKA8cD8X8fph60B
	 Z9K4aD99Gt8u6+bBQL7hp4xdfGBS1uYhonXHZYsK7oA4toJ1eoq6fudo57GEb86jO5
	 rmcyLFOQTIjzAQ08oPn5yyw04zve2/JdFdCCr2MSDuubCmz4g03toKmz0UPm3pAFWE
	 uQbsRKE9CF8jg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8523541177;
	Thu, 17 Dec 2026 13:33:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 49C08105
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2FF6F40F83
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7wYzOL1z0_eC for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 59FE740F7A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=uCk02SXC
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 59FE740F7A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pK5aVgfpG6XXq+/PJ5GFPWmHg/kz91tfUVvI6gTmzSg=;
 b=uCk02SXCP2K83rRFSV59eHeMzThLpKSPKPPIH/KjoL9qM/coFhSy1ZMvK5ZU6KC6PiUuK1ptCNHpQ8BqpIpdec56rBerquereFd47a2gE+Ls72Eml7J91gKygRSVmjh0DRPUyRd5bTm1iE3ntC0ABgYO5gznCJ0yF954emEbiHJTVfX4/BXfweaTOpwd56ngZI1bowtOYYkSPRi5RkTbI+6WPQ6OgIfFiZMpz1eiVkop81cm3vyxKK8oEnm+o1Sv8puw2IuT+/ZjzrBIucg94lVhrYTegRHt4/Xyte7QFnIWned+x/kwUQQ1AJ/0BXDxZyYUOHe1EBZXKy+Km9ciQg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by PR3PR08MB5641.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:16:08 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:16:08 +0000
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
Subject: [PATCH v7 4/9] spi: spi-mem: Add a no_cs_assertion capability
Date: Thu, 17 Dec 2026 13:15:42 +0300
Message-ID: <20261217101547.4063930-5-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|PR3PR08MB5641:EE_
X-MS-PublicTrafficType: Email
client-request-id: b6cb886b-e1ce-47b0-9ba5-e503bf6fcc6f
request-id: f6ae8304-7eb5-4cde-f0ce-08df5c26c417
X-MS-Office365-Filtering-Correlation-Id: f6ae8304-7eb5-4cde-f0ce-08df5c26c417
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|376014|23010399003|1800799024|52116014|5023799004|56012099006|11063799006|261009223027099003|6133799003|921020|18002099003|22082099003|261022075727099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|38350700014|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: GaGDfpibnuTSqJIAsIRQmOHt/zj2xDf5r+R9P3/6b5JuR0btier2nRxaDES8iZJZXChF1VMpi+c5sZgxwhRqjin9BZq/16+LacCrLlCKpB5NgFhdL1pXFQWJqZiRdWCiNeHpNp4yI/io+w6Gg8KlxWZHsoQtYbbzkVcMljmDv6tSSUTZF/3WyJ9gR/Qp5f3UQUotvEQgsD7Mr6zQJ7T7+SkubC8QNk8z/hzod7B/4tECUhYNnjFkQJSpenVbKaoenjTSUmgt0iLhK8BdHeQRQzewCUi5hUffuuid2w9nt8D+xvT0rDjmQdsIoXkL6H1JAhEViwD7yQKedJVkUO9zqzt6I9NIc6hVpILa/SQlTm8kFWyNx/siXph3Qujp1yq3cdvs1SIPnLlpSvTIPbFqwtSfyvhZ5wq78MS7Vx7VEmeSFn4BtDKZs4iJFlIucN8sGlBxW5gv0tckObQQZVH12KcyzT1Dzo0fnHzKGs63kCHI5K9jIf7S1ffj5cwV+SZsjvRNJMTLxdNsvTI7LfW+oBBQnaT/78/xG3N21S7ay0TRDa//svmMFUwaNeEv2EkNm1OCSDO23er/90UQwsVaUO48IxvlIclIq+0CKy7yWZvDOKnlPJpJdeutn3XvxmQ/mg68X5lEPte6J62gZDrh0NFdtaU6jFWUoIccEvFuDZcO8clKlMntrdJGyILpsjhsr43l0pF3cwbgsUoVOwZIN7yNXHAFEllCOc9TEktjzkKPpMZnxoIgpl2voIsCHl45
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(52116014)(5023799004)(56012099006)(11063799006)(261009223027099003)(6133799003)(921020)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(38350700014)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?W0K+B/J8qYjjYxVINZlKkpKxdprK+5u16pP9zpIPqrBQl/l4RCF6z7BU4a10?=
 =?us-ascii?Q?9KW2QWnpdTAhwQLC8apJiuuU3aUQl9FTvF5b1pLgEj6nN0CIkSGIHn2/CMKe?=
 =?us-ascii?Q?RN4HeetJ6a2bBnvLEgQ6tTa9NscSdhTtArzJ1iXZ/+p9/oTGoFR44pYoCFZ1?=
 =?us-ascii?Q?cvlkuwtv8wpuhJchnz6DCjFEvlgjlyf7bhsRKioy2o3YoVDGforHwOy6bjgS?=
 =?us-ascii?Q?4SYVds9nnV0kT4D8uxyLa/5CI0OrHyJ6spdn/k0Nqd1M0k5UMYoMn7WmzcWA?=
 =?us-ascii?Q?FhSI1wzHHihPAbtL6K9Si/In0v+SJvYLXCN3XX1c1QtkXkJD3fjWBixilxd0?=
 =?us-ascii?Q?B3YpQTP3iHOorqr714NC1Q29T/nvRtMZswlYp6J9uVB+dGJSVYA4JyxZuKfz?=
 =?us-ascii?Q?/Dv1INjWYXUC+fPPLtNPHrgNDVK/aOTkrlNf2AyLqJER94in+0rYXpuMGhWt?=
 =?us-ascii?Q?7tCXF+QJs26iQkAedq2HBiojIWO1Vc59wJJ53CphACx9YLWmAfX4kyqGGZ66?=
 =?us-ascii?Q?tLumGETFoajZeqzS+N/lIlgSbQqAFd8hfCxqb9RgOoWe6o32Ua5Z1D20Aw0K?=
 =?us-ascii?Q?1CCho0GrWkEcaZFJyVYvRCjegCw9Q9A5SErbUjr5liJ6PVpy2h/qNZWhwtTF?=
 =?us-ascii?Q?F3rDS65zTbqexa6tAkH8hcm0bBMSRV9Z4xPUDoRCOyfcD+YK51pisHfKFyhu?=
 =?us-ascii?Q?S6ZR+Nb0lBTIe8avFJeMuoJAM1CcVUqz86kiiTO6P3QhAnaIVmdO509DjH2y?=
 =?us-ascii?Q?Oni9qpeq/+igL9M7/aEdX/4E5RcgcBOMYaSM5joTM8OvGd0ELKL36YiRj994?=
 =?us-ascii?Q?XGQgP4K1CWNdGLKwbI5xYb18HmHmAnSbzW1l1dDYpbpTJ3TVi4QDb4BpXDsJ?=
 =?us-ascii?Q?ZXEVnSDYzWagoUW7ONlNmG9O+KKLJOqvmsgxA3b3hhEOatFsF2btUY6nsA0V?=
 =?us-ascii?Q?MLu9Cis+8kh2/HBXZmPfMWc/33gWiEC4M3AlQe+5CKafU7BFTzKkX3opbIwe?=
 =?us-ascii?Q?krJT2/Hhsir02P3i3Hi8gZoBX1UgwxgIEPq27j03nx8y5tUnoALwpX2YXVxG?=
 =?us-ascii?Q?XM+HsmuntCkUf1WJPqZ/e7N1qhs4myR5HgNc8/CNij5fBPtqcq55wT/KcRjR?=
 =?us-ascii?Q?U9X2KDcbYuBN4zPp3NiokDCoLo5+xC/x6VJO43k3z6ZhiwFjjEa31pSEsG0W?=
 =?us-ascii?Q?1VlCM1K3rmGUo8QMu6NM2huBsOHF9MrQANTv5WhHWRSamFw/5bWTTSRpLCs0?=
 =?us-ascii?Q?S4x1hS5BuhUAfsolqyiAXdBV6qHCgRWxyp7NueKardNDYuJkJFhw+f45k6Nd?=
 =?us-ascii?Q?Bafc5jFQy3QHwcQY7nM3dUjeRWjDPGOD7ppiOOtGPu9EV5jzBBcuNIrQbkW0?=
 =?us-ascii?Q?CIrfyEdweWeWfdVfTSYOOnfgmDlr6rpU6IlprHTtC5+ins98hMBNFBFaX1G8?=
 =?us-ascii?Q?8/ZeeDhQe8Nf+Qo+phmscdqmCdEqkeiJA+U6n10PdidlCA9ubKakpuajqqk3?=
 =?us-ascii?Q?RCtrJYbRYjOSR1gyPImNlY0wHMgJwGOpfwWPKNYWs+gMMrIc9MuYaNjLofRu?=
 =?us-ascii?Q?H1WqWDc/jmLsQlYIoisJLDDokpbE2oGLx+AhYHdudhJhYZQ0YlGLkqTqUelW?=
 =?us-ascii?Q?Y3+Hkb5eiPjVSyeM/jfkxoJXuEmiBkuAsHxbs7yRMA6PJcOLmD+cbFNbhZV1?=
 =?us-ascii?Q?hVlQ4I3MniQxQYVoc0fGcNjF4lFT4yP7sM4WA+gRv4CPYcJFO42gNzkHMzkv?=
 =?us-ascii?Q?DA44q8h8iMwbWVA6AwhZw93R+nLY4Fk=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: f6ae8304-7eb5-4cde-f0ce-08df5c26c417
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:16:07.9716 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: G0OkpQKOjVFsVsbf/eGkw5dVrrtece0f8LJtIYxVhZAz/56HfehaRzhLJLBr9npiueNNtMhrH0KHIs5MvIFrPVWXD0G6rhXGmhT+mKQLLkk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR08MB5641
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Miquel Raynal <miquel.raynal@bootlin.com>

Some controllers are 'smart', and that's a problem.

For instance, the Cadence quadspi controller is capable of deasserting
the CS automatically whenever a too long period of time without any data
to transfer elapses.

This 'feature' combined with a loaded interconnect with arbitration, a
"long" transfer may be split into smaller DMA transfers. In this case
the controller may allow itself to deassert the CS between chunks.

Deasserting the CS stops any ongoing continuous read. Reasserting it
later to continue the reading will only result in the host getting
garbage.

In this case, the host controller driver has no control over the CS
state, so we cannot reliably enable continuous reads. Flag this
limitation through a spi-mem controller capability.

The inversion in the flag name (starting with 'no_') is voluntary, in
order to avoid the need to set this flag in all controller drivers. Only
the broken controllers shall set this bit, the default being that the
controller masters its CS fully.

Reviewed-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 38fbe4b3f66e5b8e2f2ab8e7ca3d912e1e935fe2]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 include/spi-mem.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/spi-mem.h b/include/spi-mem.h
index 08d854b1e52..7e85327ca48 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -342,12 +342,17 @@ struct spi_controller_mem_ops {
  * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
  *          Octal DTR
  * @secondary_op_tmpl: Supports leveraging a secondary memory operation template
+ * @no_cs_assertion: The controller may automatically deassert the CS if there
+ *                   is a pause in the transfer (eg. internal bus contention or
+ *                   DMA arbitration on an interconnect). Features such as NAND
+ *                   continuous reads shall not be leveraged.
  */
 struct spi_controller_mem_caps {
 	bool dtr;
 	bool ecc;
 	bool swap16;
 	bool secondary_op_tmpl;
+	bool no_cs_assertion;
 };
 
 #define spi_mem_controller_is_capable(spi_ops, cap)	\
-- 
2.53.0

