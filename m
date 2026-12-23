Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B3F606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w/tZfZnU;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Msjzz3nQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD96460AFE;
	Wed, 23 Dec 2026 11:08:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fvrZN5dWAc_u; Wed, 23 Dec 2026 11:08:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 852D460AF9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024093;
	b=Cbt5X3JMjq1UcxYGcjW7iGtyd+8ItHQnGRez48cpzvBPWREJE0jY1fTJnidZyRd4Kz0a
	 ZBWAXdECGS0j2IPGdJLD10zra1awR5SPjMcuye9zjimxewRHqnadSYlghYVMo2di5VU+2
	 h2pRtH6bCRQzbiZ8/PCr3ZT1qV6Yd/6CjhJvWIm0zYSJ0/rQVkhU8Z0qA/yJTGzr0XZcH
	 rb9kFBjhv28e5zHBaSr3OrLL9gXfpHFEiQaG+DPnP0gc5CjDJXsEjtO8lndFAmrbp0nJ/
	 iT6nj7wANljkpqJEbqHGh6QxgO25w0DCbuhjpRbiGahLhVJYjF5fQA+QcwZntq9fFaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=gS12b4yS2IIcOXU11A1L6yMAFS9NzvW2oSL40TXU5hQ=;
	b=G6MpDFo0mogSkXK5W2iwY9Hwfg85K4uRAUtoC2wWBkjgn3lgAjCBYs0/ld9JDClYXcU/
	 s6veUryVL0ua5VjyZYvfsBKzhc40DdRa0D+HfVuWnRw0nD5XWmxoeKs4avQPWQAhSWzJi
	 n5vc9SadvQFp6oVgg9JPMfgyILtAdBNMBMsD/ydM2UcctupdQuDpqw3vDMSleFRtvrzV+
	 PpkbO7qZKOVf1z1UGNWU91oPIzMz5rZekruRlIzkK5uDYnGYp5NsdxfHL5k+e79qfJ78B
	 c1xEmj2NS9SVtLsmIORXuG0DXXVKhyTuW8QG4u0LRPe3VuYnDCmHHgmccgioNBlVQtQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Msjzz3nQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798024093;
	bh=gS12b4yS2IIcOXU11A1L6yMAFS9NzvW2oSL40TXU5hQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w/tZfZnUBFA/86i5uGJ6N32B3ojkt4n9i8kg9rDZJ9u3/DvJcHHD+Iwg3BunvIzlD
	 uCyRvCJiElRwDt3QJcSxFPNpTryAT6K0QKKkZQFAAabA/L7iYi6liiKUJlZLn+mvLo
	 XL86BQy8LGgVBDUYNKZjAyWNRR0Jkb6H/cvfsv9Ahz6TH3EeZbR7WOSenu/B/Ns26w
	 BLSXBYTEkhjdW5TM8Ht1rowKfo8zfhaVtaJpG5Br/fK4puWf/3J6V1yhb4NMAoZOGc
	 4/y4vyTHX7QKEneaegkh8OMW+xLdIoCzekyhsna4ODZa0OJI8OO5tgoQih1CMQs+2l
	 j1mfSpNeSifSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 852D460AF9;
	Wed, 23 Dec 2026 11:08:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D06FB2A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:08:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B6C8160AC8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:08:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IfC9v3UgCcWv for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:08:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 34B10605DA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::1;
 helo=db3pr0202cu003.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Msjzz3nQ
Received: from DB3PR0202CU003.outbound.protection.outlook.com
 (mail-northeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 34B10605DA
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gS12b4yS2IIcOXU11A1L6yMAFS9NzvW2oSL40TXU5hQ=;
 b=Msjzz3nQTPVElLTXQVQ0pYBCQxb8LUECx01GPJ7Gtr668axsFOZ1G7G1jOYkKmJDN4RFcf6FVtAMFxDR1iNb6H8ziXn/amICgBh8HN3fAkQoXhGG6k78yczHwoO9U0dFTl2cDrzAQCb+vsSjD4hOfm2LLhvEypjm33CNjDLNj2hWDtkWQndybMhWxmjteie4mhbAnsd2n2VTDZZN2uGFvn8foR5WM+j5t9WID1LpGPaQldDgn9JzFZ0l1/kVYa7YWNehxbHcFXDsNTd7pZT6xvjh3Fn+fhXdAXHuJh9Bee+dF1fUoWfrHOcjCDfhm90LbrfGC/xHWW/KuZ37+Mqj9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11196.eurprd04.prod.outlook.com
 (2603:10a6:800:291::22) by DUYPR04MB12665.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 11:08:04 +0000
Received: from VI2PR04MB11196.eurprd04.prod.outlook.com
 ([fe80::58a9:540d:8d66:4799]) by VI2PR04MB11196.eurprd04.prod.outlook.com
 ([fe80::58a9:540d:8d66:4799%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 11:08:04 +0000
From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
To: u-boot@lists.u-boot-project.org, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>
Cc: Raymond Mao <raymondmaoca@gmail.com>, Conor Dooley <conor@kernel.org>,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v6 2/2] doc: board: add OpenHW Group CVA6 APU on Digilent
 Genesys 2
Date: Wed, 23 Dec 2026 12:22:02 +0100
Message-Id: <20261223112202.1060590-3-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223112202.1060590-1-marouene.boubakri@oss.nxp.com>
References: <20261223112202.1060590-1-marouene.boubakri@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0237.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e9::12) To VI2PR04MB11196.eurprd04.prod.outlook.com
 (2603:10a6:800:291::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11196:EE_|DUYPR04MB12665:EE_
X-MS-PublicTrafficType: Email
client-request-id: e6362f8d-9122-43c2-a149-ecea9fe161a4
request-id: 3a234688-32fb-4f33-c4d9-08df60e503f7
X-MS-Office365-Filtering-Correlation-Id: 3a234688-32fb-4f33-c4d9-08df60e503f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|19092799006|1800799024|23010399003|366016|11063799006|5023799004|56012099006|22082099003|18002099003|6133799003|10067099003|261022105027099003|261026121527099003|261009223027099003|261026140227099003|261022115727099003|261028144727099003|261022075727099003|261021123027099003|261102130727099003|261102124527099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: fMbquuLS3Kknr/tDDn2QPcpoQebWOgZvPH7gbUsOmVDikJSGtsHibe8wJ3JTcF+WVjQB2EpM9xg/sX7dD8uhFY8LIjItLYb5lcJXiM1ab93YIlT+yIRZwCMJr6Ic0lU85Fl/WLUeWoG2yM9R/iRVF1/goqVrYCFCMZmOeMmHHwcIffvqLBQ05ci4ELZgyfwazIiyVYGfvETZK+/nrb1ih4cJ4kvvR3gTyJ0E6ETHamvGigwiuf0F1dTVjaxNhmKsNELvlllW1AxD/WNrhYPOWZU7EBQRr3Y+o53nJlAZoZdrKH3StjBCaV7lx8lrw9gmhDy/XuC5SjfKmFnow5+tKbJOnkkQKhyHdiVGiKaLvdXjW6nfECgy/sjLjXfwVdGl403F+nToud1JMW1WBgCUbEfMLPINby6Tf87ShsKLWgiTStz36Wdp2Lh9erSuAp6CyDXb32S6uaAofswqu6Bh8btEe2SHl+w8knfVX/5D7UUszw8zcm6a6ESzSGqcl6gltP/unzCWhqTyRMQz0D9BY1Y3DqpQMI+bp8H9Yp8zY1XOQkLyqnKL3CsliH5P1lauqs8DNqsd0uNzKlKh53vay+9k8DSkfglKBrcCQiTNZhTIRukWSNAykup+1TV8KNmq+/vnl5SK9Mp1VzRkrazYF/Orwa1NxYVBYUSANartDvo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(6133799003)(10067099003)(261022105027099003)(261026121527099003)(261009223027099003)(261026140227099003)(261022115727099003)(261028144727099003)(261022075727099003)(261021123027099003)(261102130727099003)(261102124527099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZyQP9PzR9ttg3rf2oi3SZ1JcOLViHTW+elZRSQWHOxfv4lxkgcxo0qFtXY3n?=
 =?us-ascii?Q?qvXnJY/4ELf65HFjvG5y7PGbMzc8AhPn8B/mw2macBG2HimDKrelxWtQpKj1?=
 =?us-ascii?Q?ziCvwoeQFoYu87BFRfvaWCPt00+n1lv4oxW2GrR+t+PehTVpTL/zRAQ0vbje?=
 =?us-ascii?Q?QQCAmkWKRkKSxMqAfjBuvgQXlouXtq9cMjP8y392esyUcDR+/FEUil2R1JQx?=
 =?us-ascii?Q?nAFEOlMjYz22Tldw7B6/fzAsEKAODqKCJW6+1Pceuh1olpifmTHg3UA58Kz5?=
 =?us-ascii?Q?V0WoUz8fOTxf5RmEG2gdBBtOL1RI/4bUUNuSDDDR7Fev9KLaut2oHd3tQK6Z?=
 =?us-ascii?Q?OV37rZZb5CQsxZEl83649WBIvqi+yn8tBmBIKCb66fLmfjjpw67dOnIMMFg9?=
 =?us-ascii?Q?aoPNLJ60OfS0dUTAaJwrjbqJ5EfIP0BHfNKTAQR+WJm+ZPF8mLFSQgYylRrL?=
 =?us-ascii?Q?FK63LHYMY8fNufzQncyCSJ8DNLkrQ5cVnXccw6weKlzc7twB2kabbsoAwnAK?=
 =?us-ascii?Q?J2TDoU8ieHbPbb3ybTLdywBLqJbU9ZDQ60n/2+0A/F9xGv+V1JNvXp54fMdH?=
 =?us-ascii?Q?tXNHnYcnyNSQGIvp/Z5A1h1c3hIZtNz/OZr8NefB3CG2H4RbrtMiJa9WtdJ0?=
 =?us-ascii?Q?DTuhodeO1LEgxHduExbut0U2lz+GHnM4QAk4Bw1m54LkO+enafNIYRBkA4k1?=
 =?us-ascii?Q?MDlk1xf/2PUPQ0YYAZslBx+KzpccJccJwPHcvDhOe+jHiuva0PU//+vsdoXB?=
 =?us-ascii?Q?7NsFY/TuIfa0/hroBQ6qfp5MbXvMAsyE9VGHt65X3PrY2XqyUNu982OsaPpR?=
 =?us-ascii?Q?K9dJbwrDx0lQzl6aXP7mHeKn7d5XvGXXBrxsoR4n3RaytZht76a/zTE01dWs?=
 =?us-ascii?Q?YjwZD5ZPs9NGLFdQUOkBWImrS1o344+FneXAkK4TjLKjIVllGFJv2jvcLthf?=
 =?us-ascii?Q?L4qbGd2/ca3Eusgn/dVVXdCThY+6pCHxMe8kSi/D3Beb2cr5lpQ6s2X6faGk?=
 =?us-ascii?Q?DquJegfz4Wtfz/MODSTf+0eF+j+SCPxIpN4lTJ5+9pL5qaB0N+LqVs4+HVjP?=
 =?us-ascii?Q?/wlzlXYvbklXm57URRuuNMiDxv3JUg5j/dG+b25XyqJPeShulXjh62MZF0n9?=
 =?us-ascii?Q?2jL+Wvg5tXec5VYBG9Jm3I+ZYXaWFFVwTaRG3c4amJ0B+L1PJfl0re6x9MBn?=
 =?us-ascii?Q?9rde0jw3Heam0aQn1GpKeUL+ZGCheVqqqqQGGA/acnFFffioDEsYtREKHfNY?=
 =?us-ascii?Q?nx9ngk8GpWMeNZuox17DFtIHqYvgkddtluzL8aNUz1ve7+p3dYCBT5PTYXSr?=
 =?us-ascii?Q?mGwlk3qYaLjuoap1hDop0+sgBtUV4im0Ch8VqM3psIvpqyj1uVTDK0wn/GEd?=
 =?us-ascii?Q?LU3XW5DS5Eoo0kuAogJ/PV82DqLrYZSEv3lwUUf3L3YAsz6nbsn//uXm89hy?=
 =?us-ascii?Q?32LM3HDeyBaEIHxVD3GybPFyS7iEYPOmxNMcoJz3+LyDKH+eE4I0rzZGi/W2?=
 =?us-ascii?Q?NewOPFcMNTn86zBj9Kc4jRMbLzsIDJ90SeZ2KHXyyjUoG/Nrwc1oj76cHoq5?=
 =?us-ascii?Q?LUYmqnvo1QdXahiKBYDYqEZ+sOiOpMQP/au35DFQkyvfqP6Pa/5rFiFBLiBZ?=
 =?us-ascii?Q?eXM5GNSPpjA24n5abi8Sfpxi2w0LLyc9pYhumZ4h3KMYVjfkLb52+LgaYntn?=
 =?us-ascii?Q?6Gk0bZhmLwbSTsvW4oYssp8OnE294O6OGkwkcdEWlzugis7WmwJrkEJElfo0?=
 =?us-ascii?Q?opa157jNHIpXcV6AHxYUs7X936pgSHgHgPFIMT9EHzwPk/a3xPstcb0VmQ+5?=
X-MS-Exchange-AntiSpam-MessageData-1: ZwU3lTRij/NwFw==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a234688-32fb-4f33-c4d9-08df60e503f7
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11196.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 11:08:04.1992 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 26BCrpVsOPF+BDSHIEBObO+Ufy1MEoGayP5W17IABwip/dkmIqftd2TF8Q3eboSt/tkUxIkZhdNHYNOPflHWBUgEYA4zBSBubSrjkvgwurp9cjGc9ab81aBM0B7Y0hA+k3Ou/hAKvFEUe7dnib3gow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUYPR04MB12665
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the two boot flows, the memory layout, how to build U-Boot for
the cv64a6 and cv32a6 configurations and how to prepare the SD card.

Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Reviewed-by: Raymond Mao <raymondmaoca@gmail.com>
---

Notes:
    Changes in v6:
    - Rebase on u-boot/next
    - Flashing section: drop the kernel image, the device tree, the
      extlinux.conf and the root file system partition, which are not
      specific to this board (Yao Zi)
    - Booting section: drop the sentence about the OpenSBI banner, which the
      help text of SPL_OPENSBI_SCRATCH_OPTIONS already documents (Yao Zi)
    - Booting section: end the example log where U-Boot proper starts its
      boot command and refer to the standard boot documentation for the
      rest (Yao Zi)
    
    Changes in v5:
    - Rebase on u-boot/next
    - Booting section: replace the example log by the one captured on the
      board with the EFI loader disabled, and drop the sentence about the
      EFI boot manager
    
    Changes in v4:
    - Rebase on u-boot/next
    - Building section: add the command that builds the 32-bit OpenSBI
      fw_dynamic.bin for the cv32a6 SPL variant, with the ISA string of the
      core, and refer to it in the payload variant (Raymond)
    - Add Raymond's Reviewed-by
    
    Changes in v3:
    - Booting section: replace the example log by one captured on the board,
      which boots Linux through standard boot and extlinux instead of
      stopping at the U-Boot prompt, and document that OpenSBI does not
      print its banner by default
    
    Changes in v2:
    - None

 doc/board/index.rst                     |   1 +
 doc/board/openhwgroup/cva6_genesys2.rst | 168 ++++++++++++++++++++++++
 doc/board/openhwgroup/index.rst         |   9 ++
 3 files changed, 178 insertions(+)
 create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
 create mode 100644 doc/board/openhwgroup/index.rst

diff --git a/doc/board/index.rst b/doc/board/index.rst
index cc1d181a8e1..e307ce53a64 100644
--- a/doc/board/index.rst
+++ b/doc/board/index.rst
@@ -45,6 +45,7 @@ Board-specific doc
    motorola/index
    nvidia/index
    nxp/index
+   openhwgroup/index
    openpiton/index
    ouya/index
    pegatron/index
diff --git a/doc/board/openhwgroup/cva6_genesys2.rst b/doc/board/openhwgroup/cva6_genesys2.rst
new file mode 100644
index 00000000000..2c1982863ae
--- /dev/null
+++ b/doc/board/openhwgroup/cva6_genesys2.rst
@@ -0,0 +1,168 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+CVA6 APU on Digilent Genesys 2
+==============================
+
+CVA6 is an application class RISC-V core maintained by the OpenHW Group. The
+CVA6 APU is the FPGA SoC built around it in the CVA6 repository
+(https://github.com/openhwgroup/cva6, ``corev_apu/fpga``). It targets the
+Digilent Genesys 2 board and provides a CLINT, a PLIC, a 16550 UART, a Xilinx
+SPI controller connected to the SD card slot, a Xilinx GPIO block driving the
+LEDs and a lowRISC Ethernet controller.
+
+Two configurations of the core are supported:
+
+* ``cv64a6``: 64-bit core, ``rv64imafdc``, Sv39 MMU, 1 GiB of DDR3
+* ``cv32a6``: 32-bit core, ``rv32ima``, Sv32 MMU, 128 MiB of DDR3
+
+Boot flow
+---------
+
+The boot ROM of the CVA6 APU parses the GPT of the SD card, copies the first
+partition to DRAM at 0x80000000 and jumps to it. Two boot flows are
+supported from there, selected by the defconfig.
+
+With the ``*_spl_defconfig`` variants, the first partition holds the U-Boot
+SPL::
+
+    Boot ROM -> U-Boot SPL (M-mode) -> OpenSBI (fw_dynamic) -> U-Boot (S-mode) -> Linux
+
+The SPL loads ``u-boot.itb`` from the FAT file system on the second partition
+of the SD card. This FIT image is generated by binman and contains OpenSBI
+``fw_dynamic``, U-Boot proper and the device tree. The SPL runs OpenSBI,
+which in turn starts U-Boot proper in S-mode with the device tree taken
+from the FIT.
+
+Memory layout::
+
+    0x80000000  U-Boot SPL
+    0x80100000  OpenSBI fw_dynamic
+    0x80400000  U-Boot proper
+    0x81000000  SPL BSS and malloc pool
+
+With the plain ``*_defconfig`` variants, the first partition holds OpenSBI
+``fw_payload`` with U-Boot proper embedded as its payload::
+
+    Boot ROM -> OpenSBI (fw_payload) -> U-Boot (S-mode) -> Linux
+
+U-Boot is then entered at 0x80200000 (cv64a6) or 0x80400000 (cv32a6) and
+uses the device tree handed over by OpenSBI, which is the one the boot ROM
+provides.
+
+Building
+--------
+
+SPL variant
+~~~~~~~~~~~
+
+Build OpenSBI for the generic platform first and point ``OPENSBI`` at the
+resulting ``fw_dynamic.bin``:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv64-linux-gnu- PLATFORM=generic
+    export OPENSBI=<opensbi>/build/platform/generic/firmware/fw_dynamic.bin
+
+Then build U-Boot for the 64-bit core:
+
+.. code-block:: bash
+
+    make openhwgroup_cv64a6_genesys2_spl_defconfig
+    make CROSS_COMPILE=riscv64-linux-gnu-
+
+For the 32-bit core, build a 32-bit OpenSBI. The cv32a6 implements neither
+the C nor the F and D extensions, which the default ``PLATFORM_RISCV_ISA`` of
+OpenSBI enables, so set it to match the core:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv32-linux-gnu- PLATFORM=generic \
+        PLATFORM_RISCV_XLEN=32 PLATFORM_RISCV_ISA=rv32ima_zicsr_zifencei
+    export OPENSBI=<opensbi>/build/platform/generic/firmware/fw_dynamic.bin
+
+Then build U-Boot:
+
+.. code-block:: bash
+
+    make openhwgroup_cv32a6_genesys2_spl_defconfig
+    make CROSS_COMPILE=riscv32-linux-gnu-
+
+This produces ``spl/u-boot-spl.bin`` and ``u-boot.itb``.
+
+OpenSBI payload variant
+~~~~~~~~~~~~~~~~~~~~~~~
+
+Build U-Boot proper alone:
+
+.. code-block:: bash
+
+    make openhwgroup_cv64a6_genesys2_defconfig
+    make CROSS_COMPILE=riscv64-linux-gnu-
+
+or ``openhwgroup_cv32a6_genesys2_defconfig`` with a 32-bit toolchain. Then
+build OpenSBI ``fw_payload`` with ``u-boot.bin`` as the payload:
+
+.. code-block:: bash
+
+    cd <opensbi>
+    make CROSS_COMPILE=riscv64-linux-gnu- PLATFORM=generic \
+        FW_PAYLOAD_PATH=<u-boot>/u-boot.bin
+
+For the 32-bit core, use the 32-bit toolchain and add the
+``PLATFORM_RISCV_XLEN`` and ``PLATFORM_RISCV_ISA`` settings given above.
+
+The default payload offsets (0x200000 for RV64, 0x400000 for RV32) match
+``CONFIG_TEXT_BASE`` of the two defconfigs. The resulting
+``fw_payload.bin`` is written to the first partition instead of the SPL.
+
+Flashing
+--------
+
+Create a GPT partition table on the SD card with:
+
+1. a raw partition starting at 1 MiB holding ``spl/u-boot-spl.bin``, or
+   OpenSBI ``fw_payload.bin`` with the U-Boot payload
+2. a FAT partition holding ``u-boot.itb`` (SPL variant only)
+
+For example:
+
+.. code-block:: bash
+
+    sgdisk --clear \
+        --new=1:2048:4095 --change-name=1:spl \
+        --new=2:4096:69631 --typecode=2:0700 --change-name=2:boot \
+        /dev/sdX
+    dd if=spl/u-boot-spl.bin of=/dev/sdX1
+    mkfs.vfat /dev/sdX2
+    mount /dev/sdX2 /mnt
+    cp u-boot.itb /mnt
+
+Booting
+-------
+
+Connect to the Genesys 2 UART at 115200 baud and power on the board. The SPL
+loads ``u-boot.itb`` and runs OpenSBI, which starts U-Boot proper::
+
+    U-Boot SPL 2026.10 (Dec 04 2026 - 11:05:19 +0100)
+    Trying to boot from MMC1
+
+
+    U-Boot 2026.10 (Dec 04 2026 - 11:05:19 +0100)
+
+    CPU:   openhwgroup,cv64a6
+    Model: OpenHW Group CVA6 cv64a6 on Digilent Genesys 2
+    DRAM:  1 GiB
+    Core:  17 devices, 13 uclasses, devicetree: separate
+    MMC:   spi@20000000:mmc@0: 0
+    Loading Environment from nowhere... OK
+    In:    serial@10000000
+    Out:   serial@10000000
+    Err:   serial@10000000
+    Net:   No ethernet found.
+    Hit any key to stop autoboot: 0
+
+U-Boot proper then runs the default boot command, ``bootflow scan``, see
+:doc:`/develop/bootstd/index`. The SD card is accessed over SPI, so loading
+large files from it takes some time during which nothing is printed.
diff --git a/doc/board/openhwgroup/index.rst b/doc/board/openhwgroup/index.rst
new file mode 100644
index 00000000000..fe70360e1df
--- /dev/null
+++ b/doc/board/openhwgroup/index.rst
@@ -0,0 +1,9 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+OpenHW Group
+============
+
+.. toctree::
+   :maxdepth: 2
+
+   cva6_genesys2
-- 
2.43.0

