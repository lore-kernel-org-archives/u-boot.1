Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63E9606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=k36UP5iK;
	dkim=pass (2048-bit key, unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256 header.s=selector1 header.b=oiIQ9Ou6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0237A80DAF;
	Tue,  8 Dec 2026 09:02:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zWTtHNrcr44t; Tue,  8 Dec 2026 09:02:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4656B80E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796720558;
	b=BA4HUhK/qdr5Yf3QbXtZpOXs0a7RV245qOrR9AdhD8aB+8k3NIQN+CY3+6oObemhbBDk
	 cetlJ7dD8rRSnp2SGld3aDMHt8ueE7m3/xtR/JY+OAZdMU5pA4n5POsgCPSIkhKte+KM1
	 lQF5L9zJZpIecOe9hCLuDSL5rxB08a8qjiikp1DruiLdQXtqmpjkJ3icmVmuJi/tdiuxc
	 XvLosf+IeEifFfWLgg6ATU5veK7+x6nzdBONOzt1p94qczenCaUsrheIJL1DrAUysT9Gr
	 98L7K65q2r4bCcOGyGAQSzvuf0J9Hhbol6o+PRIwJ19G8OwJPbq3bARHysja5SNVlsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720558;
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
	bh=GjS+rqohBzWo9qtW4SYKAyQHjmBy5vHFGi9zRsLZzuQ=;
	b=OnvmqyiJiQkWvED3kSr5BvSngJ2sG1l+naGdDqt4k0AWjrqFEcwniiC440zD9ZCoOOYY
	 yLbNkuYZjtC4WRbBqRPMAP6I+W1fQMJBc9em/BvRdGManXI+SfvApAdb8JwVBWS0yNXTI
	 mqDXLpFt7JoRn+b38FdZVugrdfRGncGgJNdzgeBNeO67qBwOVupGPCRE44f5uFb9q/5sd
	 i/3Kg/dA5D6pDVUQ0GtHjDoMV0xCal/wfOgJhewa2Eh2dmAGK+gx62EIMhLcf1us0HU0+
	 N3Qh0z7rhX/rIxWhsXZNhYOf/2grwspGNrGkTEhxV9skmQ4MH6bWFxX1eS54hp+1oQQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796720558;
	bh=GjS+rqohBzWo9qtW4SYKAyQHjmBy5vHFGi9zRsLZzuQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k36UP5iKQ+bHJlHkTTHb7FsbsMiW9BLyM7Hi6fdb7W9z3oErwOFt9g0mJRo1Vr2ez
	 H+utGibvTzF8wL0Yc6E0DmoEtNOOSXYlfvBaE+Qr6xQFZSY/NzpLDxATuRdXLlabFz
	 W2ptrmcU82GE5vakDAldvPCzMrXcKVl5r7nKwtRf5z0DMJmLr47kEHYRXn5dSt4PAp
	 RO4hHLh60KAC1z8YcIGNcrwQEuusfVLIgrIOcqq/tfgIV8PpNdDCuLGQPmy/7F16/k
	 NDc6ABF9jtP1oNQT8gEAGlF6kw7yaeCk8vlOlbwnQ/PjZOzqOgVrpzv0UmxVPIG1cP
	 k8fmXmkYRAwbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4656B80E1C;
	Tue,  8 Dec 2026 09:02:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3345F95F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 24DAE40087
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YxWImHXcXV9o for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:00:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BF484400E5
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=mikhail.kshevetskiy@genexis.eu; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=iopsys.eu
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=iopsys.eu header.i=@iopsys.eu header.a=rsa-sha256
 header.s=selector1 header.b=oiIQ9Ou6
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BF484400E5
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=iopsys.eu; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GjS+rqohBzWo9qtW4SYKAyQHjmBy5vHFGi9zRsLZzuQ=;
 b=oiIQ9Ou6Q8cPGxiSMf3TJ10bm09LTgrdcV+PAHyjg8H1qTQjVRIbmb03fDevbJAf3n7255PACszfTjJuec7YN35yKbGRGHizoSHKYeXxKeZrU0SUDLuF2EHoWlpplv8f9OUd4UqxGu1esKbtJLgIxn8xNdCEWrOqJwuvE3akdqVElDeVz3q3jb/oTN+is28TdQGk+7dnA14VHlc75ADuLl7t8TBvwrGwPTFPKIFe2+OWtg9aP9+T2SDex1rCNgdIUEB2ei6cwBtge6UclLBwKak0yQKwxyHwqo4Kndu4ygvxpuEGQ9eFEdFNPMovWszcN12LapNp4ZRcPfbi3G/19w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=iopsys.eu;
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com (2603:10a6:10:49a::20)
 by DB8PR08MB5531.eurprd08.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 09:00:28 +0000
Received: from DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc]) by DU2PR08MB10037.eurprd08.prod.outlook.com
 ([fe80::3c7:6d2e:8afe:e4dc%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:00:28 +0000
From: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 hristian Marangi <ansuelsmth@gmail.com>, u-boot@lists.u-boot-project.org
Cc: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: [PATCH 2/4] configs: airoha: an7583: disable ENV_IS_IN_MTD to avoid
 boot panic
Date: Tue,  8 Dec 2026 12:00:10 +0300
Message-ID: <20261208090012.3602409-3-mikhail.kshevetskiy@iopsys.eu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
References: <20261208090012.3602409-1-mikhail.kshevetskiy@iopsys.eu>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZR2P278CA0041.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::10) To DU2PR08MB10037.eurprd08.prod.outlook.com
 (2603:10a6:10:49a::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: DU2PR08MB10037:EE_|DB8PR08MB5531:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7fcc8be4-e096-4452-91ec-a7e0bbb7108a
request-id: 00862373-d4f0-4560-84b6-08df5509b430
X-MS-Office365-Filtering-Correlation-Id: 00862373-d4f0-4560-84b6-08df5509b430
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|52116014|38350700014|10067099003|56012099006|261022115727099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261009223027099003|261021121427099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info: kjx7MQ6w4bwcPQTGRJ7CtoHAbj2DMwyVxiu9NSW8qQ52TbKDU1090H4fk35SRcaLiwiOFJpHIZc3odsZiHqpoVL+036qG4h1+o6No9FgiHGrEtddxv0Oehh8RjHdp0Lf1i0Jy74hAk6zhe8wneglO7lUkkdTkm1MiqL6rM76uvxfMqtg3sZtu051M46ptz64fa5W9we6yt1JNR5kz/oJKkfXYlJtINCWgn3BOz4WNBMBbze/ZoN56mFwllzODZbS/8TdEdL0P+QvJm5A9/cdeO50jQmWmNgE7sVeUN6PGQe9JMfh9HD+rjkcFYohwPemnVDRcJAdkj0v3/I+eSamNc/zZqaC093GzPMZMhsy3i+aaEDagwM8RHWLwmwXLjL/Ni54j/O9bpQUvdqLbcm1S4TdOrB/KoC5FXy68ic/rCDUfKE2ID723IcV/ozXpPZN6Z6f4hFNsllI+j11xM2E7vrPHa73y/8y/y+NbcVxG4OuIMoZ/OHAZS9CUN29GuS/inYF4dtcbVO+/P6W2DnIbSwekkU65oGm62F632z4ESwu8UomVMVoXjKnKeeQ7A5cjukwPf0W54XYZD8Eyp6V5ImqpCZnKNr4GwGvaH6Wg881MwC+jCG2G38LFB0ravLTqF+BAURcy1T1bIYHHBSi0l1eRop7eUj1G3sb6X8MgWJ4Z1xKsWcZ09zlXuIeRJvVQLX4WDyhpZhidrjnMiwPqYZCCYZh6ISD3JNC1F4I5UQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(38350700014)(10067099003)(56012099006)(261022115727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(11063799006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xPh9Wcncyl+SWhz4CXUlm4qf19OrdU7ydQDzZCoeZNiGS0Gp6OXbCR2IHuL2?=
 =?us-ascii?Q?FfGVmVYnAZOxXHZcoW4TQMiq0fyorMBKaYJ575EeEtuQjt1bbS4YAsCzHXwM?=
 =?us-ascii?Q?2OWeynkihkUEONTW0IsSWVkYKNSWRPQXANmSnpjpUsD/HeBeAc+iuw0200ue?=
 =?us-ascii?Q?cR4464O1QR6GZ0yEd7mi8iJ1qKbwd0P2IP4nh4KKGWQgZnWme9gxtV5jZbbN?=
 =?us-ascii?Q?R78chrSCWq/gHHd6i6PuJl0AsShj/nitcFWGcEaIQiw9lAYtsCP36L3ipH8L?=
 =?us-ascii?Q?7EI/KpcZw3fJ8Zulgl6ZrWsRs2nco2cBQ/3ZFYsR3TPqGhL3PaKxi1lwZuzz?=
 =?us-ascii?Q?O0b9gEjeHt6/SDstiYQU7zovVsD4JSqe9xC4EMML4WaENPGysD29rEhVXbjE?=
 =?us-ascii?Q?G8wFe0fDDgECk2lyEYL+BYtofsVvLCpK+WbAnL51mdsFmpUmwZnR0lh0+HdF?=
 =?us-ascii?Q?XbqsEYskzmu1O5azrJN8/kF4Ppm5pVG3CGevFTXi48ElEibqdmBfqES4sMit?=
 =?us-ascii?Q?Rwm7sQ/XqLxER8PCKwz039BYolCnDcQgvyLUB56eTjgcIpilcrF1x6Kl/yeS?=
 =?us-ascii?Q?AZx/qTVPfBUGvB9X/KYO7Asw6WdU+0jvicsA5aWWNJwrP2FV1xQLqgzu8Arh?=
 =?us-ascii?Q?xAH32sf2/pmx3MZUeCZayrxCw47gXSF4E8myjqel+yQPCMxckLKa3mR1qCrc?=
 =?us-ascii?Q?BixMWBJFqep2Lcer5Ie7LPvJeUSwtqpIzJA3SpL7poT5/kGHh0be6E5s7ImJ?=
 =?us-ascii?Q?XBsaafzXIQh4GHlNAnzO2j/WFCEEldUU7OMofa6cousuPFLvb3/ct823EA5p?=
 =?us-ascii?Q?c8knqB00qJ6zGE75EGAgDZUoxRlUeMJgj9iTSdFqDk+ujtBbxMaRcgKlEnEV?=
 =?us-ascii?Q?6ayR/IA0ZwH6RUHPk6EZOIwtRL6pIqtrIKkw+mvhsxap1a3w2EIv7Di89sA1?=
 =?us-ascii?Q?XiPmvZ01d7hKmtF8lJLSInVY0g6yl9p39LSltB9M7U42A+aK1bsHPOvA57sh?=
 =?us-ascii?Q?0nOUZ+FlHdSx8MKeQhaBEigm7AINJKO5Pmq1Ed1BUuW8yPqXU1XLjnf9ZV5e?=
 =?us-ascii?Q?mMhgjC/FXc44NbnhPCC7oUxrpmCcLOc6rpegJHEH7FC+wXbUvMbwRHZtuzN1?=
 =?us-ascii?Q?9BxDxaPVgHe3hNzb71/18gar7E8UNJPUQbqLi7DbDhotVqHA90FATmUvz0yc?=
 =?us-ascii?Q?OafKAfSLhoZn3smNFB1FpYZ7C1uZdAaYXKOqmrvGGQvTYwnmrpc8Kz6OD5cX?=
 =?us-ascii?Q?dyg1KDI9oTZ0WCz4NFrR4rp4Nj8vJEeN0ZWGo+wXhgRYzioWbAcstXQoWlLT?=
 =?us-ascii?Q?Uffo8FantLwxCSFxwANUB7rAbEJzpKIYkMlnqr1TaYRWr3NfvvVzSCykoXks?=
 =?us-ascii?Q?8/qkyU9dIrEgj4p/8MHErJ0OdN1B0La1kUoZ8+G2okZrYJ/s3dS1X8Oas2mt?=
 =?us-ascii?Q?U/VaF0PVaXswMWPFO6zswazhmNNZp/PPjkYUPZ9O2nTitEjCQwOnwUiQYTA1?=
 =?us-ascii?Q?N9KPWCeQ/YylW/lluSWPUVFCZey/Zztzcsf9wUq7XlQDRBxBGmhjs5EeYZUI?=
 =?us-ascii?Q?2/IEL0Fti2tzpJcorYBgH9d34pzJN9RdVk6IUBiaTeKWsf/Wo4W6axiVQVDw?=
 =?us-ascii?Q?lNGrnDufnQUJE+53YVPCBFzv+uZ4dHV0ttfBHU0fXXxx7FS8iTmFkI+zJVun?=
 =?us-ascii?Q?rIBu1WUaTOC3lrY8lKXA2jMM7KjWdC2R1DIMiubUUdwyiD4Zt6UBqiQFIxqp?=
 =?us-ascii?Q?9z7s04DD2Yn8IXcCt+rzJ7p1PG7X3fQ=3D?=
X-OriginatorOrg: iopsys.eu
X-MS-Exchange-CrossTenant-Network-Message-Id: 00862373-d4f0-4560-84b6-08df5509b430
X-MS-Exchange-CrossTenant-AuthSource: DU2PR08MB10037.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:00:27.9205 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8d891be1-7bce-4216-9a99-bee9de02ba58
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /ceBcaWoLUbgB60BIbxUwbGlhpZcGLHYxZGjUDKt1pE16YA2j2X0+4EH0l2kes3/Nw8MKID6whsNfIm+i+gmcg0lhta30dk/DyJaf2ux4hQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR08MB5531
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

Booting image generated with

  make an7583_evb_defconfig

will results in

  U-Boot 2027.01-rc4-00003-gc6195cf63e3f (Dec 08 2026 - 10:49:03 +0300)

  CPU:   Airoha AN7583
  DRAM:  512 MiB
  Core:  38 devices, 21 uclasses, devicetree: separate
  MMC:   mmc@1fa0e000: 0
  *** Warning - No block device, using default environment

  spi-nand: spi_nand nand@0: Winbond SPI NAND was found.
  spi-nand: spi_nand nand@0: 256 MiB, block size: 128 KiB, page size: 2048, OOB size: 128
  *** Warning - get_mtd_device_nm() failed, using default environment

  BUG at drivers/mtd/mtdcore.c:937/__put_mtd_device()!
  BUG!
  resetting ...

This happens because no any mtd partition defined in dts/mtdparts.
Disabling of ENV_IS_IN_MTD fixes an issue.

Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
---
 configs/an7583_evb_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/an7583_evb_defconfig b/configs/an7583_evb_defconfig
index c0b6f9fd01c..5656b6d9941 100644
--- a/configs/an7583_evb_defconfig
+++ b/configs/an7583_evb_defconfig
@@ -42,6 +42,7 @@ CONFIG_CMD_MTDPARTS=y
 CONFIG_CMD_LOG=y
 CONFIG_ENV_OVERWRITE=y
 CONFIG_ENV_IS_IN_MMC=y
+# CONFIG_ENV_IS_IN_MTD is not set
 CONFIG_ENV_RELOC_GD_ENV_ADDR=y
 CONFIG_ENV_VARS_UBOOT_RUNTIME_CONFIG=y
 CONFIG_NET_RANDOM_ETHADDR=y
-- 
2.53.0

