Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF68606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=f1f8bMdQ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bCZ0oEHP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C644060AD2;
	Wed, 23 Dec 2026 11:08:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JvCWpETM2tHf; Wed, 23 Dec 2026 11:08:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 838E760AAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024089;
	b=JrsEB2UVTcA249UXGounhO8XssNUS+Vqb/BZ2vhZDcngg/0kk5K0O4VsSAuf12jP/RpP
	 mnfcY2FF8HmbG1uxczjAfdkDhes2j7edYPx78z7l5wzAw+RN3knldPDMgO3Q+PFz60G3C
	 ldsn/3e86RnmDl0wIfnooHsZ8XQGIgkoiM9JcuI3LrFnUXs1XP9mTo9lY8qN4IfutERUo
	 1YQMaMLNDlV/0oU/fK3mHkqDmuLYDM6qfuobUr/IiDD6JG50A+gm1OjVlxrT1A8LZT0qu
	 y2PvwkY4uTN1M82Ky++U2+Zo8EDA62hHhS7SmyDbIt1gc5Re7QkKkOWuda5ZYZDwAQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024089;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=LEPdiRnzsiRbgAa61W2kpJZbjJdTcyTm6mooN/5NO5g=;
	b=sOQMoYCCdb+geVRmPeambZq7kIejJDmC2G+cRccjxKxa2vh4z/vK748lzDSRFaquuZ02
	 bLcgwWKu8n5+0pBNDReKy1iJWC+i03sUV8aiJ0K3jyFhhzrjyzj+3GAhTU1uPoQZmdwUV
	 aiQo4kgAGJMI0UIsJrPahZidyPmB+h1BBjgfWzNOyOOefah1TV9qpmD4YT4JGKAPkj8iu
	 oXnb40krYcpV/83boRyyRxeDBZ1qpjVPi93ZpoeIB1OSxpuBAUs68yEgFr+OWq9AFPzL9
	 MxnUwGH3MSLZHNrJN9nqoCDRe+6Q4OP1TzIuNWDi9FCGdG5UMblLk7XFh01aIIcrKGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798024089;
	bh=LEPdiRnzsiRbgAa61W2kpJZbjJdTcyTm6mooN/5NO5g=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=f1f8bMdQJQbT9n6I59YVIFkeaLgs5a+NxSXj8PV4r+fbdGLCj+XToxnY6A9EAOHqR
	 58rTOSiUI0c3dCiT6sopHGHZfOG86Z02XwubutQhoxxI5ni4nLl6sDxXvg5rc9NniQ
	 ZmTvPSbQ/ItWvc5EgdB37YlrtXqXzA4YxIA99MvRKeYlMFLRu7rw4EgSfiAuIcgfsE
	 2T6R7KN9HeJWmxPVIjUThtO4Og21Kq8ozdXQlUNIa0N4X9tRA+vPDvl9IlRm4ukkj9
	 2Wyj6eh/ZZ12swsH4fRH/2XJ4CTXfKe9+5LmqGlcA0jr9k6yvbvPImTRya8GY6y5dy
	 Cv/Wtl/44mvEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 838E760AAA;
	Wed, 23 Dec 2026 11:08:09 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0B14475
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:08:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E487C401B9
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qRxp3zIRpIAe for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:08:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 25C2840120
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bCZ0oEHP
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 25C2840120
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LEPdiRnzsiRbgAa61W2kpJZbjJdTcyTm6mooN/5NO5g=;
 b=bCZ0oEHPuSLwMgFh8YtXeLS/zMcUgBzbp0eSM3oKKJQYjUiMfkrlFV0Er9NmApz6zyWHnuHZTh54gNDmjgQs1K7PwgUNH0brkAAioxkXP9gQZT7lNMNV3IT7UVLyRvy2nAyIyFPiddKRWxhXqoaofr1aTTdRbVSESCNbP47EYml7u/R1ExZKZ7AwDTTER0fqw9U0/ehlssy9RNHbXCpepHAt4Zaa9L1bhdDaZvM36m1AoRnlf2ZdemjnP+Uaq0XwVwlPFnEyezUGkZVb1PO/I1MawRMk1oYxhA3mpWeMKbsd7FaPfmGRPyNv9JpzYjF2+tEBrmHg80DUlxxbOH/82A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11196.eurprd04.prod.outlook.com
 (2603:10a6:800:291::22) by PAXPR04MB8831.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 11:08:01 +0000
Received: from VI2PR04MB11196.eurprd04.prod.outlook.com
 ([fe80::58a9:540d:8d66:4799]) by VI2PR04MB11196.eurprd04.prod.outlook.com
 ([fe80::58a9:540d:8d66:4799%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 11:08:01 +0000
From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
To: u-boot@lists.u-boot-project.org, Leo Liang <leo.liang@sifive.com>,
 Tim Ouyang <tim609@andestech.com>, Tom Rini <trini@konsulko.com>,
 Yao Zi <me@ziyao.cc>
Cc: Raymond Mao <raymondmaoca@gmail.com>, Conor Dooley <conor@kernel.org>,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v6 0/2] riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2
Date: Wed, 23 Dec 2026 12:22:00 +0100
Message-Id: <20261223112202.1060590-1-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR4P281CA0079.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::9) To VI2PR04MB11196.eurprd04.prod.outlook.com
 (2603:10a6:800:291::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11196:EE_|PAXPR04MB8831:EE_
X-MS-PublicTrafficType: Email
client-request-id: c3af69c1-35af-43a8-aa8e-c77362eeb9cd
request-id: 97c6ff3b-e0c6-43f1-dfd5-08df60e50228
X-MS-Office365-Filtering-Correlation-Id: 97c6ff3b-e0c6-43f1-dfd5-08df60e50228
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|19092799006|1800799024|23010399003|366016|5023799004|11063799006|56012099006|18002099003|6133799003|3023799007|10067099003|261026140227099003|261022115727099003|261021121427099003|261009223027099003|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: xWyUJTdFNCsJzH5aCrdsmFPCqP1HsotV2A7ysy9TKLd6ZzsjZblQELroT57OMDjy5WZgsY2UIo3dFdGOtB6R4pR8C8ckGR/EJ014megthhOsTjGpO8STH7KpovFGXa5O/yLGnE8dfoQpjvpqWTO1xh1ljPb+O8jJSz80lCsPPSWYB7F+YmZdBuzaDH5QRo58XnUuDHVib+QiGiFXBo4Q/NfU+Z0xUqAHp8nWVSKKTW3L4HN3ouMRmb6jCMm6JlBSh8yu9oYVXWVeZuXopQmDlSIOZBCpaWkhA/h0M8rVdA4xmYHUMVwsqzdmqpmBL2g8SmR1rm8tp1bYnypV93hBaEtJUNCVszLQ3Y4dGd6ZRcerlBX+AlUgmkbxWE7OHLdUskaSDBezwcDTon1zkQzAB1jUNIYJ5pRNTP2y3V4RAYoy2cNJ8zcupLxPeGGmLQ/5sPFApp2MTgfG+RfUexzG6KoxoCgaqndIkrAU2fK7sW6MH69H02Cbd5q4bcTUU+ufsYoRmhsCfZiWa2svcTiH2Pvv68gtv0eP+v/AKt9FYavWh04/tcuBdYnrwHjra3ZEQ/SFaTdrAg+om4gsnUAL9+HAQCWMf+ZWohltXL/XEzqTtygowg6UrteopOWaeq2G
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(19092799006)(1800799024)(23010399003)(366016)(5023799004)(11063799006)(56012099006)(18002099003)(6133799003)(3023799007)(10067099003)(261026140227099003)(261022115727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Iwe/k5kk6Nv0XXQRbqApoDmtZLVnvJ8oH2ApQrtmR6qzSXdeAXcwdZM1/LvL?=
 =?us-ascii?Q?ExpudIx6ipqaNZgf0zd7Ac2eRXXQtxT0R6KgMhndB1LJdFP89Kg2uCKO/3ap?=
 =?us-ascii?Q?IP659WQXwArXuC1Ram3OarKpit4bjfr4A0/9X30Y15LN//KnsL4kcXUrAIpK?=
 =?us-ascii?Q?qV9pKECzz05sMthRXLrFD3LspCgBCJ26eScDsxH5NzVU51j6oMDf7e8p0drn?=
 =?us-ascii?Q?VLKNUQm1frIVmVZXMRreaXYzPrTX7wpeoWUYubwOP46DGyXYgQvhE1mMVYLe?=
 =?us-ascii?Q?BFttTk91ILmHS0XyD/6rbeAvPn1ZkcRee/ZxwZukhiOFrkqMyEzPU4P3X9i6?=
 =?us-ascii?Q?kPgBYbTRJS9deVkPfsyJnoc4QWBUWuNnsMpGw1os4Uih1O63jMb99k2s9e5q?=
 =?us-ascii?Q?OOuCW4m20AFYhPKFJWc7wB6Ge4vTWt7hU96+YurEZrZsWCgY7CDAYlFCM7we?=
 =?us-ascii?Q?vMxJEj5jDKQUs6ztxGjsGtb6AO0gHeQgKr9b4ReiDnd1hTWMcAB0+WR7fVCM?=
 =?us-ascii?Q?XVkRpSvwnFnCy7p3yMOBjeQjrNxujqGgcleySJuKeJ0VYI88oWwyz0eaiDoA?=
 =?us-ascii?Q?YnLIto2nQpAxYyqYt0yb69yj8/Fq3irkj7qjusP9MPIKFnU+Qr1gKARLSIhJ?=
 =?us-ascii?Q?8bK5j05rtSKICFZbtxxSTmNeY5X6ehtmeSYF13wV1PiHx7wOZiLmUYdGzwHa?=
 =?us-ascii?Q?Q3PKo9hc8bqqnTsB7ZgURNQAluksAnua7lN8HcIdxV6dN2dgmlxicXFbdFqs?=
 =?us-ascii?Q?N5o2xQz/k2iqA4JQb4GHOWETyFz3IjF1zf9dFHffurKmfhKsDyFKJ6g343Pv?=
 =?us-ascii?Q?M1Ir/gjwaLDjC00MBVRQ8zPVip+YqMGUVe6fregM7ewUiodwb3U5Wbz2NFb+?=
 =?us-ascii?Q?s2Guit2HVjWb364J+sKN2ZYavZ2aLjDX+dv8zZFqP0/hMtSm7EnMmZPK+hrA?=
 =?us-ascii?Q?ZCa8vaqvsElKNI6v9AQ3I0GIgHjm6TrUwsDGInGcdqRxCxeXNS+d0bie8GQh?=
 =?us-ascii?Q?F34WGAbp+qVGKSLD7S9sTeRY+Ae1KqrZj7kK9nSG4aORuCnOV/1Jr+i9nml8?=
 =?us-ascii?Q?cwQSEvZl93ad4w0GbUTUqmatIHtrki9wR1oFU2eZZKT5pirifp+7maUjBROd?=
 =?us-ascii?Q?P+OGWdaUrgaOgckZ06jFrP5ou+6WcXfApf0KOtP0c+tJqYNbBYTHrYE9JeYW?=
 =?us-ascii?Q?m9XmJsPFRwcP1iX6H7KdCmUzfuEuin88k9UgG+4qLnVHKxYNNYWWXrOV3TRv?=
 =?us-ascii?Q?fHqU8/Ua+r2k3rWjqR1+x85iujhFNW8m4OIF5KOOtKZZTwC4Jyh/69hHzZ80?=
 =?us-ascii?Q?xFsMEGxvua6C5D5d2+/seKNCaOwoyb1nR8aqS3I76rkKzd2OKNtwgSn7NDgn?=
 =?us-ascii?Q?E/PDlyAmI9pKp1VaX2Y6nxiL10ZmzFk5UdW0BPMEQjd3S9dnzlG6kxQ9LPXT?=
 =?us-ascii?Q?zkIO27GmZDnlT0bpY38I7g4+KSQUUYIKixOajiGvzydVXo5inwwQs5I9aeom?=
 =?us-ascii?Q?k9MhonZZGK1dmHavJuvSj2XVqSZDND0Aetetqd+U2ImIHQGZcaxSswcCH9Tr?=
 =?us-ascii?Q?szGnGGvtjIlw48hIM9K6SyD9VxW+usJFvZob56BUxkn5VkDTD5muN6Ie6Q3v?=
 =?us-ascii?Q?/e4VKHFuDjWBrXBsjtv2oh/tYwN7S76McSywP1v2k4k7yr68jqcKjBabXz4B?=
 =?us-ascii?Q?u1We7lWm87H+gsCFSlO47vuhAZ866qK4LttoMuFVQFLFOSHhtIpkCFgX3G5/?=
 =?us-ascii?Q?UfDf0chPOsCm/VcVy3W0rRC9GhUTwoTsjC+Tbf4qyQxl9XoXEtmYdkWivVZt?=
X-MS-Exchange-AntiSpam-MessageData-1: W31NO6Z9Gs49Jw==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97c6ff3b-e0c6-43f1-dfd5-08df60e50228
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11196.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 11:08:01.2028 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zH/Wfb0Rwj/QxKa23PEChQ1l7E/3F/m/Z5oIPGS+AFL3GM+FIKKV9bLmZ9vfw28dctFFB7xxf/cu4+GYTzViPze+hXxs/86BqLo3bB07HzyzhSgPBK700d1FscFYG0UJKmq+sN6z3OFj2ftaeZbdBw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8831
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
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the OpenHW Group CVA6 APU, the FPGA SoC
built around the CVA6 core (https://github.com/openhwgroup/cva6,
corev_apu/fpga, release v5.3.0), running on the Digilent Genesys 2.

Both configurations of the core built for this board are covered: the
64-bit cv64a6 (rv64imafdc, Sv39, 1 GiB) and the 32-bit cv32a6 (rv32ima,
Sv32, 128 MiB). The SoC description is shared in a dtsi and the two
board .dts files only carry the core specific properties.

As for the QEMU and OpenPiton boards, each core gets two defconfigs. The
*_spl_defconfig variants use the standard RISC-V boot flow: the CVA6
boot ROM copies the first SD card partition to DRAM and jumps to the
U-Boot SPL, which runs in M-mode, loads u-boot.itb from a FAT partition
and hands over to OpenSBI fw_dynamic carried in the FIT, which starts
U-Boot proper in S-mode. The plain *_defconfig variants build U-Boot
proper alone, to be embedded in OpenSBI fw_payload placed in the first
partition, which is how the OpenHW Group CVA6 SDK boots the board today.
No change to the generic RISC-V code is needed.

Patch 1 adds the device trees, the board support and the defconfigs,
patch 2 the documentation.

The device trees follow the ones under review for Linux [1], where the
vendor prefix and the CPU, CLINT and PLIC compatibles have been acked by
Conor Dooley. Once they are merged there, the board can switch to
dts/upstream.

The series is based on u-boot/next, where the four configurations are
build tested: the cv64a6 ones with GCC 15.1 and the cv32a6 ones with the
kernel.org GCC 14.2 toolchain that buildman fetches. The cv64a6 SPL
configuration was tested on the Genesys 2 with the same patches applied
to U-Boot 2026.10, built through Buildroot with USE_BOOTCOMMAND enabled,
which 2026.10 needs for the default boot command: the SPL loads
u-boot.itb from the SD card, OpenSBI v1.9 starts U-Boot proper, and
U-Boot boots Linux 7.3 through extlinux without user intervention.
OpenSBI v1.9 built with GCC 13.3 needed a fix for a stack corruption in
ariane_early_init(), which is in OpenSBI master since commit
426a7e2c9ae2 ("platform: generic: ariane: fix stack corruption on early
init"). The cv32a6 configurations were not run on hardware.

v6 addresses Yao Zi's comments on the documentation: the Linux boot
setup, which is not specific to the board, and the note on the OpenSBI
banner are removed from patch 2. Patch 1 is only rebased. Both patches
carry Raymond's Reviewed-by, given before the documentation was
shortened. Leo, could you take the series through
riscv-features-for-next? Tom, if that is easier, could it be applied
directly? If something is still missing, please tell me.

[1] https://lore.kernel.org/r/20261102141727.640769-1-marouene.boubakri@oss.nxp.com

Changes in v6:
- Rebase on u-boot/next
- Patch 2: drop the kernel image, the device tree, the extlinux.conf and
  the root file system partition from the Flashing section, which are
  not specific to this board (Yao Zi)
- Patch 2: drop the sentence about the OpenSBI banner, which the help
  text of SPL_OPENSBI_SCRATCH_OPTIONS already documents (Yao Zi)
- Patch 2: end the example log where U-Boot proper starts its boot
  command and refer to the standard boot documentation (Yao Zi)
- Link to v5: https://lore.kernel.org/u-boot/20261218180408.1050541-1-marouene.boubakri@oss.nxp.com/

Changes in v5:
- Rebase on u-boot/next
- Patch 1: disable EFI_LOADER in the four defconfigs. EFI boot is not
  used on this board and standard boot tried the EFI boot manager,
  which failed, before extlinux. This is the only change to the patch
  since v4
- Patch 1: add Raymond's Reviewed-by, given on v4
- Patch 2: replace the example log of the Booting section by the one
  captured on the board with the EFI loader disabled, and drop the
  sentence about the EFI boot manager
- Build test the cv32a6 configurations on u-boot/next
- Link to v4: https://lore.kernel.org/u-boot/20261204161628.1007595-1-marouene.boubakri@oss.nxp.com/

Changes in v4:
- Rebase on u-boot/next
- Patch 1: drop riscv,max-priority from the PLIC node, which nothing
  reads in U-Boot or OpenSBI and which the Linux device tree does not
  have (Raymond)
- Patch 1: drop the board_fit_config_name_match() override, so that the
  common code selects the default configuration of the FIT (Raymond)
- Patch 1: drop CMD_BOOTZ from the cv32a6 defconfigs, bootz_setup() is
  not implemented for RISC-V (Raymond)
- Patch 2: add the command that builds the 32-bit OpenSBI
  fw_dynamic.bin for the cv32a6 SPL variant (Raymond)
- Patch 2: add Raymond's Reviewed-by
- Link to v3: https://lore.kernel.org/u-boot/20261129014817.986989-1-marouene.boubakri@oss.nxp.com/

Changes in v3:
- Rebase on u-boot/next
- Patch 1: enable BOOTSTD_DEFAULTS in the four defconfigs. v2 defined no
  default boot command, so U-Boot proper stopped at its prompt; it now
  runs "bootflow scan" and boots through extlinux by itself
- Patch 2: replace the example log of the Booting section by one
  captured on the board and document that OpenSBI does not print its
  banner by default
- Link to v2: https://lore.kernel.org/u-boot/20261126173454.978816-1-marouene.boubakri@oss.nxp.com/

Changes in v2:
- Rebase on u-boot/next
- Patch 1: sync the device trees with v2 of the Linux series: version
  the board compatibles after the CVA6 release the bitstream is built
  from (openhwgroup,cv{32,64}a6-genesys2-v5.3.0,
  openhwgroup,cva6-apu-v5.3.0), replace clock-frequency in the cpu node
  by a clocks property and document that the 50 MHz clock is the output
  of an MMCM without a register interface
- Link to v1: https://lore.kernel.org/u-boot/20261102135820.640652-1-marouene.boubakri@oss.nxp.com/

Marouene Boubakri (2):
  riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2 board support
  doc: board: add OpenHW Group CVA6 APU on Digilent Genesys 2

 arch/riscv/Kconfig                            |   5 +
 arch/riscv/cpu/cva6/Kconfig                   |  21 +++
 arch/riscv/cpu/cva6/Makefile                  |   5 +
 arch/riscv/cpu/cva6/dram.c                    |  20 +++
 arch/riscv/dts/Makefile                       |   1 +
 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv32a6-genesys2.dts            |  30 ++++
 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv64a6-genesys2.dts            |  32 ++++
 arch/riscv/dts/cva6-genesys2-u-boot.dtsi      |  47 +++++
 arch/riscv/dts/cva6-genesys2.dtsi             | 168 ++++++++++++++++++
 board/openhwgroup/cva6_genesys2/Kconfig       |  60 +++++++
 board/openhwgroup/cva6_genesys2/MAINTAINERS   |  12 ++
 board/openhwgroup/cva6_genesys2/Makefile      |   5 +
 .../openhwgroup/cva6_genesys2/cva6_genesys2.c |  16 ++
 configs/openhwgroup_cv32a6_genesys2_defconfig |  19 ++
 .../openhwgroup_cv32a6_genesys2_spl_defconfig |  25 +++
 configs/openhwgroup_cv64a6_genesys2_defconfig |  18 ++
 .../openhwgroup_cv64a6_genesys2_spl_defconfig |  24 +++
 doc/board/index.rst                           |   1 +
 doc/board/openhwgroup/cva6_genesys2.rst       | 168 ++++++++++++++++++
 doc/board/openhwgroup/index.rst               |   9 +
 include/configs/openhwgroup_cva6_genesys2.h   |  25 +++
 23 files changed, 723 insertions(+)
 create mode 100644 arch/riscv/cpu/cva6/Kconfig
 create mode 100644 arch/riscv/cpu/cva6/Makefile
 create mode 100644 arch/riscv/cpu/cva6/dram.c
 create mode 100644 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv32a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv64a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cva6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cva6-genesys2.dtsi
 create mode 100644 board/openhwgroup/cva6_genesys2/Kconfig
 create mode 100644 board/openhwgroup/cva6_genesys2/MAINTAINERS
 create mode 100644 board/openhwgroup/cva6_genesys2/Makefile
 create mode 100644 board/openhwgroup/cva6_genesys2/cva6_genesys2.c
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_spl_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_spl_defconfig
 create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
 create mode 100644 doc/board/openhwgroup/index.rst
 create mode 100644 include/configs/openhwgroup_cva6_genesys2.h


base-commit: 401312d45ab18790d5b97ebaa1ea754cf004a1c5
-- 
2.43.0

