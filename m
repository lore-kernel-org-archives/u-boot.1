Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D922F606A683
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c4BdaYwD;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Yn3434LJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDCFF606DA;
	Sat,  2 Jan 2027 10:48:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OYs9FghuAiZx; Sat,  2 Jan 2027 10:48:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 090C560611
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798886922;
	b=DWlTmmsoHhPj2g33hG6c30Dg6FRuGD5DE/7xvaVb9wTbGrpjl+ZuxACXy+xXuhU9W3on
	 aDb2YHf9V2jhO6TQwnu8+FMgj8zx39vWtLxnhmZcuHYYXBn5GBiXKXYxML4K5cU+Ey/Jz
	 O8xgo1/kyT1vs56ViUJSDcBf3lJ2xHzB3vmO4zSfnLbu4ImwrvlVU+JRlQIBEpsYx+No0
	 jsXCw8zlXIcakUNFP2LZ9PraPhNKdNOuUhCy9YGzLj0qZhuNnqMZUtYNseue4lXXGPKXk
	 F1D6HKY2nSyrVL2sKdlQBU3d7sFuKP0WzqaNCII3soLthtRhGjCZCKORvS6oHjZ+kyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798886922;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Content-Type:Content-Disposition:X-ClientProxiedBy:MIME-Version:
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
	bh=/HtbMACm6ZGSHgUkWAkOzLFoDcQragA97G8JdYOnAOE=;
	b=TrY7wQvyHd+Wl9lOXnLnKknVA41j15CkQy6d1yDrg8xy72vZFVAFGlbuuRbQjqiUYJwu
	 onfAduPF8bNeR/4rbfN4m2M0fSCnNwG6J2R4tEiaXjVYrzUK3RSfkM8THun7LocOiswVU
	 zcbqH12qbF9/U0kypTd85K26dxN26F8CNyycFWgZl8zHR3kmdbE//72Htb8IkBZRMiCLj
	 PVvnFaGRkEcP+Vtu4vTBBkOnPljWJxzl8UNBp+PhSiQomWTEC3JsrOp0VbwbHzrOLj3TH
	 1TAmZhz/nj71IY1C2ue6Zpuq/dwIAlk6rTY18RnANCVny652gMKu3/CVT7kE+aZ8IFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798886922;
	bh=/HtbMACm6ZGSHgUkWAkOzLFoDcQragA97G8JdYOnAOE=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=c4BdaYwDTjnfN/9jV1A1xJacW5QEkFj6bg1ek9hgVDcmC3NpH3NvRUjCY0zzVdmSo
	 A3aHQnYY9TSZTjluESVDHN/IQ01gHTrncXJc2SWknHUqXY+FSggMOjLkLr9KExaXx6
	 eAka0mqqGgOXnfZ1FmPvcnlt9pMIQqRqtsZzWEjtTpAkdpx1VxApDSZAwgm0NCUBvf
	 f3ODAQLROU+IRDvqlKDt6cX+pMZRcj8x0yyOO2AM5FNJNELwzyHln9LqspHuYz2ZKR
	 xzU9CvU45eyuFF0M9xsuW4OE4HEcKrywVr4UxH2wG4dL2saZp+YJ3KkSNeIMHz+tsF
	 jOmQ3PM8YZ7zA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 090C560611;
	Sat,  2 Jan 2027 10:48:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 15EB3106
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:48:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0765E4058C
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:48:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zIRDsDI8qHcK for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 10:48:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 911E54051A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Yn3434LJ
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 911E54051A
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 10:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/HtbMACm6ZGSHgUkWAkOzLFoDcQragA97G8JdYOnAOE=;
 b=Yn3434LJWNN18GzV20ijzBHNYXPEUJeSc1KlV2FCuTUjPB1N9KzXpKM22QqhCx+lFfT+RXWMMOaH0GHFCFQP+Cb9HED5bc/hJxKoPyv5PYLs8Lii5cn/0H50zZlqOZkDsT8P8rBzuDrPem180tom5hRoEW9neHdwzjPnfMtfdbDbYStWZpZUrrDFIqELaOPlCFM5Tr7xQj101PqPrQeLOrNNv1EiirhCR1APsLYb+0TSvEHn8M5Jf5xXGInYs1CLwBoILAQzb+eHwfHNGuOTySWPvUJchgkGQLiDkEPTJdBe8zdWA0s5MG2tU5sdrpXq1P8S4HT83ilvfi6VtFthzQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by VI0PR04MB11613.eurprd04.prod.outlook.com with HTTP via P2P;
 Sat, 2 Jan 2027 10:48:32 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 10:48:31 +0000
Date: Sat, 2 Jan 2027 18:44:08 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Bryan Brattlof <bb@ti.com>,
 Vincent Jardin <vjardin@free.fr>
Subject: [GIT PULL] Please pull fsl-qoriq-next-2026-01-02
Message-ID: <azjU-O7q6YFnPHTk@nxa18884-linux-1.ap.freescale.net>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SI2PR02CA0008.apcprd02.prod.outlook.com
 (2603:1096:4:194::12) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|VI0PR04MB11613:EE_
X-MS-PublicTrafficType: Email
client-request-id: e309ca3a-0ad5-4105-be35-515faafbf647
request-id: c78fb925-62b7-46b5-ba0e-08df68bdf13c
X-MS-Office365-Filtering-Correlation-Id: c78fb925-62b7-46b5-ba0e-08df68bdf13c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|19092799006|23010399003|366016|1800799024|376014|11063799006|56012099006|261009223027099003|261009221227099003|18002099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003|41080700001;
X-Microsoft-Antispam-Message-Info: UTe5S+nxlOZZaENc7hO5dKNQAhFVOd2Wbp+hSou9JTD2l5daqhg2/BpKBmUShcfRM63Bj55rGi8Dbxz7Mr5FATJs/p/C3MV+WIjutoz1JPwXuehbhPfYwrjDEAEvL1EUaYdyTABQjkXjiS0Vrq7dDV9BWBx+nnGSl2b5/V/Jc6IazCLKmmjmnPR0nlsMmOzLy/apPmIUlCdu9zrNY8JEK2781+MV7icn3bDIWxrZKUHWctdbpb15yNeGEyJWzZRXxdcUwt+FBJ9g4BfI/nwoox34kOc9iE6EoGLDiOyGZ9IWfflAQls8aKUJhre+ALRws+bTCQ+aQYxhWjC0QBsBamcxVoaDTYvw+qCt+TPx7WxfZ+OUdXomyh6BWuYUG2zIkySbPX38KfPK8Ja3O8TNmSPAOf8CpHT1wzzf5qqnPlRO90tMzgcB+TqhOACkTFSgPFzDlMgFchnQu/sEH54MQDT96EWcNYtOm5Nl/L++eYdqbBse6FNdT9OKeBfzKS2sYjDch34zpPGrIg7J/ONhLG56hV4zyz2XSIdntdZinttxz/Y+/IzTzSuBMZwQYf8YqBTP562litQ8z09cEwPg6teHm/Thk5vQXAOS+9X4GDysOEL+pwcGtP3/27S2wkCmHXBPZB+ZR0HwEJiAT9aun0gvDkx+M8dLYsdAa1oCvuo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(261009221227099003)(18002099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EAabK1QehoxvlFbqMmhduAm+Ytjj/bfNLdj8yhgmw0i53FLVhfbfU4zEloLI?=
 =?us-ascii?Q?YeNFlDKfZ+FgMov4Fy4o2XEcl5zZcnoGqv2oZ7oRhC8zk4lCNj2850E8erxA?=
 =?us-ascii?Q?8qYmQ2XlHY/Vgv1PPNqOCSQLLddFxLq/Dy4znbGfQWyHATTp0GljwVDUTyC1?=
 =?us-ascii?Q?hVwNVbIkJI2Dl8fN0ll1FVMgz+8gAaMiOmtop/CSiQfK0ECKwMArQ+6XG9jb?=
 =?us-ascii?Q?03G0GbRuWVGFBo0SvtZVayGBICzVQC9EiHjkFAQBQnRKqNI8lLf+cP7KfPEN?=
 =?us-ascii?Q?BTNqPNN15lMgmhuxjhXQKP6/F4TZOc+55riXvhcSrvneeVW5ijPW+LhZLItA?=
 =?us-ascii?Q?1Ftw2sbSzjeP2y45oWSxtgtpzxgpSkm6JhVk16ej9CegwcS66fehW9QQMbl8?=
 =?us-ascii?Q?3XIH/VUwIPNc9WcbfgjKrY5q3agefBJL4RjZIMjY4NNsUN4SSpJ9vDmRwiPx?=
 =?us-ascii?Q?csvAvdlp+BcclT9ybPisTUwyZ5q8Q4OIdm99yPexjcFQMFTzGAAOZ+wkMzXX?=
 =?us-ascii?Q?K0xXLGKjQr+1eC/Ph4RqPj8tQuG3onHvNLiplzS8IZGZGwuXr0VF1olRLenY?=
 =?us-ascii?Q?Lm1q+JnD/NRREJrcVVIn5NJ662Lt5thC1GZ10WQGospZK0OpJmFoJuHQ8BfU?=
 =?us-ascii?Q?5lJ8ZGTfRmgQnhWvfI3QxLwy625ZB42IIcMCjnAsCrBXoQjTZ+j7DGvSVvwt?=
 =?us-ascii?Q?p+HUUKFT1R5E0d1S4QvqYc0WCfD+uFvFt3WDFtaXifrsQwMZTi+s1Vd9owI2?=
 =?us-ascii?Q?Q6vikC88mdJRdMIx3r54XOnt/GqIyXRcFhsmJGFyLFpd20IjZSztGkHzwbl1?=
 =?us-ascii?Q?rBVm8ZMau2fXntH9q/xqmK64WiAfJe3EYiQ7f1ktsd0IKOFLorbS+tXpnE8O?=
 =?us-ascii?Q?D+u9OWpa4Vb9dUm42O6vU60iiBoz6jKIfaiy6Au9ybUqgmZHAy7whQJYh66X?=
 =?us-ascii?Q?BEGUih93z3O0j1EORg15puImFYQ4vRlcKjRyvYrmX8VTdFo1js2h8yodsVj2?=
 =?us-ascii?Q?6pWGMvn0A7pvjBZzEt5MzWlKhiSZML4C5XjLOYDURvLNyDHhp0gxbeZHRHiG?=
 =?us-ascii?Q?KtxvkruH9BnL41rhCN+SR7IKE9ZrO/Bczdq/LJe6ygVMDqy00M5CtzMjs74L?=
 =?us-ascii?Q?AqGOCgFkqNHSWjZyTQprjHB5jEcqirZIkFiQH920wLbyS5KvuadspHz2ndEg?=
 =?us-ascii?Q?LgBWbe6FwF32fI0ouO7ATuW2S4ZiG8Bc765efAI/GdgBfLvxyui+ivbyqoko?=
 =?us-ascii?Q?OgwNDxUnQ8ou8YHL0UATYrcer57LApnF4IaR0WIuJA8wriuxzg+zBRO9tSgs?=
 =?us-ascii?Q?7eucAXPQCrBak58zhFAh1OhC9XWHxZtwP+Ae0dCb1gm9+uGv0jKRM1AqOOGv?=
 =?us-ascii?Q?b1UsN+7IiouUvE4AA0r57hT4d6vPp9MqpRUCVVidBjZBPdPv7R7vEbHQJ5M5?=
 =?us-ascii?Q?1V5UKOhigVWS0ttvsrV+G9ilc+ZgfdQ5jnlpbaYUknYLtYkX60VB/VpyLSdd?=
 =?us-ascii?Q?qorr4w3PUO+u9SaIlVXccwTnyRW7cKYaXUPcDZuLPVnCy9tvhsNoE0TWRnZW?=
 =?us-ascii?Q?n1oSppUgyLz1yhQqOkVyy+/vNKWI8LPxacfm5RGL63ohhe8VphJntcPgwh0i?=
 =?us-ascii?Q?CrhL2gi4VhM1OBfp84WN4knGn8gVoxtQ8PzrmDr4c/o2Uy11qIbhc2bgx0tH?=
 =?us-ascii?Q?skINR04Aqokx8qvq5STxj4HOsQ3GcZLL5TEIqwVtu5o/OvgtQKYYOGPvKmL3?=
 =?us-ascii?Q?fQm7BwzR111oILBRMAZnTSBgcazJR7kk1gLFOxjEaXHRLU1tcNSA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c78fb925-62b7-46b5-ba0e-08df68bdf13c
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 10:48:31.7925 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ob+NZli9yLi/z6BkChakBl3JRxOCUte4J0vELCpH1Vj2PiRPZenDeNM7yqh44rQyMTp53aCwgFnt1CAVZUW1iFEu2L058cWX71s66wGrr/6dXHZO8QWdiQpkudc8MSFP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11613
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please pull fsl-qoriq-next-2026-01-02 for next.

----------------------------------------
guard dev_read_u32() with dev_has_ofnode
Increase pin name buffer length
Add Layerscape RCW pad-mux driver
----------------------------------------

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-fsl-qoriq/-/pipelines/2673

Thanks
Peng

The following changes since commit 5f65eaeecaa39006fb343c345d121f6ab182a26a:

  Subtree merge tag 'v7.4-dts' of dts repo [1] into dts/upstream (2027-01-01 10:52:48 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-fsl-qoriq.git tags/fsl-qoriq-next-2026-01-02

for you to fetch changes up to 719c2b4248b19bbac037baa96c8fe5c4ff300d2d:

  firmware: scmi: guard dev_read_u32() with dev_has_ofnode() (2027-01-02 16:55:58 +0800)

----------------------------------------------------------------
Bryan Brattlof (1):
      firmware: scmi: guard dev_read_u32() with dev_has_ofnode()

Vincent Jardin (2):
      pinctrl: Increase length of pin name buffer
      pinctrl: nxp: add the Layerscape RCW pad-mux driver

 MAINTAINERS                                  |   5 +
 doc/usage/cmd/pinmux.rst                     |  58 ++--
 drivers/firmware/scmi/smccc_agent.c          |   3 +-
 drivers/pinctrl/nxp/Kconfig                  |  11 +
 drivers/pinctrl/nxp/Makefile                 |   1 +
 drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c | 424 +++++++++++++++++++++++++++
 include/dm/pinctrl.h                         |   2 +-
 test/cmd/pinmux.c                            |   4 +-
 test/py/tests/test_pinmux.py                 |  40 +--
 9 files changed, 495 insertions(+), 53 deletions(-)
 create mode 100644 drivers/pinctrl/nxp/pinctrl-layerscape-rcw.c
