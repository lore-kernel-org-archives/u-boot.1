Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCEE606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z/ci9Uj7;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=DJmZgjCQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 37C0740BBA;
	Wed,  9 Dec 2026 22:10:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8C7jquWH5lhi; Wed,  9 Dec 2026 22:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 584D140BA1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854215;
	b=FLA2shdRvgehnnqAO/U6VwEDmN9BCi2joIY6fXRRquxE6VSCqo4I6cIpQD9ZJXosT4I3
	 wS6K4FiIGebhIwSGWMbydwKtOJEc3DwO5UUFeenQeVzKEpBrUo7Zy+I8J1CbnEWxP4H7P
	 c+MyQ4F21oGxcy/88RR0vhWza5KKGKFYn4lJglHnyJ5qQe1YfAGRYxmsVvIEFIiUHn1Zn
	 3n2Cpl8TwOTxv4gBTC/d+lvS70zlGrbpOhXCBv66AEdeRHflchrdyexEZD1a7eYcDz2YJ
	 yn3WZY502jGZD1xPLB6vNyjkmD8UQl5kGQFLa1o8KE51vSwufxyO4W8o6P+NKxwRg9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854215;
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
	bh=fZvx1i7Nfcn9JM+YHoqebNQSC4QmfM0RjObHvXMeSO4=;
	b=URh+WoFMXPXZ11K9exgVTtspfD8JARQ30M01OLZYoivf1JdZBdfKRgcBgxxm4/+DNylh
	 rll80EX9AiEXZlBoOjvYaLNo8Y7F3scwKdfl80hy9v/uB9txdIPiyICrU+ykitJxprsYx
	 Vck6Op3REt6elGYVrxgcoCAfyuxAUiGfA9wqTNeuCLFlTFsrwXBJ53z0yeU/HPRhg7gdS
	 mMFVv+WZkK1PXD9rJbH8WlZtuYj0ZjqIfR8clBNwlhpZeBiaai+doa8EE8v07Dv7sdei+
	 boG4PzdBmSGlpE+G/B0NfMIQRtpj61IxjRxAlADJ/qbAhWXj+fXt+QIMn0K6cJ9BU3w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854215;
	bh=fZvx1i7Nfcn9JM+YHoqebNQSC4QmfM0RjObHvXMeSO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z/ci9Uj7vT258Y6GVs00+x7Mt7wQ5Irs1TLLXT5wQvhCqRmBlm/vCPRkGwV0eAW3N
	 K6xaBYrrCmKBBdIpR3rFU+2yte9nMzX+i+/ckrH4qzYRCA0VqwDFunIpFPM/YE0h72
	 8fcC7zUYYwXvtUPBegE7m5D3QxoZBAY8HNIvpJ8xnXBMamWtZKJXtNLIRh96+Jw43w
	 kXhJuLv3Xa4FbTpn1jcie/YHD18bdkO945CM8daXNP4RDYj0Llh7lhy2uvCX0y9smu
	 aiEGe86tVqF/flza/WTf22bWSVbis9y2vu+g13tz/d3vMQJIQqTt+v0LwHI4giaGjm
	 xa+zktBAfUiLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 584D140BA1;
	Wed,  9 Dec 2026 22:10:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 58EB725E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4A1E24044F
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n1sE1bSxLWt8 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:13:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 87B53401BC
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=DJmZgjCQ
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 87B53401BC
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fZvx1i7Nfcn9JM+YHoqebNQSC4QmfM0RjObHvXMeSO4=;
 b=DJmZgjCQ6+Fmsyoj7wAyIsBpcesG/V3Qwc3CvoEJX98927AoRsWCz0UGQJkKPEh4O+Wdx1H7MFy3H9iGPhi8irFtrItVfHQEtulZpK5hDe5zTmXvfh7sni48HfEumGmjyN1E3nG33f704EQ02TgWdSjvBZT4ieC4jmszwJcqRCRLxIek5Hpu7nd4sTfDjqQji3SPLnDdf4yCBHhY5CZO2NpUmhfaK1YIpbAPBYbjCnA7HuhnzLmKfqNrlxgWHnmGTAxjqmWrXoAXxreoweYG8WEi7k1/H+xre6cy+ft13D8Nvmi8rNR2YmoAwfi0ys9ILHieSiimnyArGLIBNqxs8A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by GVXPR08MB10937.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:13:08 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:13:07 +0000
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
Subject: [PATCH v4 7/9] spi: cadence-qspi: Prevent SPI NAND continuous reads
Date: Thu, 10 Dec 2026 00:12:20 +0300
Message-ID: <20261209211222.3871071-8-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|GVXPR08MB10937:EE_
X-MS-PublicTrafficType: Email
client-request-id: bb27a9e9-b151-4897-8624-ac5881253741
request-id: d6c22cb9-b086-4cbf-98f6-08df563938af
X-MS-Office365-Filtering-Correlation-Id: d6c22cb9-b086-4cbf-98f6-08df563938af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|1800799024|7416014|376014|11063799006|56012099006|5023799004|18002099003|6133799003|921020|22082099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|10067099003|261009221727099003|261009221227099003|261009223027099003|261102123227099003|261009223327099003|261009220027099003|261021121427099003|38350700014;
X-Microsoft-Antispam-Message-Info: emko17hKCgwVaTVMv2lkyCyL5sNOP/O/OkiI4Ht+LZ+lRG3Lu8yCkkjmFLavKrjd8nC0pjkxalpyAaFsgpPdH+2GO8Tarki81h8nuKyGDcZ/n8mO1EsxvjaOTFJ9TUdZdbEG9ZKl3tzkEby1N4GBE8Ir9efxaem/h0DhiSXuyYW5eILITc74jxqMfVnJrl/MT+5FPofWGl02MSrja3hkJ14zq5/LWcMlAHeB9uXFnIA0IlK+gaaaNQZRcXacdTXrrE9SFtPmUjyhazYKiPBWoTnoUS7zd5DSd+ktzs9np+VyK8I+NjJ53Uf5PbF8UQG5ydKF51wpd8DS90HRY+VV67n+JO3VJyvGO4JKcpJPxP5byu6WTBCOs2PpOYCscULZfagEarAcfGdZ6oj2FEgGxxo0x3BL94zCdEXIBSP9AuKdeq2ZN+G5T7f4EJ/yrJODC/Y2SMZ2cIBEWK8p3ULDsIX9DSEgUD9+qrE6uTwtsT/+EQZU7QM+vh06si7zbgc3z8Q06GQlFDLd07NhOfg2j59t2mKpOkpJdyQ8dKNSFl4+mIXMwAE/1trPCzBHyMlWRYtKVQ3X+w15hvPbdQHa5aCyXyjOkPmPxk1dSeQ+CMY641Hy8Ci8pyoZYUInHJinljXOk8mmAS9+ojkZxK0HxDEBfnevKRBVYdIPNSaRbzxQ6m6rI0ivUCx70PH8v4yoDzx2gIqWxd7Z8+lkxdyUglbmU1sIpHDd09U8dEwvszW7fMd+VSp7anfrrthHCBA9
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(1800799024)(7416014)(376014)(11063799006)(56012099006)(5023799004)(18002099003)(6133799003)(921020)(22082099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003)(261009221727099003)(261009221227099003)(261009223027099003)(261102123227099003)(261009223327099003)(261009220027099003)(261021121427099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?B/nd2zfz3TAsV+/Im7RBP+4BvGq0oVPiNOrd89BYfO46GoUzSbkGOWpC1rSX?=
 =?us-ascii?Q?k6LiNYYHBCZFEB+647Qhq+3veCiA8gmmgcgUQvzn1SFP8IRFCAV7wbTYzMYo?=
 =?us-ascii?Q?ssDDuHSjeRWdxiEG+6DtKeVQz5Jv/O1TlhtWImW2STFJBWJXHBDsmeIOoyJ4?=
 =?us-ascii?Q?hVcZx0aU2Sr93iQHiYNVGs0w8WLJiUQJQrfgqaGOE/ao+t9fCF51NypfdVPu?=
 =?us-ascii?Q?76qCoByYAuN9WYFR5xcwhANQk4GlC0PQMs46q+MYdqJ3Z9Mu8RdURuHiGK8A?=
 =?us-ascii?Q?Ti5u7gOnDSi+aTi0Ll4KYyZ9nP0ZZVHkJ9Nmje0XniMTyJy0/RfEHaeSbcQl?=
 =?us-ascii?Q?+Xu7IhfLncHyMy+q1y6NbWQDfGygmt0+CTNn+6a/vq8eJstdapOm93dDUQ34?=
 =?us-ascii?Q?0VPIas1VSLIWwS5uXgJYKdoHiQkobRhIAh98poxwGPCjW0Dohv05Aq1FyByP?=
 =?us-ascii?Q?NDvNzjvFTZj78bo9dXc771iZB68heu3Mfjc+vJq3CCZc3S7+0PEaO9M8R/YC?=
 =?us-ascii?Q?17+Je6gNo8bnVaZzIsxnRNRdYko90Rd7UBvL0qUuw1TEKRFXidkc3rxk/OoU?=
 =?us-ascii?Q?N/5tBvNprhzlLmUK4QGEu/ABS2OPIf0udPGbpntXjsZdnJg2B4/2k3LB6mpp?=
 =?us-ascii?Q?U9k9VjDFxpp0wWgpxM9bX7Dxmoatg+hvoEj2BgfuHvOljnwfI9PBJaaO7QTf?=
 =?us-ascii?Q?6V4vjiJXfu5SkIPKjdS+LXJhIQL29+eWd6OElHvyrUFaWqiG32KphzFmDLws?=
 =?us-ascii?Q?mhg/buzE6mY8jbkFt8+7w8WHcwk5EgntbKc61jsohNTdCMq1tnbl0WUYY/8a?=
 =?us-ascii?Q?Y9kXRAhaY+8JaJhC4fYgMBFlq5qr0UBw1wElkzVsofmt86QvWDLntyg8FbPg?=
 =?us-ascii?Q?dLJj3so6cR7ADfNGiaCBTS2cojkBq5dl4yWvDVStRc/52y1lAtDbktwOaJti?=
 =?us-ascii?Q?CBbtGMC1lhrmikedj9aGqMih7hVehJZBJhVrRghTD2tt5QHLO6Y7Y3edrR54?=
 =?us-ascii?Q?Q0pPiGjfSUJbCWeiQlb1tjYxaWfUH31N7xU+m+Dq8Medhn8Mmcz7GJ8NhyRP?=
 =?us-ascii?Q?m1Yw8hCUmAc6hMkWpcRKv/s55IhkaIeU2/KZLALQwdOVt65nJZeYrDDxja5b?=
 =?us-ascii?Q?AZ9XYI9FxnMuIw8iNQZIuhJnL0izIEUxdZWqjjPGf0QnjobVMmMXMjKm/Q1l?=
 =?us-ascii?Q?3h8Kq10+rBLZ6X7cUQDM6IZ9uYIlnVaDGd6RmFZk5Rwq4EEDaUXXkQ9OmXfg?=
 =?us-ascii?Q?RWrNbGsVYjmWl9/a4sDoLiQ4yriygr3F0He/xQzSse1woHGm79TZaAUYgd3L?=
 =?us-ascii?Q?Dxc1dunBOxmxHeN9tOJunL+tSro117mJ2uW1//FBEnXz3gPESEAF62ksfrre?=
 =?us-ascii?Q?It42KS3GmNqhXTXVr5uRLQAzSfWJFmKVBxEl4GMkF8nIRL3xKGBPROzEPlbJ?=
 =?us-ascii?Q?NO9GhMhHR9eoVG+8te1+cxT/Eq7LJ3T6RLohCOqXbHT7AUENJs2a9ZikbT7W?=
 =?us-ascii?Q?dfYRv/IGX0De6jkVIlfovrHF4WdIgU8q5117DSYxggXuPKUMC5u08WukiOeN?=
 =?us-ascii?Q?AbmGDHAwbz1tXzkYo6fl8nYcojGtYtglCd6LTcwIM+LqlcfzF2H7yUmM+i0D?=
 =?us-ascii?Q?sjOoRq7aJmjQPGKsx1bwpbkE5FDvxC1iHH0fQE17inEUMS3DqMVgLGfxlRSN?=
 =?us-ascii?Q?/LEM98GsX1oIstkD41dh+dyMjYGwKfi7y/t+pHyGdTbuw6qARmxGCpPb6xrf?=
 =?us-ascii?Q?Wpt4Qb996CcdQtbg9NzLL7QRSNb1eQk=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: d6c22cb9-b086-4cbf-98f6-08df563938af
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:13:07.6944 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DHNfYwBMFFO7pyPnktT16nEPf7RtqNvIZqAJnHAx1KtrPR6MTba3eZKR/eYprWUSL3SUg9isjKDUVaHeLR9vTOo44q23ypiwnTm5X09F7nI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB10937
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TI AM62Ax errata i2351, entitled "OSPI: Direct Access Controller (DAC)
does not support Continuous Read mode with NAND Flash", explains that
the CS can be deasserted almost at any time during a transfer (basically
there is an interconnect arbitration every 1023 byte). This is an
expected internal behaviour of the controller, but this leads to
spurious CS deasserts. These are totally forbidden during SPI NAND
continuous read transfers, because they indicate an end of transfer and
the continuous read is then stopped on the flash side.

This patch will disable continuous read transfers for all cadence-qspi
controllers for safety reasons.

Based on linux commit 3716c71d1c7783c6d731092403eb9f44c2a3a995
("spi: cadence-qspi: Prevent SPI NAND continuous reads")

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 drivers/spi/cadence_qspi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/cadence_qspi.c b/drivers/spi/cadence_qspi.c
index c3be4b1edb2..02e67ccf73c 100644
--- a/drivers/spi/cadence_qspi.c
+++ b/drivers/spi/cadence_qspi.c
@@ -471,6 +471,14 @@ static const struct spi_controller_mem_ops cadence_spi_mem_ops = {
 
 static const struct spi_controller_mem_caps cadence_spi_mem_caps = {
 	.dtr = true,
+	/*
+	 * Some cadence quadspi controller is capable of deasserting
+	 * the CS automatically whenever a too long period of time
+	 * without any data to transfer elapses.
+	 *
+	 * Thus, set 'no_cs_assertion' to true for safety.
+	 */
+	.no_cs_assertion = true,
 };
 
 static const struct dm_spi_ops cadence_spi_ops = {
-- 
2.53.0

