Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C49C3606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AKgaRiYQ;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=KtzL5nfL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C8BB40B1F;
	Wed,  9 Dec 2026 22:10:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9KppIDe28XPe; Wed,  9 Dec 2026 22:10:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A263340B8A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796854208;
	b=WUWWZ89j7NCYgmgZVgbRE8zXRLcc30zE8to1opF1TIGRGvsXcNcxKTvgbuz1eBeMmzXX
	 n/JgzyDdiO4rA8cBf0jA+Zk/dZa48CI3iHzKyPxTdBh5QLet+ED6PJDqWhuZ0+nFONVHO
	 krAk+U9RS+4xfKNTlW3UkC0llOcZoMbKnBZLOHnMgD+uSrYhmXozLLh/lmQ/OqyyF8tDs
	 MAG58ZW/emf2fz1uLqNstUFs04gDrwXmEz7n8Efvh/CudsL5OOLFYkpP404HVcwIZbMTM
	 JuAddq7+X77vM8cAQWjZMzgUtHwogA4IkpSFDFk5/b75A4r16zd6G632Q0wask2BFuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796854208;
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
	bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
	b=H0JzO2g9RqaRpFGUEBuSStRcY4uccEFi8Pw1DqYD4pka5Y8GKfRi/v3UhbU7KHLreYAj
	 GB0RAif8UTpXqtKIUliotsDAZOx5/f4jNOzNcrM9v4eZZ99dvk3a1F1RW0C17asi1RFt4
	 rRIXTN6r3cW2HbziVUlZc1XDwjsVDHMeFWmPDRs+8hrXO/WN09oo1ya1TBNKIhtkE3Uig
	 PkJ08vpS0orp6cqQu/gxoMS5/9ckeocn9jF0PkJFzTWgf9TWRFVQgLxMFhZnHk4CSE4SB
	 TpksBymqE7LvSCMyntt3MF4zRZHvrpNDG3rOEw7VVifyUbfS4YRCm3+22JrFEGXICsg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796854208;
	bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AKgaRiYQGMQ5lWeSW43RRkAlJ/cdLtEkXfEkbLaggxgsgRR0AWJ4WgeY8FI9diI5Q
	 kAkt9okX3ZQxQz5niIKebTdIZQtYBEN10WIz4BreWH7X9wdn1NL/f/OLifWHUTRdNH
	 bFEkxCyXWMJDwaCsbeHcNa70ZZLhmCjec5bIxcGD6zTQe8vWhWOVAp8PWcpBCL/Fxs
	 j8OSf4ocFWhw3Ayc+48P2gm10Dhw47xyejthQbdJq/WH80IHJsxLjVGlg46UOy4cnK
	 xPienymUt40OgBOHQcDGzzEojihDLPbOoIZkna4DBWkXzpBFc9X835DF0dabxh/veC
	 pvbdDgj6c3YHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A263340B8A;
	Wed,  9 Dec 2026 22:10:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8285F47A
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7F92C81EA6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cOZOsDc-IaOc for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 21:13:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE1B3812DC
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::6"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::6;
 helo=am0pr02cu008.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=KtzL5nfL
Received: from AM0PR02CU008.outbound.protection.outlook.com
 (mail-westeuropeazlp170130006.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DE1B3812DC
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 21:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VaRxXDU8XvTj5xIWPsdGjSVnTan4zrw5Wrkf4GBmG2k=;
 b=KtzL5nfLACVlk9GDVscxLpGC4c5Nd/uLajsrt1OdtTXw2UBuEHhqY4yHnGFHmTvJ1M+fs9TphwVSfbMV2Xsz0DIl2wlAkfD5ZFdnpmdjFCc1FVvgsgk14RuGc+izhdlT215h6mnbHGB5w8wuUOYmSLtlCegK5+sWoeKgxAD2Rsp/X6tisEuKnqVJKrxdOu9btHFzq1nlMMnR9ydOm848QS9dclr2I3EuMorjzLZE5zNXvrVOGI71PZbNWAEhcUBEyBGMGqN1tt4UE8kpQFRRj7vXFriuPInIh18b72NK2ZXQamt++JGuMy1FoHapCbze3+k/TuomROkUL5WAv4D1Eg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by MMZPR08MB955147.eurprd08.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 21:12:52 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 21:12:52 +0000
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
Subject: [PATCH v4 4/9] spi: spi-mem: Create a secondary read operation
Date: Thu, 10 Dec 2026 00:12:17 +0300
Message-ID: <20261209211222.3871071-5-mikhail.kshevetskiy@iopsys.eu>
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
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|MMZPR08MB955147:EE_
X-MS-PublicTrafficType: Email
client-request-id: 988d0ac5-4a0c-436e-80c3-76f90e6fea8f
request-id: 742c0dd9-2dea-4665-efb4-08df56392f8c
X-MS-Office365-Filtering-Correlation-Id: 742c0dd9-2dea-4665-efb4-08df56392f8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|52116014|7416014|376014|1800799024|366016|23010399003|5023799004|11063799006|6133799003|18002099003|22082099003|3023799007|921020|261026140227099003|261022105027099003|261028144727099003|261022075727099003|10067099003|56012099006|261009223027099003|261021121427099003|261102123227099003|261026121527099003|38350700014;
X-Microsoft-Antispam-Message-Info: Ss5KwpqOfhpzJ3bGlZlBhwYoMU4QmgjI7HH2/uZa9D7TV9Mn0/CCi1tt3kYE+WxtJ58xGzgfZ127uR8SAuzk1EBoZJt6++fyRHCG0oZTV7T7Lsm0z7yDdNdcopPsL+kScooNbsWMfJTLUfgvn6CB058L3rSbUQZvMSmwPldu2av00a9p0gtL90T1590j+ejV1fJFMSZvS0Y3/2Bu2nq+CwCYwN798vabtVzRd0v9C1QKqvRmXD9TnD5tWWXRzhcQ7/Rjnf2ui/qoD4cU6uwQWAVf4JqumDPOl/HxmF+kKtCH+WyZWAkYq/RZeoOCio+EOtgYCZQ3ER+eeLwvO/7Qk24+mTvvuQ10rxkDdRqOjiBvpacAsU816gJHwZw/Id4sx/5uIcT+kaZezvmsk2+zUgOjgcSfthJ1TfNn6/dQozD3+t8xlBRWSJPoTUPrlinxsAix+EBX8mlBhpUunQXzhUf0NoIgrFIXq5n4o3GSwL4CrjPZtSHHxbTduMTUZisBzNTPc4SBebZJv7vOvTREml48GjMiGtkAW9sjB4zws2213P9n/cscqkQlpesLdKjoxDes0Uh9PdwkEwyLGXX7wK10RgB79be1owYkLyRVrUtnPQRsu5UkReRJB4OkSX63XjzxFxd0ELjYOgPK6+v7CYvqtW6lTvipmzg/W3YamgFSnZ8pWfewqJXAherP4R3Uso2F2VIZYDj1NkaiTuwp3Qvplc0w/s9Ww1zpPr8gVwGUpxW7zHGqFhaW1YxnSLhy
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(52116014)(7416014)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(6133799003)(18002099003)(22082099003)(3023799007)(921020)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003)(56012099006)(261009223027099003)(261021121427099003)(261102123227099003)(261026121527099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?HcKrFD+SsBq4jFcqPiGS3F8TYveX3/VwX257x75VqJM3S+Zapin7URkTZusi?=
 =?us-ascii?Q?iSI94EqZYZYf4WRtUynrG5iRCQY2qIGilL+zvymc4ihIIUGiybUdrzKZlRIG?=
 =?us-ascii?Q?tSqjI1dHMgk6f1/lgYFISRlLqzNHMBjJWymNo5nQ0fx1ZYp4joe+5U+2euft?=
 =?us-ascii?Q?+dY8ehsNOEiZeCOnFVOT7LLMOwJ7uUXqjox3sM8iQE9kpd6T+bkky0JxGe7U?=
 =?us-ascii?Q?KbpdSqvVsdm0xhBo+kjnXqLT4ZdZmsVaI//COJV63qZk09g1E4qeiISc0XP1?=
 =?us-ascii?Q?d4uZKQDCygD+xpatNPr8ev335VaKZIke3W08bgZhYx20U+nWzYhW8nE6DZi9?=
 =?us-ascii?Q?TlMbVFNswzqqqQNCTkoBwKBeRyt+Rr4v49yYVaHfliV1VkSKckwshzTSzsXa?=
 =?us-ascii?Q?Q+zyD6AR/IzrVaDwV0aPM+D0AyoTCVaoFKqswdFyafWOOJPhAoqpCn0nrdFA?=
 =?us-ascii?Q?2TSCHKrjOSJAoFtxYWQGwr+KXTp3hT1IdH5BdV2405B1dmboysLz/A6+ELGf?=
 =?us-ascii?Q?4sh2mi0alrRpoVjJn1U2we7jDa/Y49INpwQWmK7aK/+pN6roKXxWh8kelRx5?=
 =?us-ascii?Q?d/RLeDMHQgs+w9BdtNe7KlWqZxdaebKzJq/b0T6em5H1QuqA/A3hT+aBdskY?=
 =?us-ascii?Q?/Fj6BwX4iAinw1/G4hUHsSRY5xGA32PIlFBXwYfgJCrIU3FfwZ41DvrmxYkR?=
 =?us-ascii?Q?PJYOkKOEIe0pWISnUQi9nJUSUmzLtZo3x6kKNIuyLzJdzp+pURbvwtHXgqXy?=
 =?us-ascii?Q?y6MMCt/JnLpNTJrTIXxiPrsL1Lpg93OzcbUbTyv0vahbnUKWo8etGm0agvD/?=
 =?us-ascii?Q?q/FseSMS7+aWvujIUAda/ajZSQGZTPpFzBYNthDH2S9PD4lH9bDJ8ckFN1VM?=
 =?us-ascii?Q?DUTJpHoF1kIOdlYoRkabElS84ywJ6QjP0fVW3RVr7o965D1KTg0Gs9GmxBG3?=
 =?us-ascii?Q?KUeaYWDbjd7bYDNnVOqz665gew8XzLfx55zlVHaWhGep9Mod08m58crrJsXs?=
 =?us-ascii?Q?xgeYXM62rv6xFfpHjQBPy1/t5FmyFc2esk21J65rHVEpUyUw1iAp/uCe1km0?=
 =?us-ascii?Q?E6KgszZziXhf/yl7q6KDeaUaorv6qdUY4khbYqDh3WaCqsIMKlTckxnvYdBk?=
 =?us-ascii?Q?KT0+l6lcYS+YEBm0u4N7jCBivNs8LpyDW4imNFU21aoI8zAELMfieChLf3Tv?=
 =?us-ascii?Q?PV4DiKJBLbEauurnXLsmmPaPJUM1y4FBYI4S6Th3YMP7o/bx1g3VZdowN0vQ?=
 =?us-ascii?Q?XV37IaPSckvgZKn+B4jA/Ww8bJJrkrrzNNzt5E+yVUHlrj4ICYFZZYKP99rL?=
 =?us-ascii?Q?aN6zlcOnpQyRaVmDBecnaos2zNyrAPEF36widhZ5Gh2o/Bh3a3Jezdze8krO?=
 =?us-ascii?Q?1+SRtiDfVII/6ouLQjPZN7D3T0wO6zBvcrFWRAjqA+9iGlx76y3mRXRqTOX8?=
 =?us-ascii?Q?zRZKQdfFquthamxKYkc0DIY31bPyl1mGolTqTNgKYCC4o778T5m2p7mHiJbt?=
 =?us-ascii?Q?sjmrGKsdEkE4ng0Vfnss1ahI6CRe4dX14nTt4GGw60bQ9RVlJfmR9a6HUUMY?=
 =?us-ascii?Q?+AC4dj/beABsi/4fjI0pVBMV3cwvrpK0aB2LUBOKNbVIURwiocECzIuo+ThM?=
 =?us-ascii?Q?L9Mt60+KGL3xAb+Xa8BGX1ToLH3SCkR1dEcGfet8XCmAm7YihlUv/Th4jn+y?=
 =?us-ascii?Q?YePGDWIyg7tlDI0ZTQ4vMpEb052rhNlOY/ag+n9ET0ziQo9bDdvIsSaeiCeu?=
 =?us-ascii?Q?JkV1zQ/dmiXovOdjL6LYDUrxrMnbHnM=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 742c0dd9-2dea-4665-efb4-08df56392f8c
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 21:12:52.2709 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iywvM0RgGm5VOUY/t+Ayo2QdtYybzQazfWauz9WBWkuHzLxvpWwrD4c/sMn5ZdHcbQu4P46eq/a8YiFxorGUsSFUrAA5vIs/dtr8eAfYSFw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR08MB955147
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

From: Miquel Raynal <miquel.raynal@bootlin.com>

In some situations, direct mappings may need to use different
operation templates.

For instance, when enabling continuous reads, Winbond SPI NANDs no
longer expect address cycles because they would be ignoring them
otherwise. Hence, right after the command opcode, they start counting
dummy cycles, followed by the data cycles as usual.

This breaks the assumptions of "reads from cache" always being done
identically once the best variant has been picked up, across the
lifetime of the system.

In order to support this feature, we must give direct mapping more than
a single operation template to use, in order to switch to using
secondary operations upon request by the upper layer.

Create the concept of optional secondary operation template, which may
or may not be fulfilled by the SPI NAND and SPI NOR cores. If the
underlying SPI controller does not leverage any kind of direct mapping
acceleration, the feature has no impact and can be freely
used. Otherwise, the controller driver needs to opt-in for using this
feature, if supported.

The condition checked to know whether a secondary operation has been
provided or not is to look for a non zero opcode to limit the creation
of extra variables. In practice, the opcode 0x00 exist, but is not
related to any cache related operation.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
[Linux commit: 6f96f2fa152518d93ffeedbea781db50aef7f7dc]
Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Reviewed-by: Frieder Schrempf <frieder.schrempf@kontron.de>
---
 drivers/spi/spi-mem.c | 17 +++++++++++++++++
 include/spi-mem.h     |  5 +++++
 2 files changed, 22 insertions(+)

diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
index 667674c5f01..527d5e67aa7 100644
--- a/drivers/spi/spi-mem.c
+++ b/drivers/spi/spi-mem.c
@@ -640,6 +640,23 @@ spi_mem_dirmap_create(struct spi_slave *slave,
 	if (info->primary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
 		return ERR_PTR(-EINVAL);
 
+	/* Apply similar constraints to the secondary template */
+	if (info->secondary_op_tmpl.cmd.opcode) {
+		if (!info->secondary_op_tmpl.addr.nbytes ||
+		    info->secondary_op_tmpl.addr.nbytes > 8)
+			return ERR_PTR(-EINVAL);
+
+		if (info->secondary_op_tmpl.data.dir == SPI_MEM_NO_DATA)
+			return ERR_PTR(-EINVAL);
+
+		if (!spi_mem_supports_op(slave, &info->secondary_op_tmpl))
+			return ERR_PTR(-EOPNOTSUPP);
+
+		if (ops->mem_ops && ops->mem_ops->dirmap_create &&
+		    !spi_mem_controller_is_capable(ops, secondary_op_tmpl))
+			return ERR_PTR(-EOPNOTSUPP);
+	}
+
 	desc = kzalloc(sizeof(*desc), GFP_KERNEL);
 	if (!desc)
 		return ERR_PTR(-ENOMEM);
diff --git a/include/spi-mem.h b/include/spi-mem.h
index 81166492da2..08d854b1e52 100644
--- a/include/spi-mem.h
+++ b/include/spi-mem.h
@@ -201,6 +201,8 @@ struct spi_mem_op {
  * struct spi_mem_dirmap_info - Direct mapping information
  * @op_tmpl: operation template that should be used by the direct mapping when
  *	     the memory device is accessed
+ * @secondary_op_tmpl: secondary template, may be used as an alternative to the
+ *                     primary template (decided by the upper layer)
  * @offset: absolute offset this direct mapping is pointing to
  * @length: length in byte of this direct mapping
  *
@@ -213,6 +215,7 @@ struct spi_mem_op {
 struct spi_mem_dirmap_info {
 	struct spi_mem_op *op_tmpl;
 	struct spi_mem_op primary_op_tmpl;
+	struct spi_mem_op secondary_op_tmpl;
 	u64 offset;
 	u64 length;
 };
@@ -338,11 +341,13 @@ struct spi_controller_mem_ops {
  * @ecc: Supports operations with error correction
  * @swap16: Supports swapping bytes on a 16 bit boundary when configured in
  *          Octal DTR
+ * @secondary_op_tmpl: Supports leveraging a secondary memory operation template
  */
 struct spi_controller_mem_caps {
 	bool dtr;
 	bool ecc;
 	bool swap16;
+	bool secondary_op_tmpl;
 };
 
 #define spi_mem_controller_is_capable(spi_ops, cap)	\
-- 
2.53.0

