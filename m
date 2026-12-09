Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BFA5606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 08:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w6ZXJT9i;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pO2INdyt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA112406F2;
	Wed,  9 Dec 2026 08:43:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n0FKIvvoN9Yz; Wed,  9 Dec 2026 08:43:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA9D6405A7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796805797;
	b=LqSqCmLqtGA9jsYReokg9HZEcQWYMZyebzKjcBn/HPqKC2t8tq7UdCeanMA6yx6cjlR5
	 M6VYwo47uqsnFEh+b3nFkwM6G/qDDkt6eERijmZvEV2JJNyaDqPM/akCyZHK83r80VAVH
	 U8MsOVSjjegrze8zYvhjDtws4XYAhTd8pUFmOehJQTzJgAxfsfMQXr2wH9KBUr+MzrcXd
	 /5VEAVRAFa1EHkF3MXWlQFfVEHFvT2HmxGNl0chI1AhcrROsN5/cisJICD/K9UfRDcn4T
	 thmbfReeZIb3C6y3FGyjE8LrM4UKsxd+8tNUiEOlrKi/pjiDcWcPnkQXjjUgJkXi5bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796805797;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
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
	bh=DU22xoYm6c5EmsaZ0UtZi5w5JjG5u5FqldB1qX03HSw=;
	b=dcIcsvNIgNjsia0UCL49VAJC6sg2NdGzriv/tVJWei3s6GxuCv08CZvWATLGWOE1nN5p
	 2+eeApXKAR7uf+1X+k5usvBBNcMmjHJ3HIkf/TW8JXmPNowYzZygxkxa9u7WQUKD932+f
	 okj6KJbRS3XhKPE+AVmpQ9RaG0tbghG4c3U1jGW5DOYQbf2htQvYvJd7MVrD3vUyygNyO
	 zFHVMJtrKLfCdsYXHxhNrELcop5Fva+8gYoAOj1jUyMATr66m4U5sGDzHX52oK90XWQ4v
	 hgkVWE2Jfq/X8cJWo8la9tZEofHdiMGeDn026re/O5ZQ08kvfcxjAfmPpQxwvyqWYrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796805797;
	bh=DU22xoYm6c5EmsaZ0UtZi5w5JjG5u5FqldB1qX03HSw=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=w6ZXJT9izTLluQ2CGXJiKg8WshcGCvNNbsdHYxiKWnI8TpsyCvVmVogsQQM50mTEI
	 f92ux90Y1Q3PV4rl7p54xiCLGlNqBIb+yQaIJJlHApRXkhchRI/BNBWWksX0hNSrmH
	 x8UT3NWnjEeBNHPDKjEQacVMgSl4NBfhL1GS/OdUT1ua3i8CNzxgVF/sk6BzZP2zB+
	 tVapWF5jQD/jrnLoCrPODj7iG31GCcW6rPpW/gp1dsZrSuQXFoQ/AOQLzj3e5sLI64
	 07JP+Mxl1hJFxEogkvU4W6i22EDwieLP/uMkUa+5KZc3nyTt9wfIweM0hJR3C6DjBr
	 s6xzgEkkAcBuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA9D6405A7;
	Wed,  9 Dec 2026 08:43:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 657EA2FF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4B01840105
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e2luSu2bNaQ4 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 08:43:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 97E00400EA
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=pO2INdyt
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 97E00400EA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 08:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DU22xoYm6c5EmsaZ0UtZi5w5JjG5u5FqldB1qX03HSw=;
 b=pO2INdytMriEH6L/j4e2x4yWR9J7RyqHCvQ3OipfPuCGOyUdzukk6mqZ7xlZGLhfzUBdclfwWqwAyP7P4VDbJY2LWC347/iwQ58+norWUrxQbIauJoik1jLXFzrvZsC1Pd4idHGvdqXCYW20OOcdPdrIKboEGkGjT8f/WbcdCInhY/WTOku2Zopuojw7Ivo34wHaS9buUUn+dpbuGGtauPIspsztp+WRs37ayn22L/izY2OxXZci6GWcH6LxepXw6ztwXIt6j+T9BmxLdG1pvWIiK770TmqC0VZI/WsVVC2WCXI4fZjigFIEsN2hKf4pZG2Z/YcCA+gZMpr5HKAJdg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM0PR04MB6786.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 08:43:09 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 08:43:09 +0000
Date: Wed, 9 Dec 2026 16:39:40 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org, Ye Li <ye.li@nxp.com>,
 Anthony Pighin <anthony.pighin@nokia.com>, vincent.stehle@arm.com,
 marek.vasut+renesas@mailbox.org
Subject: [GIT PULL] Please pull fsl-qoriq-next-2026-12-09
Message-ID: <axkTzHEWMCmceCUf@nxa18884-linux-1.ap.freescale.net>
Content-Type: text/plain; charset=unknown-8bit
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR04CA0003.apcprd04.prod.outlook.com
 (2603:1096:4:197::23) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM0PR04MB6786:EE_
X-MS-PublicTrafficType: Email
client-request-id: 02a6a30c-58f2-4005-8a32-9998fe51460d
request-id: ad459fec-32f6-4f2c-9252-08df55d0737a
X-MS-Office365-Filtering-Correlation-Id: ad459fec-32f6-4f2c-9252-08df55d0737a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|1800799024|23010399003|376014|56012099006|11063799006|6133799003|18002099003|3023799007|261022105027099003|261026121527099003|261028144727099003|10067099003|261021123027099003|261021121427099003|261009221727099003|261102123227099003|261009220027099003|261009221227099003|261009223027099003|261009223327099003|261102130727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: Xx7NzXTzXgQyEa0RWM42tfede5dFooYEg17j/Arz2H3n5i9kbGM5S0tQeMN73BXUDmlDWKXzRPuRhQemWU0yTFtwg/jl5VTXty+lC1XQ9z8A8eTeKFlSOQRWc1dgqrdHuxhJkdkV/DjKI6umfnFrZuYp4VvP8iuRhJM3aSh9nMolZT7XsZEbY0MCy+UCtX4sIg9OT0QnIkxxbkY6opI0dV+rPUEplTBWyhCrfws0WRiSYK+6PF7Qnb3ifOJriQOEZRnloJKhmUKPe6okTYTpTB3RVXB7At8Mb/IwSqfuKOtkt1AJbL6JAaAWGhWpZCk65NOFWyUfyYmouVKIomMxToYlbvJIxeL2G+shIynZBWqm3ixP4cdBZULKwQES4AFXahiShcbTJ3BwXJZhXs1iDxAMpcWCYfwA/7ueJt4rDaCF0hlzWTipydxzP1kMyh/fNEXUQy0DCKQ0aZS/y8stCoq0AmYyjipt8pESuB5HGCIHq8vda2F0utv108RJ8TbRAqVaIJurdd5qfFWxx56KYHaytK3U8G5QsdJET453/0NH/Jhv+sppzXhAfMqMEhr+7twEEWUiJxAlno1hqv2yNC+iyExtiUfRUZiJNWsPUSKYm3dkA47mGo+Ybc58MrAf
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(3023799007)(261022105027099003)(261026121527099003)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261009221727099003)(261102123227099003)(261009220027099003)(261009221227099003)(261009223027099003)(261009223327099003)(261102130727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?fBhx8VsFp43AONi9+Qu/gjVmeI4Cy0WNIuO/NwKSgCH0hUPj2QxVCaGXV942?=
 =?us-ascii?Q?kd7bYzVVwv2sAWbT/h595WyEIxobYr+a9zH44oucLQbU00Ji5EDfK5fowkCS?=
 =?us-ascii?Q?Xre5JAp1H4eJvkxVc5ibQ7ku1VKByFL1SWyne3itmNvPDSJF3sKYXe4kend1?=
 =?us-ascii?Q?HQ7mcGtDMuE5y2w8jiirGuHvBvTxSM7t4eJTsP1of8P6GsdWnRZgSws8Xggz?=
 =?us-ascii?Q?uECZclvRWAuBGT2DJ9Sr9kYs8TBovlkjUduGF/e1ZionLdLqEJRMxzsfHfCg?=
 =?us-ascii?Q?61aP8fuPqE/CC/O5BmyX5u5ZsngzwM6JKYPaHcxaw95GtIog9Betwk5gnUvF?=
 =?us-ascii?Q?jp+ZCWuOA067XZr20xdOOoph3mJZxua+R0DwbWNkIppK2nC3NtfZrGgn30jS?=
 =?us-ascii?Q?bPAqrByF9ZyQWqqey8G5PBOcPhSRf/7x5p4xdtwfjZGjkO5uETtBaXHKSMa8?=
 =?us-ascii?Q?5bpzayCEV5aPGrzPywqNpQIsE26CzBHAAbDl1b5lbVAd5JbM5GGedmmuJiZG?=
 =?us-ascii?Q?GULoBsesfFLIXGy+ZDoqCgf+od0Psfh559tAcd0Ed6OUE6+rSe7hKG1miile?=
 =?us-ascii?Q?glLkAKO4ZuO2MsQo2U7HBnH4DfWJtxifCLuhRrBxfRN+FLXl9aXv9V6adiiL?=
 =?us-ascii?Q?nAg8FiyxXUF5Z8Xte+NGrRvoHhSc+xauN4VLCG3XPcipaD+c2Q0i84Nlc/mh?=
 =?us-ascii?Q?NflQD7uPUhnhWr7gzqdqR1DgRJ5VKJ8+61sYYtEHOHUh0L1b06hJHHzPJJaK?=
 =?us-ascii?Q?hJJv5ZygJfrFaVOSdPa14NZf/cnWQLjXmBZQVFL4S0e8tCzZbFiN08JWDVR0?=
 =?us-ascii?Q?Bwq/UeP9T+y+ekUArW7Kdi50ScnwTFoVOkpBcs5aysXDmYLc7VfePsWVOW1u?=
 =?us-ascii?Q?TdrXjMuvocaO65stZ5+zO4yTyf6I08rPsN7ISW/TnxCpZqtQwcjhnov/Kgzj?=
 =?us-ascii?Q?zZrQDv3umCuENMmL5/CygeNk6xtLLccJ460yEFH3RnIX2Z+Gbvr4Ih0P+PPz?=
 =?us-ascii?Q?Bl9CgDTtXFvyQWCU8M7Agd3IeKZOQbDOrmmjziqTDnIjWCe4Nq+vZqo1Y7sU?=
 =?us-ascii?Q?NqkLpUeEqWbUqiVIIat05zFzc90ZDvnrvdJq3QfWwp9AR4azqUqpcLVDy3sR?=
 =?us-ascii?Q?PHpsXNjGcpohecL2U1z2TWv/FxvLryDJNNbqKDQWqibvt2sqo/0f211GzXJk?=
 =?us-ascii?Q?Ct5ByEd2Y4sR5Qi6ZT53Zs1KpAAaRg/4P3b1pcZjI54Yi6Jc+Q1iFueHoOAm?=
 =?us-ascii?Q?y285Tmo2lKsTJmpsvvaMiujApV7HGO6Iiiw6KtuixvOgW+fJqweLiFYbhqyT?=
 =?us-ascii?Q?+48hhaHIswXZFaTwjMvsaVA3Kd/H1MUwTQX1a/JcnM+bw9zpOS4CJnzEMbxW?=
 =?us-ascii?Q?mrIMGl7oD33iHzyMrU1jbRZ54EZfbGlRbt2EPGnPr5WyZRil+BRxxS1ZoY7j?=
 =?us-ascii?Q?hb51Jx0h/Dbt5DKRBc57AutpLuXzkPn0RZ3TMTy4S1UO6wC6D2VjKjCp+rDP?=
 =?us-ascii?Q?KRMvqNBqB7K2i3LddTZejAXvJ6TCLm+k5s/Elm2Givr+CZvac28OMqy5jc1F?=
 =?us-ascii?Q?ubIv3TlmmZZBX5ekgOyQ/v/DQbsbc9F4ooGq4Q1EdCy0vXHhtkE71eIXry9W?=
 =?us-ascii?Q?MAU6rz9b5ApPD4UySmaQkIz49A5Od0LIHg476sxPUHIfoZorumiIe3kvh10b?=
 =?us-ascii?Q?ixRo8wUEhUffbQjmsJ/tnDb4VBs6gTZIbD8qXWMIBBzCeic+F0C8ktWAOQiI?=
 =?us-ascii?Q?e7NZMNLQKTyV+6Z/elgdqaSovC+qUg9qacXjx3RQj/ynLO6I4XEy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad459fec-32f6-4f2c-9252-08df55d0737a
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:43:09.1842 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nqgWZDR6jgiNHOlMoNVZuSCE96FtKSAPRQUGOZdGt2WFw5x0DhZP0Kmyc2FY7byYJiZ7jJuQNAvzBP9TOP6dSHybs2xCs0EQQ57vXHjrbTC5gsBXRHncqulnY28Idsi1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6786
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,T_SPF_PERMERROR autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

Please pull fsl-qoriq-next-2026-12-09 for next

--------------------------------------------------------------
Several updates regarding scmi:
 - Handle domain version/protocol attribute for reset/voltage
 - Add scmi thermal/powercap/telemetry support
 - Export discovery functions for clk/reset/regulator
 - Avoid buffer leak when discover protocol lists
 - Add scmi impl command
fsl crypto update:
Add DCP SHA1/SHA256 hardware acceleration
Invalidate of the output ring before each read
Drop abandoned jobs' results.
-------------------------------------------------------------

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-fsl-qoriq/-/pipelines/2331

CI 1 hour timeout, my local CI for the board build pass.

Thanks
Peng

The following changes since commit e82ab63cb18f9abefde245ac9757e112749dcabf:

  Merge patch series "arm: dts: am43xx: Switch to OF_UPSTREAM" (2026-12-04 14:51:52 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-fsl-qoriq.git tags/fsl-qoriq-next-2026-12-09

for you to fetch changes up to c461ff4b9f3312a5706891d082979654ac2c27ec:

  board: nxp: imx9{5,43}evk: Enable SCMI thermal (2026-12-09 14:56:48 +0800)

----------------------------------------------------------------
Anthony Pighin (2):
      crypto: fsl: invalidate the output ring before each read
      crypto: fsl: drop the results of abandoned jobs

Marek Vasut (10):
      firmware: scmi: sandbox: Add SCMI reset domain version attribute handling
      firmware: scmi: sandbox: Add SCMI reset domain protocol attribute handling
      firmware: scmi: sandbox: Add SCMI voltage domain version attribute handling
      firmware: scmi: sandbox: Add SCMI voltage domain protocol attribute handling
      scmi: Add powercap and telemetry protocols
      clk: scmi: Export discovery functions
      reset: scmi: Export discovery functions
      regulator: scmi: Export discovery functions
      cmd: scmi: Add verbose protocol information printing
      cmd: scmi: Add scmi impl subcommand

Peng Fan (1):
      scmi: sandbox: Update reset id to zero

Tomas Paukrt (1):
      crypto: fsl: add DCP SHA1/SHA256 hardware acceleration

Vincent Stehlé (1):
      firmware: scmi: fix temporary buffer leak

Ye Li (4):
      firmware: scmi: add sensor protocol support
      thermal: add SCMI sensor thermal zone support
      test: dm: add basic SCMI sensor and thermal coverage
      board: nxp: imx9{5,43}evk: Enable SCMI thermal

 arch/sandbox/dts/test.dts                  |  36 ++-
 arch/sandbox/include/asm/scmi_test.h       |  31 +++
 cmd/scmi.c                                 | 307 ++++++++++++++++++++++++-
 configs/imx943_evk_defconfig               |   4 +-
 configs/imx95_evk.config                   |   3 +
 configs/sandbox_defconfig                  |   1 +
 drivers/clk/clk_scmi.c                     |  18 +-
 drivers/crypto/fsl/Kconfig                 |  10 +
 drivers/crypto/fsl/Makefile                |   1 +
 drivers/crypto/fsl/dcp_sha.c               | 320 ++++++++++++++++++++++++++
 drivers/crypto/fsl/jr.c                    |  23 ++
 drivers/firmware/scmi/Kconfig              |  11 +
 drivers/firmware/scmi/Makefile             |   1 +
 drivers/firmware/scmi/base.c               |   1 +
 drivers/firmware/scmi/sandbox-scmi_agent.c | 255 ++++++++++++++++++++-
 drivers/firmware/scmi/scmi_agent-uclass.c  |  10 +
 drivers/firmware/scmi/sensor.c             | 346 +++++++++++++++++++++++++++++
 drivers/power/regulator/scmi_regulator.c   |  60 ++++-
 drivers/reset/reset-scmi.c                 |  62 +++++-
 drivers/thermal/Kconfig                    |  12 +
 drivers/thermal/Makefile                   |   1 +
 drivers/thermal/scmi_thermal.c             | 185 +++++++++++++++
 include/scmi_agent-uclass.h                |   5 +
 include/scmi_protocols.h                   | 196 ++++++++++++++++
 include/scmi_sensor.h                      |  65 ++++++
 test/cmd/temperature.c                     |   6 +-
 test/dm/scmi.c                             | 158 ++++++++++++-
 27 files changed, 2096 insertions(+), 32 deletions(-)
 create mode 100644 drivers/crypto/fsl/dcp_sha.c
 create mode 100644 drivers/firmware/scmi/sensor.c
 create mode 100644 drivers/thermal/scmi_thermal.c
 create mode 100644 include/scmi_sensor.h
