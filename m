Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E84606A32F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 23:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AhHiV7EX;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d/jZ4BxQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 206CF6071B;
	Mon,  7 Dec 2026 23:53:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yq_XhcUrOiXp; Mon,  7 Dec 2026 23:53:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B4706066B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796687592;
	b=ncmUSpYRv8BazgUv8bIpoxcZmojuTP2g12EWMtUht3MVvHVKTuk6e0XdeqKORa9vrpZb
	 c4KUJN7MEnJYBH1Qd/UY81/7gl96ZQ7s2sHPEO0DCcCOOlHUFLpCyg+vq6xMYjyH7SaO1
	 t//4bk3ZXtvwpqt3NC6X+20qBKEAix76T6JY9v1HRGuxxTDYa056s8W32XiRLoE9Glk1D
	 tDyYy/z8D05GBD8VH2hSqIWPOmB9WZ4WB5L/keI64q6vn75BxG3hD6YkaxCVO+9gBixDV
	 HeCq/W8EAaEdmceoQEgkdI/8wyTsEGuX60iKp8ersICwGgDIerCTPPqk0GKT68O/NPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796687592;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=my4lKnfMZpO/mZgh6/A8ycDkbKFchKkdpiOccLDV/L4=;
	b=P2nm/ryn0Je6LI5C4hoM9kW2RI+57lHaIAu6U3GX/fo9QZAT8NYklzjYTj8jli06Z9ks
	 ckAE+BRyn94gOLk66Oc5KDfqHAvBLrVcXPZ+HO6hmWBPJ47vdY43mcte6tJO+PfI6sm0y
	 haUKY6sRjiiC95EWxhByJD6V4tZDE2mEFIeojKY3AAt+dR1TEhnngv0PpFsHVLz7ovvO9
	 JCf6oRrXNK3l3WGiUuxPIqW8hXkb/qL6vu8Lf8pMWTw6nX/Xnq9pKCPP8qjD/1sCLhVRl
	 tfee9a3YRJ5Eot5nGXzMF0qFYom/FL76l8hHnis3pRcBMblCSV7P7ARFtYKmADwB1jg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="d/jZ4BxQ";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796687592;
	bh=my4lKnfMZpO/mZgh6/A8ycDkbKFchKkdpiOccLDV/L4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AhHiV7EXwSqaunKgwsBOgH9ZF699zwC/rMDb2AR3QK29JGq+71frDxiIRJCpVjMCB
	 NKiSE0QWDdyF+izbbTzone1rpEy/ihYXMJ4sWA1EJQifsV7jtLPmjRG31DsuKO73we
	 cz37eBF+pYI8ENi/mgAUl621pAQp4cEvpMnv5RXcErHyRQeUhDsunfBouHiBYz5fee
	 PN0yLtT9V9Bm9S2BS1gFl9XPk/J8k7kseK826Ps4UvVKH8Z7shBDd3cKhYBTecSE/e
	 aobR5mijQ4RIoz55skQ3mHLQOc3K2/eBNTEYUzmS2d8By4X1wOwHqOd5y3NZjSORw+
	 1sPmxZps6v85w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B4706066B;
	Mon,  7 Dec 2026 23:53:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 21AD949E
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:53:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1BCE66066B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:53:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lr7XKSbZ4IfQ for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 23:53:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF6AB60659
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=d/jZ4BxQ
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AF6AB60659
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 23:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=my4lKnfMZpO/mZgh6/A8ycDkbKFchKkdpiOccLDV/L4=;
 b=d/jZ4BxQ/8XfN8IXs6csRKpz1cTgyjp8AvWKkX/Bsfi1LrWwVr9oqdEGQ5tNzYkzFN65AXdBaruelbC9EzvrqVdOnrKAWouONEP1cCOIldHKH9w7YVSqFEOdQhzzFTzc9hhXXV0EKZrtDwVW7IuEMbp7y8hzT+IjTdLt1pxnotrpinkJIkl6+9ng0+mTLMVgBfco/WokAalwI4BYvQhD1i0xmuXuVYy4Yh0Z3vuG+jgI2UffUMvlq8yQSRCBUfP7HE675xW5XRWOoIrFwMPpjFcqHlvbFqU6iCoqkd65SFrATb7JMsw3FFxQtM0wBSvOo7lJ0dix25WLNL/T5nSioQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVXPR04MB10804.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 23:53:02 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:53:01 +0000
Date: Tue, 8 Dec 2026 07:49:36 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: ye.li@oss.nxp.com, u-boot@lists.u-boot-project.org, peng.fan@nxp.com,
 uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com, carlos.song@nxp.com
Subject: Re: [PATCH 1/3] spi: fsl_lpspi: Add NXP LPSPI controller support
Message-ID: <axdGEKqdHanBaLF4@nxa18884-linux-1.ap.freescale.net>
References: <20261204104553.791059-1-ye.li@oss.nxp.com>
 <CAOMZO5AkdmHpCrQ6fnTti-yPwenvNq=eVFJ3=rB7f4k-TT3oSA@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOMZO5AkdmHpCrQ6fnTti-yPwenvNq=eVFJ3=rB7f4k-TT3oSA@mail.gmail.com>
X-ClientProxiedBy: SI2PR02CA0003.apcprd02.prod.outlook.com
 (2603:1096:4:194::13) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVXPR04MB10804:EE_
X-MS-PublicTrafficType: Email
client-request-id: e8044929-fb73-4d9a-9959-5f8ab4b81ab8
request-id: 6b7ad920-b6f9-4b75-684e-08df54bd3a7c
X-MS-Office365-Filtering-Correlation-Id: 6b7ad920-b6f9-4b75-684e-08df54bd3a7c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|366016|23010399003|376014|10067099003|56012099006|261021123027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: hTQrdNO/Io+rmE4sfgxTkPZbcx5JneQh9J0+yG3Uff8FjE02sIVwjC9N89gp/IE/75sdtBQkMH+Caa7bPVKUKsLc25WQyM9FEJcjW5OKpvnizxyDe3RcWEBRVQTJlEvRa/YGfbm7oB5QyQfkkybHuV7cQm1J7ZKjyfO6xUOeOcclBmUmGjibqodZcLGFTRSnGQbrsNYQEXSxLsdeCNnOSm2LRdtWofB15qFjrHTv3M/BbpB+MKiKa9mHeLe0kB31u02S7MLHZW30tQ08eQneVIk+/3E/8XwJF2Ijo6eoZJyWABaY3dLFbBjC6lptsshjzCw2DgESboY9bqCal2Q0TlKF9ZUre9CkAK7LIQZP1qZd6GqH+05JGMnq3tNPwZGS9yw93cjv8P1tKNdINL0sC2wbv3riNrRWaDLRS6Rv9oPDwzbGRKnIcOde9b423Bnv81f/25yR3SzYq/nEAgI7DQTNKUU9iJKM5Korz350oeNjdu3zRn7GZdlbgD9rZXyYdhX0h0mE/s08xRJ/1z9Ol4sCWrTqx3wqIUg9O0Ix9bLoYiQVg1jLd3e3cE9DVo7eT6xr/b35L3BOZG4P1BjnPOfDHjMYhZkQjiRIeLvTdv3sSF9wuMXUZPb5tH++653vkcLNxMCgtdQDZVBFCap7AngE9B1XnZMizC/uRHkZ09w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(376014)(10067099003)(56012099006)(261021123027099003)(22082099003)(18002099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dHX31sIQ6peSexRMJ1JNfRb6itJCsj6hPz9XURJMUHixYTkK9pcfqW/sQolU?=
 =?us-ascii?Q?ovOez2XZq/kFQL95smM0KwTRls2IgmOo6GR8hiUn7p9nR37ur6GkWh8l9r6x?=
 =?us-ascii?Q?tnbsf21tI6qaiKtUU+DA442GlSjGgPm/qq55szLuSxhkzVPuu7xACFWVUkl1?=
 =?us-ascii?Q?9P648OECNaUrbaz/2rY38Dv65fcksOhpY4aJUOZTY1IXbbDcDPCEVr86UI/6?=
 =?us-ascii?Q?geOPyC1GRiR8kqm4yjytw8lNBFiE4fP7ECuAWE6L7rFagDgEzpWg7OK0GcFe?=
 =?us-ascii?Q?jeO7HJq4nKXhYnFTghhO2MjGRZBx4BTbCDiJg/94PvErGnqNVeoLHtRJbYP1?=
 =?us-ascii?Q?U8rLMMIZk6IlEHCfJhfLNGbE2H3Ec1eqhR9XfrjFfmL+1r75+EF2+v7FkJNb?=
 =?us-ascii?Q?hLdg8xqhr+8bfBu1h3qnJtx7VjRdFzAvDAFFYkYfCAEGv1RE5nIk9vmVGuZ5?=
 =?us-ascii?Q?e/ZBANtMyxMm49onmSwBQU589yOO2Tt+5Yuy5S0xAm5UkuapVW3C8TXy0OKg?=
 =?us-ascii?Q?r6uAUZCR10YgSt/YEAfRvaByVIglyvSUgZbpRwTqPOvS/svzVxkY79GVPkdq?=
 =?us-ascii?Q?zWLzb+6nvPBgFQq6kFfEHQvbUsX0PfKhGkf9JVPt7k56V1QdNquArfwOMUF5?=
 =?us-ascii?Q?Kgh7qhh+50BJC3jkzCbFFYbZ36NPbNfuHGD4BfMKBiT5J08VTnnqVz7Hqc7h?=
 =?us-ascii?Q?1c4tnmZWfL9RT4Wrk99YgKwlNXp/O0R25SvAm4/7ToZKvsZ50NPy32g/r5uE?=
 =?us-ascii?Q?eAPRNZ79HOPMrMoeBv84Z3QlX1vLaJCzTWzmRXR1kkx+5jscFDGwAVS4u0rB?=
 =?us-ascii?Q?RcOOQ074gL5EcySMNZLbJr5lxFUyQrXEKzWX7YIZppIFeDqGnUNIhI1G1odo?=
 =?us-ascii?Q?3ANi62GQc7dR4brAQUwsaceQ0qk/X5aSywLvkSx9C4Wc4pgeUUGJO7Et+4eb?=
 =?us-ascii?Q?wUVdqMfKxUg9cygrPSKQAjN2rkJiZTnvIutWU6ASbyE1AkLI3P0lH+qXj8At?=
 =?us-ascii?Q?+Y/vFHr/y3w9VSRMY47JGl6fLE+7xEXjV+yD0VF6WwZl6Di+ybf8Sir2KnKH?=
 =?us-ascii?Q?u1LconwzjRd2NV99lCpGYHYojvwQ08YLGjh3AGD6zLUy1wSP+c5dEIa9l7gS?=
 =?us-ascii?Q?RxrWp+jgnNi3ORgvNpNMXdf4melMbbz0LwXf6fxPkt8z+K+zeK7P1/xC4FEG?=
 =?us-ascii?Q?THQjwpAwCaYCJ3rJUHnA+8uGhHgLJqzkUjeAkEh6he+ZyynDBd8PToZDSLy3?=
 =?us-ascii?Q?L9SmBCDWq6Dx681whX+aW5iMvGvPNzjWLI9+z6JCi9ZBhCPvpEsgPDGUKu86?=
 =?us-ascii?Q?oVDQlz28HBgCgVyhGwxkTPWjlh7YrzbQehMXZLCB6NePkwVoIDr3thT61iuF?=
 =?us-ascii?Q?ZnnDO5Y04xSQrWQhbBEEYVt8MXEm2l9eXtXGC33f+LP+hztZJZBHWEBoBi+a?=
 =?us-ascii?Q?B1LFzFzmgx+ja5GFsyp6doHzoHC87iUukxm7GXwA/pp4FMf1QeTWD+m1sDqE?=
 =?us-ascii?Q?XUzp0q5DIYdMHI9GLzyWeQlSnr+19mNr8KptVy4hDVqdXBR6+GIp4jTF0qt6?=
 =?us-ascii?Q?qoilfC3xodNaxI78DHcL9Z9rhPRw9n0D05BekqPUgqW1Vqxz0wpsleak/Pm+?=
 =?us-ascii?Q?98l7lMWfij1uVnDU6mUL1BQVeoFodZUaofDGfBFd+4sbYvfjo4zzaf32l7QZ?=
 =?us-ascii?Q?BmqD7UW9ClWnaXeG51t1vKlX+uzFBUs4Cb6IAfvYJ2BrC6XyagkrriduKzHI?=
 =?us-ascii?Q?xtlVrYL11ruiUUB6KPmavj/qybLRL7M0mjPUqLbcxZp+sxTPYkbR?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b7ad920-b6f9-4b75-684e-08df54bd3a7c
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:53:01.8565 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /LnCS0MCTQ7PkLWnH19au4bmcEmi/zkZkieqJKMxodQkesuNzZOewmtooqKi5GRrNSSTD0QeXWXilNlccAIxQnRTtbz3WzWb2lNz/2zWNlVKNz6TSeapgK21xAyLI/vZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10804
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fabio,

On Fri, Dec 04, 2026 at 08:39:08AM -0300, Fabio Estevam wrote:
>Hi Ye Li,
>
>On Fri, Dec 4, 2026 at 7:40???AM <ye.li@oss.nxp.com> wrote:
>>
>> From: Clark Wang <xiaoning.wang@nxp.com>
>>
>> Add driver-model support for NXP LPSPI controllers.
>>
>> Use GPIO chip selects and per/ipg clocks. Support polling transfers
>> with 8-, 16- and 32-bit words. Native chip selects and DMA are not
>> supported.
>>
>> Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
>> Signed-off-by: Ye Li <ye.li@nxp.com>
>
>> +config FSL_LPSPI
>> +       bool "NXP LPSPI controller driver"
>> +       depends on CLK && DM_GPIO
>> +       help
>> +         Enable the Low Power SPI controller found on NXP i.MX7ULP and
>> +         i.MX8 SoCs. The driver supports polling transfers with 8-, 16-
>> +         and 32-bit words. GPIO chip selects and the per and ipg clocks
>> +         are required. Native chip selects and DMA are not supported.
>
>Please enable at least one user for this driver.
>
>Otherwise, it just becomes dead code.

I see the patches are delegated to me. Will you handle the patchset?

Thanks
Peng

>
>
