Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87503606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 19:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=03gK7cnU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4EEAF60B02;
	Thu, 17 Dec 2026 19:23:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gr8LRm4tDQ84; Thu, 17 Dec 2026 19:23:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CD5E860F2D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797535432;
	b=kbXcW67gBhT69JqXSQC62phi5zjrR03H24ESkrMTpNvu/4Y1XXQwjz2lm48DiFXK8Yj/
	 FeHYlVW5uQtwOYPVyYvD34qjqe7FbwNB/GdeY63jIEj0bvHZjuCOQ8lGSCQzd8IkMuGW/
	 rrPSz3zpYZR5Zww55C2vtk31gph6YYxco72XspfqM8z8LIpBtLWkD/+CkyIWeRkEhR0XG
	 2nC8JGJ4KJ/nIXGNRst2J8lv5osoSKyJBaCNbfp6Z9urNtzAh65ep1Uu22h2p4spBSTwe
	 tn24UsEN08+c62hNm532yunHOAjm172TDGOHAiS/NFI1hisWdy9cJfm/m8raiZRfHPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797535432;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=Bs7KvSkpFWPinPRK9Sb4Y6czD+S98kSnFNZLUdtjR8o=;
	b=AqjKXCqesNWLzOwih65RLsCxoAxg1Nmg1N9OOTr2MY6649GUtJFex5FLx2HFR6K2Kg+r
	 3duw7Tgb2W8cVnvFp6GhvjgL4CZHniLN1+kM0WhuGjlV18uF+ovoNr/WDLe67Mna02iaS
	 sKEl+neOgrw9sq21MNduDOjFebilau61z9WPfNUm13FUofc6dmUpKFNxxCU105gfkeYvv
	 UMrGyTFxTflIwiEo4P5WaT9zLn7C9HVVqvlmmwi9YxBYTpda5yuYhjJVVcgqjD9s9d9aN
	 ZZaBwxqptg9zYLC74nhjN0y2pSrVyBWr9FiK+rPp5l4kzV+lkgdLWOk5VjHaNXDZQwg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797535431;
	bh=Bs7KvSkpFWPinPRK9Sb4Y6czD+S98kSnFNZLUdtjR8o=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=03gK7cnULy5cCUrEfZz17siN/MzdAkXTkLQbJQzcgHMkfkJPAEA5MoeFPefnxdbNe
	 LgaDjcrzQTiBVtpcm/zyHEDPcv4NS2x/7vX1g0xqspUFBj+d42wRqoJ2XmsgoQZX8v
	 QZZsYnqkaFUWNmZsOY21tMIE4NbRL44aQSzBMS3bZXlzJySbDoJzRchcpFjLyyb5X4
	 6SMJn9MY4pU/GHqoM/+acDISHVvSgwpWFznSH4gVSM7Co8Wmi2+5u3jbLNth6o6XCW
	 y/L3nfFXYINpjy5oG0l+NhwnNhhtfa6Q0xo1QjU45Ofk/MEILI3jUnZtWjHNC9tRb1
	 +mf6uVUwq9fMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD5E860F2D;
	Thu, 17 Dec 2026 19:23:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A9C25C6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:23:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9B3588227A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:23:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ATaqtCNz3beV for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 19:23:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1EBBC82243
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::730"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::730;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20730.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::730])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1EBBC82243
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 19:23:44 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0727.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:19::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 19:23:36 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Thu, 17 Dec 2026 19:23:36 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, lukma@nabladev.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] clk: Use the provider's own clock for a default parent
 without cells
Date: Fri, 18 Dec 2026 03:23:17 +0800
Message-ID: <20261217192317.995148-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0017.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:5::18) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0727:EE_
X-MS-Office365-Filtering-Correlation-Id: b888687c-abdc-4d2d-d301-08df5c733f0e
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|38350700014|10067099003|261026140227099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|261102123227099003|261028144727099003|56012099006;
X-Microsoft-Antispam-Message-Info: c0sxjaoiPy1+M/nsuyWtwLrZxehiQFDvWpAYlp/A6x9gJTDRIoZWXJZ//5ps5KnbSwhU9skzXBLMimW4TqV1nNs7n2zWd6eANG4fVClCCrNCE1jkJsnhT7tuPCGAEoH+9Ui9SueEJoUIU/goFSQ36HH21Cqu1irWFBT7clR+mUzm44mSee6QYcNDTl9LCA/fB7mZ7q4+3SzAOtkzOL5SAmloUAOKQB6VEVJRvgpJQeDZyDrA62AIhBCjg0zvSGlg7MbRk4WdbIlWaWKXML1f/avGhf3aTGpNpSMMDaimSRPPrBlvEe2JlusNs3OAMZ4gdlLOflgudY5hVjmUqcEWsBrIinXIRmvagYpVUMz0DvYmfJct/YlGpf3w0b9q1CrQL++gxvp7PrcKDV6E+uehXr5Y+NVxMq0Fh1wVZKkYepJo+sY/0j0eyC6/9aXITZycyglXkKpTQ5uht3aOqbqOEbVQp7g6JSU8MG8HyP+pAyuI1YeTNrokgzgZV7gk9vvvZBqLs2s1Lvl0QCnLc811LpsKGrNULswPkoSWdvtp0KatRUXIQ3jfwRLZtfVjNc2i
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(38350700014)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2WNB4X04UNQ0HLOhgs+kQ1+jforgxDdh5MENeWqAsndJqOaU4qFQSKdmBqle?=
 =?us-ascii?Q?eNjYNWaQggoTOpoL9Ye32IGxJBE7jcTEd6dEaNfucqKImBmObpZW+Rt3JZZg?=
 =?us-ascii?Q?mVkLZVqhZzkrNlpWVJq1+E2vvIHa+Llfnc3SDNGrKX8NPkCjeZfGrBv6KpBC?=
 =?us-ascii?Q?tWWK3GWociMwd+vwf+3/1uM9NnWlFRpfEYot1Faiulf5414NnklrV9kriE4v?=
 =?us-ascii?Q?aSNS34QM8qJIrgnfO6vGPZFmjnw5y2bK8CoDvhcBRNDerezRezBcr5cw7nd3?=
 =?us-ascii?Q?fQ3PPyzgE1BuG1A6a+SdZeN9ggugMe8opQ8677YiB+Ie5lELtArPxLLlGms+?=
 =?us-ascii?Q?7SmTwbW4fwX+yuzvfEAkAzwNWpvNxIYgMeYNR4XNozIK/mSSSD7itxb3iSEM?=
 =?us-ascii?Q?ra9elsc4xJ80dvlpPeZx7wv1zyuHTTS2LfS1RRN5QspRgm90RgmVw+kQeRDF?=
 =?us-ascii?Q?acID2rndTaPwJ4tdhIfeHyYIzFbgVKySxvYYUlSMlR3X/WN/RKdc3ciydjm3?=
 =?us-ascii?Q?u2H4adXvZoPYjvd4598JAjns9aofZIBOmeCJAMSJwCbuG/EfkYUOXDQh/J/a?=
 =?us-ascii?Q?d7eYOJGa7Z+S+UijInOID2NvJaIlfLhtvJznMDF+v+/6h+2Q3pdWy+ANx7VM?=
 =?us-ascii?Q?9msbH9z2/QqzXEnw6Owuq2nV85ErQmr7woqV3RqzVMS7WjeQrOSj7Vco9+ht?=
 =?us-ascii?Q?P888/buDlf0b7OmLqMYa1n5heq65gRxw6IOVRtQeJ8GKNvp4aMZWQXU4OTOe?=
 =?us-ascii?Q?95eZDC2/6bN3Bd/2/BTLhUZbQ1a4NMcnerJ6higbKla5UvVSws2wsd7ngtbk?=
 =?us-ascii?Q?WTdbuGI/pGeZoXPwlzj7LbcVMPG3mSswa905dmdEL5iBx/5LTytZvcagvEVj?=
 =?us-ascii?Q?dYf+6bfaeLkSbtz5e7C6YWxPaZydLup2Ti5SGSXG6wQ9xGQwL7N2gdRh86Lc?=
 =?us-ascii?Q?OdqPzsp5PsuVia/JQJnI7HkDD228uEdJDYzHbdRS19LJ07Su2AJ4wsxBoH3M?=
 =?us-ascii?Q?rVAa4/Q0/ktmTt2C8+qnzZXCZDwdEYjFN0V6tn+X1z8rSUT0hVlJfERmR7mC?=
 =?us-ascii?Q?q+u+j7HQ0OGQbpr5oOQJu8HgoXobZk0FiRSIr8ldFuvA5CrrPvStYN81z8RR?=
 =?us-ascii?Q?PmXpAdOWAwJ27nnt8BgRLqBegRVp+NpUnLjgAhzaGvcmfD6onsxEHTyfTWkx?=
 =?us-ascii?Q?5bdmC2RIWFbHPgyXrOHE0Jj2RFV2+k/nuRvxqN+/AIgxn4YJaS1pKadohr4n?=
 =?us-ascii?Q?58GoBo2EuhD7ttMzziGftq5tLcG9agUuuSdm7fw0jRVV3ufK6cjjklmCSM+C?=
 =?us-ascii?Q?hjSosFOK12SkIiZWpWvge4adS9dxdXrYS5CFz20m9yrVJ/i6wFniJuGAPWAv?=
 =?us-ascii?Q?mGmnm3AYGW4QykQQm2SXxRGjlABctseawoQO1F6Bvp+GwSrncDHFf4nX5sui?=
 =?us-ascii?Q?gMu5Ur/FbP6T+LlXqxkXydY8nD/ZtzAbf5jOqc2buOc8N399T7d/i4eIPijH?=
 =?us-ascii?Q?bgBMCrDuKykMBiuQ3UJBgx9Okh3qxQBXsrTZbFPajIBnWuqtFDwEx7eKVfcg?=
 =?us-ascii?Q?51K6aEW+yMVSyi/NUtPZJV4HpC4m21v8lgQ24JUzW50CrG1VwGbRP+NC5okf?=
 =?us-ascii?Q?LHgkO2FPBxszYkkE+EM9KEY5tVS6YHBY//z725qUxjvTh9AV2ewElhf0gspj?=
 =?us-ascii?Q?KeO/0LqAK/kJG1HiEkfc4HavS/F7W0ixwCBp2cTCIDT2Ytm5lSX7oYtTjmFj?=
 =?us-ascii?Q?sFoy8HrLvtT6bVKgN1MqAZMCmxIN9+w=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b888687c-abdc-4d2d-d301-08df5c733f0e
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:23:36.1409 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0iLLv5WPqgiW8Krezqz8oJB1YVDKowrd1IvV390lddc4mlOFO4Y8CYdJpb+cEEOGQhz6ARKALsbcvD8kD01eCZUczmEhJBC+1X/BGVXdxmk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0727
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under CLK_CCF, clk_set_default_parents() and clk_set_default_rates()
look up each assigned clock again with clk_get_by_id(). A phandle to a
provider without clock cells, such as a fixed-clock, carries no ID, so
it is looked up as ID 0 and resolves to whichever clock has that ID
first. A mux then refuses it as a parent ("Could not fetch index"),
and the device fails to probe.

Such a provider has a single clock, which a fixed-clock keeps as its
uclass private data. Use it, falling back to the ID lookup when it is
not set.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/clk/clk-uclass.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk-uclass.c b/drivers/clk/clk-uclass.c
index c33f415917e..23357a86f73 100644
--- a/drivers/clk/clk-uclass.c
+++ b/drivers/clk/clk-uclass.c
@@ -195,7 +195,17 @@ static struct clk *clk_set_default_get_by_id(struct clk *clk)
 	struct clk *c = clk;
 
 	if (CONFIG_IS_ENABLED(CLK_CCF)) {
-		int ret = clk_get_by_id(clk->id, &c);
+		int ret;
+
+		/* Without clock cells, the phandle names the only clock */
+		if (!dev_read_u32_default(clk->dev, "#clock-cells", 1)) {
+			c = dev_get_clk_ptr(clk->dev);
+			if (c)
+				return c;
+			c = clk;
+		}
+
+		ret = clk_get_by_id(clk->id, &c);
 
 		if (ret) {
 			debug("%s(): could not get parent clock pointer, id %lu\n",
-- 
2.43.0

