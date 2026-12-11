Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DC3606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 21:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PzFieVQs;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=OqHy0TUY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A4F1C40C1F;
	Fri, 11 Dec 2026 21:05:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k41OzY1Dv-GT; Fri, 11 Dec 2026 21:05:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9008140BDB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797023104;
	b=J5jervNNWCexfdUjRq7ctc34RmINxNMxKOcAboWdJ9v4LPY+NqtccRSYsmJm3uMbfk7i
	 N3fK0CniUNd0IA3S/8jW+o7gI086SV0MAFHNKgoD+0PubK4hSp7YE85OCMXqH5I77QO3n
	 tsigUP+t1qj+/WkR86lU7XMltxpqwwUKPRpTNEWUfn3ELnhCw85p1URdGf7vl1BHSe/X2
	 OpvHKEMl9AmJP+CvISpQvHDksOryDv91pTw8ZxIbejWC1aHzYZOPu1ZZE0WF9xrqRoPJO
	 3FLEJjrs/ubouLVE6aKq6/6LDBbnvmX7SLkndGbBFSGU2yxar27jb8cqPgX2HrMM22g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797023104;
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
	bh=6njYgRNBmrJWmSv1auJiHck7EiLvS/27LCsLx5tzUAo=;
	b=ZHp3U2tC2Lm08XGQPQGtVMqWOM9Po4p61CaGrWNlAfXkYsU/yA3139Wb7PhMhJQR4P0U
	 V1hmT2eK9CB1WAd0+FjaFVdgCEXD4FSutxDkgP5imw36DyCSEfL05Q8g40yrOpstGXB3m
	 /swbb9T/JJk2eQj6u1VWZcpjaQfFIL4DNmvtsrdp5DPvKxxfNqKOB2TJ6oYxFhIoVLBo9
	 JLW8gvmxQCiOivHpv4QJCW7NmRDvimg72B3r1O5eFx5m2ME5ab0exJFJa45mRaGp3FuIi
	 7C4IQRjWw2NRpwOLaYxAol4IkHln5dNAr9RqqVnnF6JpctIAFJtDrhdsq6Cc7HvBm1A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=OqHy0TUY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797023104;
	bh=6njYgRNBmrJWmSv1auJiHck7EiLvS/27LCsLx5tzUAo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PzFieVQslANR/GXWeKJSLyZ6n73HgvJADQW+fOWdfPU0aHXqN+daucExhsNQrjhxt
	 FOLUoyPTfhwoKzGvCOwlh3btyFFF2xz8Qs4/+Tt+EPhPyBU3BDtoul4k7A5Q/JcIXx
	 Etlnt4JMDcTDIqApc9VN1Qzr3oNmmK9zpUxLYjEF56275BraCMvvQc5fxHL+Cw5HsB
	 rmEH7ANUALnih/DJ8chkULJXpT5V3veJCdBD8+omLPeO7pZJ3CyCniDfRX3IWVxImS
	 UyFh181a3DBE5Rr/GNiwvlHmb5GxKIihr76PVW8Pry7eXFzb3puIQmndz4AWZVx/B+
	 Zc6+B1DZM/anw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9008140BDB;
	Fri, 11 Dec 2026 21:05:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 50F75364
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:05:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3EAD540BDB
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:05:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G1V1t6HgGgKF for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 21:05:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E0E3840B45
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=vladimir.oltean@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=OqHy0TUY
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E0E3840B45
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 21:05:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6njYgRNBmrJWmSv1auJiHck7EiLvS/27LCsLx5tzUAo=;
 b=OqHy0TUY99mz+ej6ehy7MwlplUEhECA+SRBTy2GCgr/rlvKzgqUW42VjVC64gd1L0Gexv+lnOVfrkjMoh4+syS64226KZgcCvarlQ2BLCpNMXLr+8xgctsuNL6q8aUAD8J/McihF5jNJImoEYoW8RG/6RWPfZrJcm+xFTrAHk+OkfDDaRm8MDqY0xQRG7PPDpSaxw08CxJ9ZhiCO4R/J4NBK4EiSDTPsJ4GhTaTep1CEIU5KJN3NJsetEgg3KW9Im7mvcnYX0YI0Fr3U/vjQX2Zx6yKc9eM1kX08vjl5yWXuCV4Fr/5o65+vPQ8SN7LPjzNm4H/e2YYavUoGxoV4LQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by DB8PR04MB6777.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 21:04:56 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 21:04:56 +0000
Date: Fri, 11 Dec 2026 23:04:53 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <axxlEIMYuW6Hj40H@lxl00025.wbi.nxp.com>
References: <20261211095706.3622640-1-vjardin@free.fr>
 <axv0MNGq94WVHEEb@lxl00025.wbi.nxp.com>
 <axxCUzi7XR0IZBj4@L30177.local>
 <axxi40UYR7hS1MTm@lxl00025.wbi.nxp.com>
Content-Type: multipart/mixed; boundary="cd4ztqkccx3gybjv"
Content-Disposition: inline
In-Reply-To: <axxi40UYR7hS1MTm@lxl00025.wbi.nxp.com>
X-ClientProxiedBy: FR4P281CA0037.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c7::10) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|DB8PR04MB6777:EE_
X-MS-PublicTrafficType: Email
client-request-id: e561ad25-2b4d-4f26-bf8e-1c3575bd9916
request-id: 5300f2ce-f62c-4712-b5d1-08df57ca68ba
X-MS-Office365-Filtering-Correlation-Id: 5300f2ce-f62c-4712-b5d1-08df57ca68ba
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|6049299003|1800799024|10070799003|23010399003|19092799006|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261009223027099003|56012099006|11063799006|4143699003|4053099003|41080700001;
X-Microsoft-Antispam-Message-Info: QRhjoY30svpdbFZFg2SeaT8ebRu06dKEcAfxA7nfd/jyM/fqyxmTq91gKlssZbx7T0jfWz+E68IgUXx4FvtKlK+asm+4P/V+lECH1FXhEGm4VOs5bx4pl7kHaxZKRWzBEg/pAabTFz0s+sgCE5cnx6xT6isiFYWPoLyZXyI/z6lYGQroraADkx2WU67gqE3j3Bd0L96uydGFvICOej4FaycK4OSrSJ+zgDX9lZC5mVuvSY7vp7NYTMz0N6HKlxboF/3SoQPRHfWnd4XGQpQYtCKGDe+wZZNDXD2Cb2ZjX8h+OCzV+EkhfNtHq47i0OrGYKsAtTwTLCgxqTBstJQyvQpIlYbChhD/sdHYYpHkjZT1YN8N1ggel20395+pbdcAOOK1+F1ziVrZHqte0QoPYHVJMVij7mZXA4gThmYuxdK8OnRuyciQTKIzW2Ll0I2R/h6CJLHRgkjOKBMYPVSE2tTZ0WvwUa31ExlJI8RKvhce1gPRuOyQ39XJlXS8D0odBP/vLWBUoaTkEawjGce9yUTBSBf5WPFnT+lDH3H0POW6h+hbhpvGJ6DeYq5X0nzWzhrKNTL1C393gBH7uiZqTFurOzO93WEJotLca5t28MecFbeLl00Cl2JWqOnrJDqLVJnJaUrzm1Ah2yUZqa/tIbyzTyAdnFas8EXjW+ew/g00DgmAcE0I1hxwF/F6zATWEeNHm3BGlVZNAgbFedv7jMrTkBl9J1jeHLikU4S5F2o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(6049299003)(1800799024)(10070799003)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006)(4143699003)(4053099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cjiRrz5MVIjDY1nZNLos/n2q3BkyudZMTdEdsZW2Q56h/XJoQbYGn3Ju3FDd?=
 =?us-ascii?Q?weHtbpa2r2mrs76+WHL2roICaPgO4x3VMzevtzuzv2Gf4bLRMZbhlzcO0Tq0?=
 =?us-ascii?Q?U2jGZXM7PvQn3R9b8Zpb9oP2uYc+gWfh8GnuIxlROjoVAQCI+0ST5dVTLTeZ?=
 =?us-ascii?Q?U78d8S2S20TYXW7Xsu2gKUEYDcz0whHNoH1Wwj2OZLfPaFU5dEC+10oQnktN?=
 =?us-ascii?Q?U7BjwEjofgGOyyaSdMtbn9X05aPn+Z320tixy139qE3shJGmHyt8ViG6BadF?=
 =?us-ascii?Q?g6ZAn3VnFtHz097RadAetVyje9vcjbt60I3GOBgDxYoN/H9yx0NpnhLQfc54?=
 =?us-ascii?Q?z/Tkiyi0M2t2MJ4yLXgqyY9R5VR2pQl5q0iaxa4wSV2VuirgX2Hh1AppKqqd?=
 =?us-ascii?Q?qT3Jly2PvBuH6jWLPlLlvJWhqkn1jua/W9GGQh5KreEUWqrW10rjlyw0jbl7?=
 =?us-ascii?Q?3aRWh/Jfozy01Tn1jiNzEjERoFBKcOUCPn63XGLmvYICQhNkjMO4f8ExPamg?=
 =?us-ascii?Q?QRXyS6KEX+TmAyhOG+ckwh9RnCSYjqSDDoZOC9Nk3x/cgReUz1Q9PWSuQ7JQ?=
 =?us-ascii?Q?YaCShqcRCes9BjNjkoHgQLAjkK04LNPlg/MWTTe9oC3vcjn2K82eCvWh/3hj?=
 =?us-ascii?Q?90XH5y5e/RyHBe7LwafsY77otZQrMo2jQAqfcEXmaqAWSMNBuSCtKWuSVPfa?=
 =?us-ascii?Q?KzI54zySNrE497uVSKdH74jhnVhAafF3hP3sspgtW1AI+3UYhudjOIR0o2nH?=
 =?us-ascii?Q?kVoe/vRM1oMcqj3WzKOhXS2/kqJtglRwfak2/JF4aVUsVd4eCdip4p2epunB?=
 =?us-ascii?Q?nx3a2+YbZwOxGz3mcRNDHN/mcJkKJkucJVTE3x/X533ewtYXD+xsVd7jg1N4?=
 =?us-ascii?Q?y2vIr7/Sv+AzK9z6leXX8XEKAz8ZQL+1/vURQCJ61Jkx1OQLDL/AW40pYjlt?=
 =?us-ascii?Q?0UT1+CVHZtFqi3JCSVBTefKJTTtAV5WetoDiCRGmK71LBCc1E2DlckMv/mZv?=
 =?us-ascii?Q?zoECuIR/xGTiRMKEDF87j0NjHjwtY7PqUMssVNnk2gXbpPT+yGcSGXbmM9Iu?=
 =?us-ascii?Q?VCymJ6/s9MX0Np3ggpLSkVeRPVDDjk1P0zUvkI1ji2kkGkHx5XrwNTm5Pvbi?=
 =?us-ascii?Q?+0DNp5M3nbQvfPtfn1LRFtYDiM9BFOpaZT6X2ONRJhokRNVK/7GDwKVaIuZY?=
 =?us-ascii?Q?mzGliNZILj9K7enMvQiITLqhSIl268Vwi2c7fiKPLpQSwBrbxpwtSuC0XWd2?=
 =?us-ascii?Q?ICBCvwey2GSxWN84KWBMfuE7JVqfKklYd2TP62p3resuf8Tv6GKXuqiMYNSj?=
 =?us-ascii?Q?a0Ih3Wg7J38dgkdNfU9K8fwwRBm7PAal5sK/LkKs19Gaj0g8v3BdK9si1GlF?=
 =?us-ascii?Q?8oSQM/3nx7k+2uEw1+vMxlg3u/scrHSiSlTzkMZ2yFzDHR7iYO79lpUUG5Qk?=
 =?us-ascii?Q?yK8jMY6p6PGhA3+StDzWvlzK2jn/jsh6e7ZQ/yWBBt0eWZ/vs0tfF3n68mRA?=
 =?us-ascii?Q?BF3E7rqeho36LAtIHAr8ouwY1FjjgKqDVw8DDZhiS9w55PjSoTHNBj2ALhtx?=
 =?us-ascii?Q?DKn5Vb4krot16K3rCVVwZw9h05tw5RM3i/C05uvY2ruQNDc1wRncvFB9nFUO?=
 =?us-ascii?Q?/a5/6Th0CNMDWEYd2hu629pDfWxlEZWtwGvG9rZt51hHb7mjWq6tfGThlZMm?=
 =?us-ascii?Q?k2prSIkGiVCsu0zElO8q1o7OEObNT5Qoy1kmRkGX/81Sd3XYw3ULUP3E66Wz?=
 =?us-ascii?Q?3mf5u2VfibWe2DVAG0x7j9Nl3Pva6bkVVtS3oX0Y2BbIch1yridO9dUa1LAI?=
X-MS-Exchange-AntiSpam-MessageData-1: JwmVK2ELQh0tug==
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5300f2ce-f62c-4712-b5d1-08df57ca68ba
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:04:56.2944 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g/fWuj5ZtUD7hfg/Q+ifuUKSI7S22GGvcgZQFAHj10BvzFY0B+CLjMAOCk+k0V5TSUH7G2sBXI2RVNHeNeEZEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR04MB6777
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--cd4ztqkccx3gybjv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Dec 11, 2026 at 11:02:06PM +0200, Vladimir Oltean wrote:
> Brain is currently out of service for some reason, I tried to enable
> the driver with the attached patch, it didn't work and I didn't
> investigate why.

Yeah, brain is asking for weekend pretty badly. I said "attached patch"
and I didn't attach any patch. Should be fixed now, sorry.

--cd4ztqkccx3gybjv
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment;
	filename="0001-try-to-enable-pinctrl-driver-on-LX2160A.patch"

From 3526a11c70f10338b2d39f56d28b4d98ca04b180 Mon Sep 17 00:00:00 2001
From: Vladimir Oltean <vladimir.oltean@nxp.com>
Date: Fri, 11 Dec 2026 22:57:16 +0200
Subject: [PATCH] try to enable pinctrl driver on LX2160A

Signed-off-by: Vladimir Oltean <vladimir.oltean@nxp.com>
---
 arch/arm/dts/fsl-lx2160a.dtsi                 | 206 ++++++++++++++++++
 configs/lx2160aqds_tfa_SECURE_BOOT_defconfig  |   1 +
 configs/lx2160aqds_tfa_defconfig              |   1 +
 configs/lx2160ardb_tfa_SECURE_BOOT_defconfig  |   1 +
 configs/lx2160ardb_tfa_defconfig              |   1 +
 configs/lx2160ardb_tfa_stmm_defconfig         |   1 +
 configs/lx2162aqds_tfa_SECURE_BOOT_defconfig  |   1 +
 configs/lx2162aqds_tfa_defconfig              |   1 +
 .../lx2162aqds_tfa_verified_boot_defconfig    |   1 +
 9 files changed, 214 insertions(+)

diff --git a/arch/arm/dts/fsl-lx2160a.dtsi b/arch/arm/dts/fsl-lx2160a.dtsi
index 61d78b74f19d..5f61afd95e3a 100644
--- a/arch/arm/dts/fsl-lx2160a.dtsi
+++ b/arch/arm/dts/fsl-lx2160a.dtsi
@@ -117,6 +117,212 @@
 		clocks = <&sysclk>;
 	};
 
+	dcfg: syscon@1e00000 {
+		compatible = "fsl,lx2160a-dcfg", "syscon", "simple-mfd";
+		reg = <0x0 0x1e00000 0x0 0x10000>,
+		      <0x7 0x00100000 0x0 0x10000>;
+		reg-names = "dcfg_ccsr", "dcfg_dcsr";
+		ranges = <0x0 0x0 0x1e00000 0x10000>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		little-endian;
+
+		pinmux_i2crv: pinctrl@12c {
+			compatible = "fsl,lx2160a-rcw-pinmux";
+			reg = <0x12c 0xc>, <0x168 0x4>;
+
+			i2c1_pins: iic2-i2c-pins {
+				function = "i2c";
+				groups = "iic2";
+			};
+
+			gpio0_31_30_pins: iic2-gpio-pins {
+				function = "gpio";
+				groups = "iic2";
+			};
+
+			ftm0_ch10_pins: iic2-ftm-pins {
+				function = "flextimer";
+				groups = "iic2";
+			};
+
+			esdhc0_cd_wp_pins: iic2-sdhc-pins {
+				function = "sdhc";
+				groups = "iic2";
+			};
+
+			i2c2_pins: iic3-i2c-pins {
+				function = "i2c";
+				groups = "iic3";
+			};
+
+			gpio0_29_28_pins: iic3-gpio-pins {
+				function = "gpio";
+				groups = "iic3";
+			};
+
+			can0_pins: iic3-can-pins {
+				function = "can";
+				groups = "iic3";
+			};
+
+			event65_pins: iic3-event-pins {
+				function = "evt";
+				groups = "iic3";
+			};
+
+			i2c3_pins: iic4-i2c-pins {
+				function = "i2c";
+				groups = "iic4";
+			};
+
+			gpio0_27_26_pins: iic4-gpio-pins {
+				function = "gpio";
+				groups = "iic4";
+			};
+
+			can1_pins: iic4-can-pins {
+				function = "can";
+				groups = "iic4";
+			};
+
+			event87_pins: iic4-event-pins {
+				function = "evt";
+				groups = "iic4";
+			};
+
+			i2c4_pins: iic5-i2c-pins {
+				function = "i2c";
+				groups = "iic5";
+			};
+
+			gpio0_25_24_pins: iic5-gpio-pins {
+				function = "gpio";
+				groups = "iic5";
+			};
+
+			esdhc0_clksync_pins: iic5-sdhc-clk-pins {
+				function = "sdhc-clk";
+				groups = "iic5";
+			};
+
+			dspi2_miso_mosi_pins: iic5-spi3-pins {
+				function = "spi";
+				groups = "iic5";
+			};
+
+			i2c5_pins: iic6-i2c-pins {
+				function = "i2c";
+				groups = "iic6";
+			};
+
+			gpio0_23_22_pins: iic6-gpio-pins {
+				function = "gpio";
+				groups = "iic6";
+			};
+
+			esdhc1_clksync_pins: iic6-sdhc-clk-pins {
+				function = "sdhc-clk";
+				groups = "iic6";
+			};
+
+			fspi_data74_pins: xspi1-data74-pins {
+				function = "flexspi";
+				groups = "xspi1-data74";
+			};
+
+			gpio1_31_28_pins: xspi1-data74-gpio-pins {
+				function = "gpio";
+				groups = "xspi1-data74";
+			};
+
+			fspi_data30_pins: xspi1-data30-pins {
+				function = "flexspi";
+				groups = "xspi1-data30";
+			};
+
+			gpio1_27_24_pins: xspi1-data30-gpio-pins {
+				function = "gpio";
+				groups = "xspi1-data30";
+			};
+
+			fspi_dqs_sck_cs10_pins: xspi1-base-pins {
+				function = "flexspi";
+				groups = "xspi1-base";
+			};
+
+			gpio1_23_20_pins: xspi1-base-gpio-pins {
+				function = "gpio";
+				groups = "xspi1-base";
+			};
+
+			esdhc0_cmd_data30_clk_vsel_pins: sdhc1-base-sdhc-vsel-pins {
+				function = "sdhc";
+				groups = "sdhc1-base";
+			};
+
+			gpio0_21_15_pins: sdhc1-base-gpio-pins {
+				function = "gpio";
+				groups = "sdhc1-base";
+			};
+
+			dspi0_pins: sdhc1-base-spi1-pins {
+				function = "spi";
+				groups = "sdhc1-base";
+			};
+
+			esdhc0_cmd_data30_clk_dspi2_cs0_pins: sdhc1-base-sdhc-spi3-pins {
+				function = "sdhc-spi";
+				groups = "sdhc1-base";
+			};
+
+			esdhc0_cmd_data30_clk_data4_pins: sdhc1-base-sdhc-data4-pins {
+				function = "sdhc-data4";
+				groups = "sdhc1-base";
+			};
+
+			esdhc0_dir_pins: sdhc1-dir-pins {
+				function = "sdhc";
+				groups = "sdhc1-dir";
+			};
+
+			gpio0_14_12_pins: sdhc1-dir-gpio-pins {
+				function = "gpio";
+				groups = "sdhc1-dir";
+			};
+
+			dspi2_cs31_pins: sdhc1-dir-spi3-pins {
+				function = "spi";
+				groups = "sdhc1-dir";
+			};
+
+			esdhc0_data75_pins: sdhc1-dir-sdhc-pins {
+				function = "sdhc-data";
+				groups = "sdhc1-dir";
+			};
+
+			gpio1_18_15_pins: iic8-iic7-gpio-pins {
+				function = "gpio";
+				groups = "sdhc2-data74";
+			};
+
+			i2c6_i2c7_pins: iic8-iic7-i2c-pins {
+				function = "i2c";
+				groups = "sdhc2-data74";
+			};
+
+			i2c0_pins: iic1-i2c-pins {
+				function = "i2c";
+				groups = "iic1";
+			};
+
+			gpio0_3_2_pins: iic1-gpio-pins {
+				function = "gpio";
+				groups = "iic1";
+			};
+		};
+	};
+
 	gic: interrupt-controller@6000000 {
 		compatible = "arm,gic-v3";
 		reg = <0x0 0x06000000 0 0x10000>, /* GIC Dist */
diff --git a/configs/lx2160aqds_tfa_SECURE_BOOT_defconfig b/configs/lx2160aqds_tfa_SECURE_BOOT_defconfig
index 2460397c4e26..4662f0d22357 100644
--- a/configs/lx2160aqds_tfa_SECURE_BOOT_defconfig
+++ b/configs/lx2160aqds_tfa_SECURE_BOOT_defconfig
@@ -109,3 +109,4 @@ CONFIG_USB_XHCI_DWC3=y
 CONFIG_USB_MAX_CONTROLLER_COUNT=2
 CONFIG_RSA=y
 CONFIG_RSA_SOFTWARE_EXP=y
+CONFIG_PINCTRL=y
diff --git a/configs/lx2160aqds_tfa_defconfig b/configs/lx2160aqds_tfa_defconfig
index f58c70b25242..48710f6d08f5 100644
--- a/configs/lx2160aqds_tfa_defconfig
+++ b/configs/lx2160aqds_tfa_defconfig
@@ -116,3 +116,4 @@ CONFIG_USB_XHCI_DWC3=y
 CONFIG_USB_MAX_CONTROLLER_COUNT=2
 CONFIG_WDT=y
 CONFIG_WDT_SBSA=y
+CONFIG_PINCTRL=y
diff --git a/configs/lx2160ardb_tfa_SECURE_BOOT_defconfig b/configs/lx2160ardb_tfa_SECURE_BOOT_defconfig
index 80f8bf4e3d8d..67f7ebb10bff 100644
--- a/configs/lx2160ardb_tfa_SECURE_BOOT_defconfig
+++ b/configs/lx2160ardb_tfa_SECURE_BOOT_defconfig
@@ -98,3 +98,4 @@ CONFIG_USB_XHCI_DWC3=y
 CONFIG_USB_MAX_CONTROLLER_COUNT=2
 CONFIG_RSA=y
 CONFIG_RSA_SOFTWARE_EXP=y
+CONFIG_PINCTRL=y
diff --git a/configs/lx2160ardb_tfa_defconfig b/configs/lx2160ardb_tfa_defconfig
index c42380bd30dd..be4a1f825f73 100644
--- a/configs/lx2160ardb_tfa_defconfig
+++ b/configs/lx2160ardb_tfa_defconfig
@@ -109,3 +109,4 @@ CONFIG_USB_XHCI_DWC3=y
 CONFIG_USB_MAX_CONTROLLER_COUNT=2
 CONFIG_WDT=y
 CONFIG_WDT_SBSA=y
+CONFIG_PINCTRL=y
diff --git a/configs/lx2160ardb_tfa_stmm_defconfig b/configs/lx2160ardb_tfa_stmm_defconfig
index c9ac596bcff7..f7caa08e7dee 100644
--- a/configs/lx2160ardb_tfa_stmm_defconfig
+++ b/configs/lx2160ardb_tfa_stmm_defconfig
@@ -108,3 +108,4 @@ CONFIG_USB=y
 CONFIG_USB_XHCI_HCD=y
 CONFIG_USB_XHCI_DWC3=y
 CONFIG_USB_MAX_CONTROLLER_COUNT=2
+CONFIG_PINCTRL=y
diff --git a/configs/lx2162aqds_tfa_SECURE_BOOT_defconfig b/configs/lx2162aqds_tfa_SECURE_BOOT_defconfig
index a67887959bca..7bdf4748350b 100644
--- a/configs/lx2162aqds_tfa_SECURE_BOOT_defconfig
+++ b/configs/lx2162aqds_tfa_SECURE_BOOT_defconfig
@@ -110,3 +110,4 @@ CONFIG_WDT=y
 CONFIG_WDT_SBSA=y
 CONFIG_RSA=y
 CONFIG_RSA_SOFTWARE_EXP=y
+CONFIG_PINCTRL=y
diff --git a/configs/lx2162aqds_tfa_defconfig b/configs/lx2162aqds_tfa_defconfig
index 1b0e1f13f88d..4e64858ad735 100644
--- a/configs/lx2162aqds_tfa_defconfig
+++ b/configs/lx2162aqds_tfa_defconfig
@@ -118,3 +118,4 @@ CONFIG_USB_XHCI_HCD=y
 CONFIG_USB_XHCI_DWC3=y
 CONFIG_WDT=y
 CONFIG_WDT_SBSA=y
+CONFIG_PINCTRL=y
diff --git a/configs/lx2162aqds_tfa_verified_boot_defconfig b/configs/lx2162aqds_tfa_verified_boot_defconfig
index ddafbae5cc73..1be61b86d277 100644
--- a/configs/lx2162aqds_tfa_verified_boot_defconfig
+++ b/configs/lx2162aqds_tfa_verified_boot_defconfig
@@ -119,3 +119,4 @@ CONFIG_USB_XHCI_HCD=y
 CONFIG_USB_XHCI_DWC3=y
 CONFIG_WDT=y
 CONFIG_WDT_SBSA=y
+CONFIG_PINCTRL=y
-- 
2.53.0


--cd4ztqkccx3gybjv--
