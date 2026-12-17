Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3337B606A32E
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Tr5gSFKa;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=BCRX7CH3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 10AD5411A1;
	Thu, 17 Dec 2026 13:33:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IQbuFlB8Wlri; Thu, 17 Dec 2026 13:33:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9F3AC41152
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514395;
	b=QceeiJlGDR9WrNqoulWThoGhcztQI7fh77yVCxN1h0xiR/ovwjQ1VLE+NWQhemYaFjDt
	 y1eZfaxZkLkMrnV5xn5om+fXUmbHpRbLn0oBogTr+M1Atyv6nquqJcivo6HqYSHy/1LHd
	 wlbZ471g/I8P5GFGd6VlvmiyZTF6/YiBBOPTrScZWa62JcMSZChARYmLTRMuv6fXAYzMT
	 x+AIAMsNieoyEjHtQpIqTnf2vDOTl6Ll8nUi+1P2d+NA0yG9yDMoHQiPjAC2mILk6podb
	 sAcJMNjoZZ+zUITeaFADMhjnzYJRcIpQWgyIrWmpOYkSlP3MaTXTsg/iigFzMb0Htlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514395;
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
	bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
	b=NmuqNivneAyJQ2yCxkMwrxhy6Wm9s51BCrG1ylGZHJ9DEgeOBhOdOEjZtq2mM29yReo/
	 wRoT0WaaNVUd89DIhjFpwOxPXis464xMou+60jDN/0QnrErXmqryD96ZdPBNYNtO/gads
	 a1vovBM2IjAovN53ecx+2vDsc2bOCNEkwSroAn6ZOGotxISv4aONoH0kIce0pRAcVfebs
	 WEIex0BU1ZTdmFFij7XoF3iAqalJXDZUCzJtb6ughIx1rjf01qvQT2XljmiwhXWikSUiS
	 TSl3UoM9Io0L7nD9bHXSdUWh8Cz8sYhqafBmaqS4T02+nEoS9KXs2NXKn2Gr0uO71Yw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514395;
	bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Tr5gSFKaONWO5plAMYiXkf4WGlCwu9b+vuc6lMCnW9XNLthUGwDrCpohjuQL4kjS0
	 WnaxfVC6lPVfRJMN/UL6kLp+P6lsKqmruHycHoPWPJxYXmkVR7uz2Pr8lNEZLKga7h
	 GbolndBc3gfAUWyVt9D7g8JNRWm2YpBExQZ1LnSVC6i0zmt91C+xFDCpmwuRk59RcT
	 WKoP8rGJKnRJmhi4igwHJta/JeLkmw/35HSDLfmxK6ncTSNIK2yE1MW+DU2FgIQ8PT
	 z9oJlZMmu/gZzA2pB/wRp3LWb1Zejl7R04g8Q/jmHZ8YHinW5hvEbO664T9qG+Cypq
	 FrINm2Wj1eSMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F3AC41152;
	Thu, 17 Dec 2026 13:33:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5731AD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 48D35820B7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k601kao3tw6Y for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:16:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CC986820A7
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=BCRX7CH3
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CC986820A7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S4CtGi7u6VoNkPvQUr9seU/jbbqUGmOuDUbwaiIYb8s=;
 b=BCRX7CH3Ek9ApOFS1GVgkxyT2pngX9i8yJKcKaaSrYQVrFTIXl65ZicLcKJoUBGAItTNGvY/JOX3/pq55+/0IfeEHSWuk22Cjfc8qonFI/LpAagLjimK0Kfc9jvgjwA0uevd50sgQP2Ht9WDV3rH59mRTGLHmT9WR0PbQXTtT+jP+GcryzvhIGWVc9CcaCL3ePMlR2UVZJJzgAl4qHoA/PcYOHrvUPqnDkqh/XSCd8Lfw8mW18rdVOsppDcCT4eWgVGHiI3PG52HwUg32HVrLUtvSoJVkYrSmtujiFhDHMugY+FB7eLolNvwQpQhNr6R3CM99D/4kzPfeBs5/GQ3ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by VI1PR08MB9960.eurprd08.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 10:16:02 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:16:02 +0000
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
Subject: [PATCH v7 2/9] spi: spi-mem: Transform the read operation template
Date: Thu, 17 Dec 2026 13:15:40 +0300
Message-ID: <20261217101547.4063930-3-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|VI1PR08MB9960:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2f891500-9257-4597-9a9f-8ef7a9a05f6f
request-id: 9cfbcb2a-7dd3-4bfc-d407-08df5c26c0d7
X-MS-Office365-Filtering-Correlation-Id: 9cfbcb2a-7dd3-4bfc-d407-08df5c26c0d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|1800799024|366016|376014|52116014|18002099003|22082099003|921020|10067099003|261021123027099003|261102123227099003|261021133027099003|261021121427099003|38350700014|261026135527099003|261102130727099003|261021135927099003|261026130827099003|261022105027099003|261022115727099003|261022113327099003|261022075727099003|261021130227099003|261026140227099003|261028144727099003|261026121527099003|11063799006|56012099006|261009221227099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: +cePcmlfvGF40Pr0ovUcaEgOrk4AKzEsGLeyrHoFuYZwKH3ZjwZWkhTG7vJGJYU12+JZnTiWTsjR1E10dQQ71El0VDDTnVQieGK3iOYvJVI48oGQFDkfp+ewLzYNtoRxDZlHoUaIo2v+V9VL+UknvZsnmrcIDDhUGv90YjiSo8rHQNc7zA1fQbOSdm6oVICysEsNpxLkPbjh7eJ5AMqNih2ebvSzSok62rFWHwW07ET+SRcXGmgr4KANGl7bg3SgItRLP/yPsHatiLIDzLIikifs9ytF3vQoKFZXQk5smjBhPBE1d/lMKeUs3xy/YvxNa8/SbZgU3Kttc04/TSzrb9+/oOxpQo8n0jI+CUcI28Dn8xYt7HrStaSk0UoxWKLQiJ2booMgEnJm1JAfrPmtr0XZF3htgrXPkltKMCccObX8RpJey/AuBNydP/82BAJrZOf552ELA0qYa3ve3GQ2imWiy8owVdnBccIlAzvKglzDn++3XcUtD9MZHQ1tlhwWJOYKi50bMEqfMSmKzaBwthLe3pBSF7d1/XnjoQf1qZzVQaYWZ9xXXY1UzxQpOHLp5mf+QTvABwqIhnM9A++j317WQYV2omIk3Hb/G/MJU9pWgUcMPME0/R0HJk+EOyCxpSwKB/KNbAq7neNgnTe5cPFp/uSm1yqiFuJmfThEsS8ZimoQ4SKuynDByV/6WWmD6ffcMhhg3yRuwVMQN4i7udJLN2FwV/JKtKCwxvooot8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(1800799024)(366016)(376014)(52116014)(18002099003)(22082099003)(921020)(10067099003)(261021123027099003)(261102123227099003)(261021133027099003)(261021121427099003)(38350700014)(261026135527099003)(261102130727099003)(261021135927099003)(261026130827099003)(261022105027099003)(261022115727099003)(261022113327099003)(261022075727099003)(261021130227099003)(261026140227099003)(261028144727099003)(261026121527099003)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ozai79qXjRTaNA2LP0LUtrcPbKsOu/il7zBsJpSRS6UcAEySJnod764Wd/az?=
 =?us-ascii?Q?ZCT9qawAkgnCSQqzkTWN6mfNKYgtkI25X/7whXvsMrccZqmlDwnrGGG7ljd6?=
 =?us-ascii?Q?+v3jJxCjuiYChi1TgZbHWnbEAb58Y/1aGTkbaqQPu83MpgX1Ry/lWGpK1F6H?=
 =?us-ascii?Q?d3M2PaNk4Kki6XNkz/BYlF7B8M6CHuwCgXHvDk7SFiwdOlAjlre+04Ezmd1W?=
 =?us-ascii?Q?MXtIdi2Y9mVrSQBWtWD/nfLM66g/fhp2B8FGuJ9wx+IlgPDwCJKIaqASggXR?=
 =?us-ascii?Q?AzWfJbXVxqjhvj49TBjPiWyBTazzvf4FI/YhsLJtJWQ06898vDJ8OfQNc7ML?=
 =?us-ascii?Q?Q+oSZ01c4/iWw+7Mln+EbUw77PjMrxJTsGzClRgJkapm/rTADwWrez4ju+/6?=
 =?us-ascii?Q?+qKVcEvIegIg70sI5242I5doww1+kgK1PRyvoMqrN4epLIoTvSN43Dr8bL2L?=
 =?us-ascii?Q?y/JoPX8hvBLla0h45uBcD0EoWTDt69LyQW4aA6dbmG5ke3O2VavJkNEe0oe/?=
 =?us-ascii?Q?O6qMSUdNjurPb43SYhOirnpWPLpNW852ajssZZdGHCe5esY210btB8+2GPUv?=
 =?us-ascii?Q?Gl1/F9SHbCPEFz4m5PPK14mCZbJ/nwSxScIgWEoyTNm3ljlJZwwVStb21b5l?=
 =?us-ascii?Q?wG7sh86mm6vzOGOm6UmfG2c6k+f1VqsMumObADguepshlNzX/dfkKdZDr20t?=
 =?us-ascii?Q?8EV3tNPYsCR2MR5i44MCSW88ZGyKAHPNuud5ZCeq+Na4Nn52bSyyki5jYMyO?=
 =?us-ascii?Q?gUsYmCuT+ClvTP34BC2p/hrTuq1i/B8yOQC1LNbvUOtI4RD5Im5VjfWooj9+?=
 =?us-ascii?Q?PsKFJUj7KQq+khSk05xRpnJ4MVQLN5M00LNg25CmoPcX2rqnTES2XQGWU0CS?=
 =?us-ascii?Q?qotvdbnLCQ/LYr6qKd9ybSF8z/+GTWqEIgwzc2zDWZvyYRwD9IVkZa3LOmYN?=
 =?us-ascii?Q?oeK8+/RzermuSUzBKgKlD/EQOlcAf7OOtU9mQbkPpWEgaHyfN9UIaAAwwPnU?=
 =?us-ascii?Q?TP8QECRHPIFakGUmoXWE1WmS7okmAdtsQvOLPoBSQ6eSc8DHt6rfngaU6V1X?=
 =?us-ascii?Q?u5qscwbQJzb9AcHR3sf/hfnD+Jqx6S6zI0GOkKtnYu1PPfk642Ro8RgKCReP?=
 =?us-ascii?Q?KefjJTnxfkw6cgaVtL2oY8B6hgggkhrwzgqbAIYuKuvipBieXxF1G+WJrS60?=
 =?us-ascii?Q?lL39u3asmXItMwjwpiXVzqiB89STGUddp8+fPQk9ksH0tt8aiuqXU9+aSnE8?=
 =?us-ascii?Q?/zoS29RHdF4H7GcBP6lhTK4Mqp2FekpzB2n/6g3czEVNBIi6E08moxmMfkiW?=
 =?us-ascii?Q?7M0B/rKng8fQDKD+T1/CxBwTeZQre4C77w6WVueRrPpgUU5zdMLcqznioKk4?=
 =?us-ascii?Q?Sf7+QvO7jOW1q4erBcmjR8vwWbl4H2A33ZeS+oL4yjfd8N0hYCnCNXteHEnx?=
 =?us-ascii?Q?ieg7y0NTdPnoiX/EYZbuiVcJapRT5hBVmOJhfCjmqi7/zZV8GRHlcnCjT/5Z?=
 =?us-ascii?Q?k7UCm56pxgOgqdxE8cIPior16zFJMD0nOjZ2Dbf6FiWXFDNaggWQanRC1YDR?=
 =?us-ascii?Q?OTwYx9xIKLnHY3tLPSGsdZ6H+8ZO8FVozlouAXYn+teHRVGvf7r8I7n9jqPh?=
 =?us-ascii?Q?u0+LedjcCXKYbUDHr5p86Lqzq3ed+xKGckRXd+2oU93SQE154rPcU4U5Cgqg?=
 =?us-ascii?Q?yYPG68odQALTkcvcglNMSM6nIEzw415Mfv2Eb7fac4VKGb9hK7yj4mDvVx1x?=
 =?us-ascii?Q?bSImtSGs+GFwnd88q3s6kUWeWMk2PMM=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cfbcb2a-7dd3-4bfc-d407-08df5c26c0d7
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:16:02.5976 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CZs842qzHEH61A9QaGJowkBJ9nDdjbZGBwCatlvNTVyxxtHbY5HWZ/mdpqztCjJubC2EFJ5hBx3ER5mW51r6sFv4q5fAEb4+9hFgqma+s44=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB9960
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

As of now, we only use a single operation template when creating SPI
memory direct mappings. With the idea to extend this possibility to 2,
rename the template to reflect that we are currently setting the
"primary" operation, and create a pointer in the same structure to point
to it.

From a user point of view, the op_tmpl name remains but becomes a
pointer, leading to minor changes in both the SPI NAND and SPI NOR
cores.

There is no functional change.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 39d0ea33123ffe0214217b529830ad91574c8757]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/mtd/nand/spi/core.c    |  4 ++--
 drivers/mtd/spi/sf_probe.c     | 22 ++++++++++++----------
 drivers/mtd/spi/spi-nor-core.c | 20 ++++++++++++--------
 drivers/spi/airoha_snfi_spi.c  | 10 +++++-----
 drivers/spi/spi-aspeed-smc.c   |  8 ++++----
 drivers/spi/spi-mem.c          | 15 ++++++++-------
 include/spi-mem.h              |  3 ++-
 7 files changed, 45 insertions(+), 37 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index fb8ca0a787d..14a8703d34f 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -1174,14 +1174,14 @@ static int spinand_create_dirmap(struct spinand_device *spinand,
 	info.offset = plane << fls(nand->memorg.pagesize);
 
 	info.length = nanddev_page_size(nand) + nanddev_per_page_oobsize(nand);
-	info.op_tmpl = *spinand->op_templates.update_cache;
+	info.primary_op_tmpl = *spinand->op_templates.update_cache;
 	desc = spi_mem_dirmap_create(spinand->slave, &info);
 	if (IS_ERR(desc))
 		return PTR_ERR(desc);
 
 	spinand->dirmaps[plane].wdesc = desc;
 
-	info.op_tmpl = *spinand->op_templates.read_cache;
+	info.primary_op_tmpl = *spinand->op_templates.read_cache;
 	desc = spinand_create_rdesc(spinand, &info);
 	if (IS_ERR(desc)) {
 		spi_mem_dirmap_destroy(spinand->dirmaps[plane].wdesc);
diff --git a/drivers/mtd/spi/sf_probe.c b/drivers/mtd/spi/sf_probe.c
index dee03662d45..0d01753b884 100644
--- a/drivers/mtd/spi/sf_probe.c
+++ b/drivers/mtd/spi/sf_probe.c
@@ -21,14 +21,15 @@
 static int spi_nor_create_read_dirmap(struct spi_nor *nor)
 {
 	struct spi_mem_dirmap_info info = {
-		.op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
-				      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
-				      SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
-				      SPI_MEM_OP_DATA_IN(0, NULL, 0)),
+		.op_tmpl = &info.primary_op_tmpl,
+		.primary_op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->read_opcode, 0),
+					      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
+					      SPI_MEM_OP_DUMMY(nor->read_dummy, 0),
+					      SPI_MEM_OP_DATA_IN(0, NULL, 0)),
 		.offset = 0,
 		.length = nor->mtd.size,
 	};
-	struct spi_mem_op *op = &info.op_tmpl;
+	struct spi_mem_op *op = info.op_tmpl;
 
 	/* get transfer protocols. */
 	spi_nor_setup_op(nor, op, nor->read_proto);
@@ -49,14 +50,15 @@ static int spi_nor_create_read_dirmap(struct spi_nor *nor)
 static int spi_nor_create_write_dirmap(struct spi_nor *nor)
 {
 	struct spi_mem_dirmap_info info = {
-		.op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->program_opcode, 0),
-				      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
-				      SPI_MEM_OP_NO_DUMMY,
-				      SPI_MEM_OP_DATA_OUT(0, NULL, 0)),
+		.op_tmpl = &info.primary_op_tmpl,
+		.primary_op_tmpl = SPI_MEM_OP(SPI_MEM_OP_CMD(nor->program_opcode, 0),
+					      SPI_MEM_OP_ADDR(nor->addr_width, 0, 0),
+					      SPI_MEM_OP_NO_DUMMY,
+					      SPI_MEM_OP_DATA_OUT(0, NULL, 0)),
 		.offset = 0,
 		.length = nor->mtd.size,
 	};
-	struct spi_mem_op *op = &info.op_tmpl;
+	struct spi_mem_op *op = info.op_tmpl;
 
 	/* get transfer protocols. */
 	spi_nor_setup_op(nor, op, nor->write_proto);
diff --git a/drivers/mtd/spi/spi-nor-core.c b/drivers/mtd/spi/spi-nor-core.c
index 7bc889c9629..d568b19058f 100644
--- a/drivers/mtd/spi/spi-nor-core.c
+++ b/drivers/mtd/spi/spi-nor-core.c
@@ -401,15 +401,15 @@ static ssize_t spi_nor_read_data(struct spi_nor *nor, loff_t from, size_t len,
 		op.data.nbytes = remaining < UINT_MAX ? remaining : UINT_MAX;
 
 		if (CONFIG_IS_ENABLED(SPI_DIRMAP) && nor->dirmap.rdesc) {
-			/*
-			 * Record current operation information which may be used
-			 * when the address or data length exceeds address mapping.
-			 */
-			memcpy(&nor->dirmap.rdesc->info.op_tmpl, &op,
-			       sizeof(struct spi_mem_op));
+			struct spi_mem_op *tmp;
+
+			/* temporary use another dirmap template */
+			tmp = nor->dirmap.rdesc->info.op_tmpl;
+			nor->dirmap.rdesc->info.op_tmpl = &op;
 			ret = spi_mem_dirmap_read(nor->dirmap.rdesc,
 						  op.addr.val, op.data.nbytes,
 						  op.data.buf.in);
+			nor->dirmap.rdesc->info.op_tmpl = tmp;
 			if (ret < 0)
 				return ret;
 			op.data.nbytes = ret;
@@ -447,10 +447,14 @@ static ssize_t spi_nor_write_data(struct spi_nor *nor, loff_t to, size_t len,
 	spi_nor_setup_op(nor, &op, nor->write_proto);
 
 	if (CONFIG_IS_ENABLED(SPI_DIRMAP) && nor->dirmap.wdesc) {
-		memcpy(&nor->dirmap.wdesc->info.op_tmpl, &op,
-		       sizeof(struct spi_mem_op));
+		struct spi_mem_op *tmp;
+
+		/* temporary use another dirmap template */
+		tmp = nor->dirmap.wdesc->info.op_tmpl;
+		nor->dirmap.wdesc->info.op_tmpl = &op;
 		op.data.nbytes = spi_mem_dirmap_write(nor->dirmap.wdesc, op.addr.val,
 						      op.data.nbytes, op.data.buf.out);
+		nor->dirmap.wdesc->info.op_tmpl = tmp;
 	} else {
 		ret = spi_mem_adjust_op_size(nor->spi, &op);
 		if (ret)
diff --git a/drivers/spi/airoha_snfi_spi.c b/drivers/spi/airoha_snfi_spi.c
index 769ec956793..30feaca25e6 100644
--- a/drivers/spi/airoha_snfi_spi.c
+++ b/drivers/spi/airoha_snfi_spi.c
@@ -545,7 +545,7 @@ static int airoha_snand_dirmap_create(struct spi_mem_dirmap_desc *desc)
 	if (desc->info.length > SPI_NAND_CACHE_SIZE)
 		return -E2BIG;
 
-	if (!airoha_snand_supports_op(desc->slave, &desc->info.op_tmpl))
+	if (!airoha_snand_supports_op(desc->slave, desc->info.op_tmpl))
 		return -EOPNOTSUPP;
 
 	return 0;
@@ -565,7 +565,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
 
 	if (!priv->dma) {
 		/* simplified version of spi_mem_no_dirmap_read() */
-		struct spi_mem_op op = desc->info.op_tmpl;
+		struct spi_mem_op op = *desc->info.op_tmpl;
 
 		op.addr.val = desc->info.offset + offs;
 		op.data.buf.in = buf;
@@ -584,7 +584,7 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	 * DUALIO and QUADIO opcodes are not supported by the spi controller,
 	 * replace them with supported opcodes.
 	 */
-	opcode = desc->info.op_tmpl.cmd.opcode;
+	opcode = desc->info.op_tmpl->cmd.opcode;
 	switch (opcode) {
 	case SPI_NAND_OP_READ_FROM_CACHE_SINGLE:
 	case SPI_NAND_OP_READ_FROM_CACHE_SINGLE_FAST:
@@ -767,7 +767,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
 
 	if (!priv->dma) {
 		/* simplified version of spi_mem_no_dirmap_write() */
-		struct spi_mem_op op = desc->info.op_tmpl;
+		struct spi_mem_op op = *desc->info.op_tmpl;
 
 		op.addr.val = desc->info.offset + offs;
 		op.data.buf.out = buf;
@@ -782,7 +782,7 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	/* minimum oob size is 64 */
 	bytes = round_up(offs + len, 64);
 
-	opcode = desc->info.op_tmpl.cmd.opcode;
+	opcode = desc->info.op_tmpl->cmd.opcode;
 	switch (opcode) {
 	case SPI_NAND_OP_PROGRAM_LOAD_SINGLE:
 	case SPI_NAND_OP_PROGRAM_LOAD_RAMDOM_SINGLE:
diff --git a/drivers/spi/spi-aspeed-smc.c b/drivers/spi/spi-aspeed-smc.c
index fb773c44fec..b6f3bd0685b 100644
--- a/drivers/spi/spi-aspeed-smc.c
+++ b/drivers/spi/spi-aspeed-smc.c
@@ -982,13 +982,13 @@ static int aspeed_spi_dirmap_create(struct spi_mem_dirmap_desc *desc)
 	struct aspeed_spi_priv *priv = dev_get_priv(bus);
 	struct dm_spi_slave_plat *slave_plat = dev_get_parent_plat(dev);
 	const struct aspeed_spi_info *info = priv->info;
-	struct spi_mem_op op_tmpl = desc->info.op_tmpl;
+	struct spi_mem_op op_tmpl = *desc->info.op_tmpl;
 	u32 i;
 	u32 cs = slave_plat->cs[0];
 	u32 cmd_io_conf;
 	uintptr_t ce_ctrl_reg;
 
-	if (desc->info.op_tmpl.data.dir == SPI_MEM_DATA_OUT) {
+	if (desc->info.op_tmpl->data.dir == SPI_MEM_DATA_OUT) {
 		/*
 		 * dirmap_write is not supported currently due to a HW
 		 * limitation for command write mode: The written data
@@ -1058,12 +1058,12 @@ static ssize_t aspeed_spi_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	int ret;
 
 	dev_dbg(dev, "read op:0x%x, addr:0x%llx, len:0x%zx\n",
-		desc->info.op_tmpl.cmd.opcode, offs, len);
+		desc->info.op_tmpl->cmd.opcode, offs, len);
 
 	if (priv->flashes[cs].ahb_decoded_sz < offs + len ||
 	    (offs % 4) != 0) {
 		ret = aspeed_spi_exec_op_user_mode(desc->slave,
-						   &desc->info.op_tmpl);
+						   desc->info.op_tmpl);
 		if (ret != 0)
 			return 0;
 	} else {
diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index b911134bfa9..667674c5f01 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -573,7 +573,7 @@ EXPORT_SYMBOL_GPL(spi_mem_calc_op_duration);
 static ssize_t spi_mem_no_dirmap_read(struct spi_mem_dirmap_desc *desc,
 				      u64 offs, size_t len, void *buf)
 {
-	struct spi_mem_op op = desc->info.op_tmpl;
+	struct spi_mem_op op = *desc->info.op_tmpl;
 	int ret;
 
 	op.addr.val = desc->info.offset + offs;
@@ -593,7 +593,7 @@ static ssize_t spi_mem_no_dirmap_read(struct spi_mem_dirmap_desc *desc,
 static ssize_t spi_mem_no_dirmap_write(struct spi_mem_dirmap_desc *desc,
 				       u64 offs, size_t len, const void *buf)
 {
-	struct spi_mem_op op = desc->info.op_tmpl;
+	struct spi_mem_op op = *desc->info.op_tmpl;
 	int ret;
 
 	op.addr.val = desc->info.offset + offs;
@@ -633,11 +633,11 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	int ret = -EOPNOTSUPP;
 
 	/* Make sure the number of address cycles is between 1 and 8 bytes. */
-	if (!info->op_tmpl.addr.nbytes || info->op_tmpl.addr.nbytes > 8)
+	if (!info->primary_op_tmpl.addr.nbytes || info->primary_op_tmpl.addr.nbytes > 8)
 		return ERR_PTR(-EINVAL);
 
 	/* data.dir should either be SPI_MEM_DATA_IN or SPI_MEM_DATA_OUT. */
-	if (info->op_tmpl.data.dir == SPI_MEM_NO_DATA)
+	if (info->primary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
 		return ERR_PTR(-EINVAL);
 
 	desc = kzalloc(sizeof(*desc), GFP_KERNEL);
@@ -646,12 +646,13 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 
 	desc->slave = slave;
 	desc->info = *info;
+	desc->info.op_tmpl = &desc->info.primary_op_tmpl;
 	if (ops->mem_ops && ops->mem_ops->dirmap_create)
 		ret = ops->mem_ops->dirmap_create(desc);
 
 	if (ret) {
 		desc->nodirmap = true;
-		if (!spi_mem_supports_op(desc->slave, &desc->info.op_tmpl))
+		if (!spi_mem_supports_op(desc->slave, &desc->info.primary_op_tmpl))
 			ret = -EOPNOTSUPP;
 		else
 			ret = 0;
@@ -779,7 +780,7 @@ ssize_t spi_mem_dirmap_read(struct spi_mem_dirmap_desc *desc,
 	struct dm_spi_ops *ops = spi_get_ops(bus);
 	ssize_t ret;
 
-	if (desc->info.op_tmpl.data.dir != SPI_MEM_DATA_IN)
+	if (desc->info.op_tmpl->data.dir != SPI_MEM_DATA_IN)
 		return -EINVAL;
 
 	if (!len)
@@ -819,7 +820,7 @@ ssize_t spi_mem_dirmap_write(struct spi_mem_dirmap_desc *desc,
 	struct dm_spi_ops *ops = spi_get_ops(bus);
 	ssize_t ret;
 
-	if (desc->info.op_tmpl.data.dir != SPI_MEM_DATA_OUT)
+	if (desc->info.op_tmpl->data.dir != SPI_MEM_DATA_OUT)
 		return -EINVAL;
 
 	if (!len)
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 8c20feebfca..81166492da2 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -211,7 +211,8 @@ struct spi_mem_op {
  * direction is directly encoded in the ->op_tmpl.data.dir field.
  */
 struct spi_mem_dirmap_info {
-	struct spi_mem_op op_tmpl;
+	struct spi_mem_op *op_tmpl;
+	struct spi_mem_op primary_op_tmpl;
 	u64 offset;
 	u64 length;
 };
-- 
2.53.0

