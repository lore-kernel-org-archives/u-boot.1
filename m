Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFB1606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Y69LL0w5;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=5UadpJvl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCC3E405E7;
	Mon, 21 Dec 2026 02:41:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OYzZF5p8Ff5F; Mon, 21 Dec 2026 02:41:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6C9DA405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797820891;
	b=q7ly6v2SYjPwivc0IxGxf/hgWpHayiZE7w3K/QIRE130GzI/5OLx0xj0KOSGIp/aIVLt
	 meAnXbQhchxDlDxjEkFd7CyNeKfFmfHs5tgUsbQnbDi8gfuEcHIjz/q4GsMRzl8Mi/yCc
	 B8wpmEBjgCWkmW0977iZNHIpvD5dLyST0btFULFOG5EBkjfu4jAeJf8RfRzLW0ILP+0Jw
	 T5M7MvvWuYGnrTdLaNiV7+f+izHlikX9fz70wKum5n60RHeWzRhBZF03MSS7JJMcU8eXR
	 KYyneahyCfXDD014J26kJs+SQpVhnQmFtdKvhygd1MRqbJvhs8H1Gqnw/fPAL59F0NQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797820891;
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
	bh=KMVpmXE9E7R4BfsLH3t8ZAkZSvyHOb81EkzlzYGYTRw=;
	b=OTrcCChXffEheB6wN3bbpUz7bV3OsakMEv9cB7Knly8Vpfz089gabgVdGI2wZRApvDps
	 Kp9FjZB/uiQoD3StG3kZ3EbwgeFre/67Q8hHGFkKWjwyR3++tDEk9kcrvntTApXvQ9Tog
	 TlUwISSv3oOybptxh2IODB6Nwkw6MGVGHanZcjSDA9iCBObk/SRM4lymLPl3b3f7ypPt6
	 9wIPhfelQxlyfAaA3kmIcQq5Rq+bPBJStOcJHQwwlBfTD4O8/Dyr1U4lG8AjS/+i2sbyx
	 HEHxMmI0+HLAYTV8gwJyKsvYsphCpQ2pWFoRn5z9cnt0GlmHgKqILccfWIt/jiKaV1g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797820891;
	bh=KMVpmXE9E7R4BfsLH3t8ZAkZSvyHOb81EkzlzYGYTRw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Y69LL0w5oZ6ajxxsgQGnfSF+NKcJVDLG24FiwvnHY2LXsQiMPFzKUWKjgwBQeTyKt
	 csOpmdKpIb5HN3puFSE1uWHC4RHgpBNuf80N0+1ib9Wu7DJdtueG9MyD/ycMYC4+q+
	 wYORfEAMNaIC5EI6HJoURFrbIAXRBrRL+qsHQmQYJFTdTJrr4T5HEg2fvpbWXn2VQG
	 qsAqBJ0jJ9WAuM5pBwzUYtRQ5hwyzIM7hmXQyZmtVtE2zo2CCzxHSN5wvJ+AUk2VBw
	 OFBSIjZWQJwJ4oSKU7wX49nvbcLMw6/KtFhqzE/LsqZIw/Sw8bc1eRLxF3naCsfjQI
	 kHZ1QjFOxF5Nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C9DA405D7;
	Mon, 21 Dec 2026 02:41:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 537EA2A8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 39431400CC
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kaaDPGn76OdX for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:41:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 580D24006F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=5UadpJvl
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 580D24006F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KMVpmXE9E7R4BfsLH3t8ZAkZSvyHOb81EkzlzYGYTRw=;
 b=5UadpJvlPoh+CrMpnd2hi9HXz6JoDbZPzU8yOOpmx/dlC3qLGdKIbgLnSG56DdDQdIoL4HQ2BDMlicYcUUxmkK8APupFzxvZLuY0iXuic+oqdkkiCvRL+hzVxSz1jT/h2hhm00ZdHcSOC5cG1YBAEpASoE0sKkOQsQ++NfDUuS5frJcxnSIEZQ3xdPn5An5oP+0j1VWJlX7Ucqm2Enu6istAjdsvUH9fJj2PaEvtmbGh8Je/mpngogGUgmQvnlo+KLjvW5ehxZeNioXktU23Dm7SSpcy8rNoKSFx3IUf4D4H918I87LP0iSdez7MfjPbWsjKjTbjahz+qN6MGwzXUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by AS2PR08MB9500.eurprd08.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 02:41:23 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 02:41:23 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, Rasmus Villemoes <rv@rasmusvillemoes.dk>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 u-boot@lists.u-boot-project.org, Harald Leschner <picohari@googlemail.com>
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 1/7] lwip: use ip/mask/gw from first iface if interface
 specific values is not set
Date: Mon, 21 Dec 2026 05:40:47 +0300
Message-ID: <20261221024114.1233525-2-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261221024114.1233525-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P251CA0024.EURP251.PROD.OUTLOOK.COM
 (2603:10a6:20b:21b::29) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|AS2PR08MB9500:EE_
X-MS-PublicTrafficType: Email
client-request-id: 65ba9f99-59f1-4e17-96d5-75da3c19bc82
request-id: af8bc431-6e79-4178-dbc8-08df5f0be6bd
X-MS-Office365-Filtering-Correlation-Id: af8bc431-6e79-4178-dbc8-08df5f0be6bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|52116014|23010399003|366016|11063799006|56012099006|38350700014|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261009221727099003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|261026140227099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: da19/NTOywWpprgG8cHWWmH+jUGtcGQj7xUHV1iGdHUxEcpsgTRsnHP7psRMLKrKg1knTAEoGtqGPHFDHnrObnD7/3ZoSVrpMqCj8pi2VE7+cmXpzTBFgHP8sjCgzU0mYZN7P1dpXq/jLu7wqkDpST4kfTqZzi4Jqt/8FPScRI3F0ynIlILxCzCtyuZ7Us0+R2xyIQta/rBgto+6HL/dN9CyXUAamz2j16G3oEaLhQ5RmDb2HyK9ALY5NEloIwqGbibOy5WyayLPHsLYTjT3zcy/sZYYhNPN/ipZy572FGl5p0tTeKj+eGDhtwymOZDXfMcDJgA99aqIY+EZ7yYLTKYzfzfn7fUkTC4U2tt2gC98X61Ar+rlrrqwlE8AO/81yyi472YM9aronCRxZdzy47Qje56aS7bovX+rENiHguJuqVHuhUiy564njwLIe/wnKnJpO24Bsz9DezwOS0jGNBcKF554tD6P930Qo614JNgoZB8uWmjts5BcBy25kFytWfOsgrGLfRhQkwnWJz5lNUEB1suFFh3kqvS9VZ+rUGadk628teA8NKgaU3XERgqNyUVwbrf7bcRljdLe2vF3e/vTC1J7UL+Jk6rQkr3Acr/hx5hggwQQH7NeiZZ00UqegGQ21/lo8OaI8LFQI54QbsTwbjpkZQYQu0CEkGA18HA8bQAD1oB/Tza7iANvlHIQl/Pm6/oTZqJZK1Ww+AgyEbTZY39zlgxV0lXzvyvrwSQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(52116014)(23010399003)(366016)(11063799006)(56012099006)(38350700014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261009221727099003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(261026140227099003)(261028144727099003)(261102123227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gcswE9iK2iS5AKuNJI3d3Sed3z+Qov3QveunKE2f87xSedJHVqaiJeTHVU/0?=
 =?us-ascii?Q?PlPBzjZRI7koBzXQrcKTbHICj5BNX++0pMKvHaTQYD8lIxBnlYXj3XdArbWT?=
 =?us-ascii?Q?M+ZVR0AsTuF6PRmF/bT394swWFwk5EEHmzf6ZWVF+8HA2w5r14qp+qH6CEFM?=
 =?us-ascii?Q?8D9Gq8CUaWCSQWfhXJjsvMgOQEBH2S2Wz1LM+cTkO0myghzFvzEPdzaw9OlU?=
 =?us-ascii?Q?H5S1B0o+z9B8NzdZTMdezp8viHXljE/rnjIt/DeONyIS0HLoOnWHMGi5GotG?=
 =?us-ascii?Q?eIFwV9xPlC//tualITAamvY9GAwPoGE8sp8z6oRxOWJtujet8lId2jfYgH8p?=
 =?us-ascii?Q?MJvl+4AluGdu9BMS0pSkSGNkNibY1Uw81gBNuZsAViyjdlJXb4YFHhDerTfq?=
 =?us-ascii?Q?RJgshBEUqCzNXf7g72Cmx4+d32CXmlXA3RUpWpCwUwTlnBVYY4k560mt+gnd?=
 =?us-ascii?Q?T5qCJVmXSOwXOpRD+9W2zT86ptF3ZFMehXLX05VnvDIZMnQ3yKZ+/LCXbHuD?=
 =?us-ascii?Q?d+43802C6/A/QEbEC7pbXWHU3z1MRbmsZgAjJ/mf181YZHJAwlWdbxDNkB1W?=
 =?us-ascii?Q?DsvaNXapQZcXD1FUVCyLeoHIaa5LPH7cu0QxpfrL9QzJDjSFdAc/Rgcdhh9S?=
 =?us-ascii?Q?8Qaqx3EtV8LXU0k3A1i0UO0f+Rv+Ry4QKTdH4eRfMNuVIFAD6C3EiIoESlpq?=
 =?us-ascii?Q?7eOFnIOYXXV2/T7ngWATTMuDKoVzJqYjslFQDfKgYD7qgt1iG+i0Qjhusi45?=
 =?us-ascii?Q?aEk0ZMnK43YnIuGcutsv4bvbU0lK9PblLMlMFUmVcuGX9T1XsBsrFZfpaV+g?=
 =?us-ascii?Q?gHEugFt0sppo46bhFJ2NiOGmRTZqVr2gIoMlbLyxNI3BuGjzB3RaWvqV+02m?=
 =?us-ascii?Q?EpuVwAPh9lPr25BU8jo3EP/wf5L9obB5iP5S7r/BlYGz0IvxK8z43WjpMHXR?=
 =?us-ascii?Q?4nQwWKci3n+z2DallzH0KoWfHOhTdb2+tIhXJWWnBwTTA9pXuqA0ge4IyPyW?=
 =?us-ascii?Q?MXViKoBkWdhtdWp3MiGO+f2BGXOsxEprggGfzaA3vzz6ys8/Zfv0ebMx+Xn2?=
 =?us-ascii?Q?BemFYBDrXhu7PjGKpqgO0uXcMgraTye2BvdAHLLarbWU2r9X8TAnmCMd7pZu?=
 =?us-ascii?Q?F+UXUEVwfn0Qdnqe+6gImXu7nbxnrBc4Kqnt+KskEB0fjp4RaP1pXaXoaVki?=
 =?us-ascii?Q?mHix2yRjZ9HN5DIUDMzAhDLIjPTxnIQZpRvpy7bQK70mxMIkbm+sj49mjsBT?=
 =?us-ascii?Q?80yHGkKzpb1gI54KrFcvynvPNeTFuVGYodph/tdAagKKiU9IYlsCiQ5aZN0v?=
 =?us-ascii?Q?UAPJudrTKfJDmccaZ5+slZBo5SoZaFpHxtdHQL9injucfkRfQPEtDDGDrl20?=
 =?us-ascii?Q?6scrEYvwhC6P3J8uLDa6kKkJu04jNHULZqfDOset5/+rfjjrPOARMfuIV2Cn?=
 =?us-ascii?Q?bOInw4Tmgf5jMAMTkf2EvgOmLG+7zFa7SIMJtHi5d4QCuy1CE/lzfmcbXbDL?=
 =?us-ascii?Q?iezwFMurQp5hMh9YPbQFT/AWziRdDEyw3lTAJrleFX+2LYzczK35+cgkYYag?=
 =?us-ascii?Q?oWd8gxskJ9/LfIx0IGiWop8i4IY09mg/o8lZZgPCGJ+zKh4ZyqSOV4QVGqzf?=
 =?us-ascii?Q?UeQ0kl/UpoWILj/WtBEIh8YQv6MiiT4KWJuwsp6YgCM6vCMzMKEUE0mX51w3?=
 =?us-ascii?Q?YTLg2NgLTxEUvYFJVQl4SUCSPYnvt8FX5CM9ZDj0U2gfNR0dvcRiC9XqHZ1W?=
 =?us-ascii?Q?MA4qX1+cUFPaENwsebX3I3eU2DIbcH4=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: af8bc431-6e79-4178-dbc8-08df5f0be6bd
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 02:41:23.1859 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AhndiSZD+3YAznlKuZuxOa2toLND3hJlqr2CsH/ot11i4N3f7cK5jhjpAK8ldw8jnawsV+kYIdN6cP/fH0fPV895U7McH2FFWXOk9jUQ78Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9500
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

lwip stack uses ipaddrN, netmaskN, gatewayipN environment settings for
second and following interfaces. If corresponding values are not set than
network can't be used.

Lets use ipaddr/netmask/gatewayip in this case.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 net/lwip/net-lwip.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/lwip/net-lwip.c b/net/lwip/net-lwip.c
index bbd5a233e3e..47e741fd6cf 100644
--- a/net/lwip/net-lwip.c
+++ b/net/lwip/net-lwip.c
@@ -138,6 +138,12 @@ static int get_udev_ipv4_info(struct udevice *dev, ip4_addr_t *ip,
 		sprintf(ipstr, "ipaddr%d", idx);
 		sprintf(maskstr, "netmask%d", idx);
 		sprintf(gwstr, "gatewayip%d", idx);
+
+		if (!env_get(ipstr) && !env_get(maskstr)) {
+			strcpy(ipstr, "ipaddr");
+			strcpy(maskstr, "netmask");
+			strcpy(gwstr, "gatewayip");
+		}
 	}
 
 	ip4_addr_set_zero(ip);
-- 
2.53.0

