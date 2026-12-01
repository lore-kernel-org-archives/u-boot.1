Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FA2606A327
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 09:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WdB3wRWq;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KW3ellfz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8BC586089D;
	Tue,  1 Dec 2026 09:28:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C1g81W-5UGhc; Tue,  1 Dec 2026 09:28:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC074608B6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796117325;
	b=kXz53pK8TyRNJVQVyIzgDPOGl87D2/O11QfHWx+WGcJJjgRES2xlO/+p0afK1E37Z7hF
	 ErhXiqpP+8Az8S2BLcMpI0ZlApsvWNADugI7Ks0ZsATLz24yto40yhzg2XyB2wPwK8fek
	 9I1uxgNLM92fB6oHdK9Yky6Lv7G/oOl1XaC2PTnhNZ2kDI1+JSPyqls/NZNNtV7rwMOqY
	 HOYZUgFpHJS2qgMyoABDBBGa5SjKiVAmKVsx1Fxb9kEDZ6qR69i3VRn89Npxd46bBkHOg
	 H3rux03uU1hnwSmQ05FNMuiTxx1iNMww8tveaJ++vuqOGYUbI0YtM7GyX+J0O7pH74A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796117325;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=gujnPeKZl46svZ0UVDFhLHMPbqJ22Q/wkVV7R/w5T3g=;
	b=CpyumCEzUt2UR+3r4D6wwQb4WPSOUNv8BspwcWjK/+6HHmpzBt9dGEumptTMLXNLXy2r
	 LzX+Cy5d0VC/ES1MmG2X6ORrPwIHO9IDHaYdJpDgJXaSlu+fikDqwdBoYZmfz+u+c2cOb
	 wMWVV2TLt1O1vq/OcaVJ/38AVcxJgvWMUmhOIkQRqUx7uQkLZxymQv7/J7aU/x+3wAbnw
	 OfiIpUt0hBrGwJl/pl1mKeFf2cSKWe8VmAgVIKtGKNwg32mtgvWiDNmNtfV2m3YLFeywZ
	 /dUW+4DOQu9jfHb2imTmT8YJYV1g60t19eYUjmiRsPAVGIm1U41mT18aspe9+AfeU2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KW3ellfz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796117325;
	bh=gujnPeKZl46svZ0UVDFhLHMPbqJ22Q/wkVV7R/w5T3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WdB3wRWqy6rQARW8+dNGf2MkPceXSUkUOROn19xh5uIOnQRKTLBhEHFU+CdRcYICF
	 rBrT+pShwDNEYioRvJnumfdmIYUbmtE6G5UjLNs5uAsXWWeFGZj+pr0s8mO+1HItVt
	 dYPxPvnLzayaKm80FO+d8QaxDitDZaQ6ktL10Ht3G9cyD7s5fK5vTjz/3k4RD7M44h
	 GgNDFCmLkzOiJ2PlMYLWg558j0kKPwD0OU4Ue8Jxnf6KSbGT/O2tDcGvWSNNAoIXmL
	 dLKBGn+L8UvyoxAwfjb4X+8+RJyMl7S6BX8C7njW9AlmB7swKrGU/dMqFs6p1UEeD4
	 gbgztEEgqKIGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC074608B6;
	Tue,  1 Dec 2026 09:28:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 272A02BD
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 077CA608AE
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tqw8DcjIV80I for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 09:28:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B86D60870
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KW3ellfz
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4B86D60870
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 09:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gujnPeKZl46svZ0UVDFhLHMPbqJ22Q/wkVV7R/w5T3g=;
 b=KW3ellfzYVkJoGPUp1cC/Y9wkEiGLXKomzi0a8LdhVN0n3vtt7lE/w6mwq0tKMqtpfhtTKfE71Q899MXlIDTHTzjQRDD+oh/wUEMY/r24fiX+8hDrb6Za02p9QjAtVfP7WyPVzqzpgLd/XxEWP1sC+5D1IYFOvr9ns0PkjfL8vkUng5+xjEa0Usm8yB+VOo0Dt0z2AyT9Tzqj3sl459b5tYiXEpmRBwxN/BzHXyWjvRKZqRlWX/E9JgSzHG9Iwg0tnJ6C3MrPAyxDh/WQxIKcuaHNBu7jOv+iMWA37HzCCQYQ1yc2miEtqg1Ffu9AbjePTodGPmf9K7utIsTxhGrzg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by GVXPR04MB10327.eurprd04.prod.outlook.com (2603:10a6:150:1e2::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 09:28:37 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 09:28:37 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 2/4] thermal: add SCMI sensor thermal zone support
Date: Tue,  1 Dec 2026 17:33:35 +0800
Message-Id: <20261201093337.2218928-2-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201093337.2218928-1-ye.li@oss.nxp.com>
References: <20261201093337.2218928-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0022.apcprd02.prod.outlook.com
 (2603:1096:4:195::23) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|GVXPR04MB10327:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a0ee76c-c318-45dd-9bae-08df4f8d7a74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|19092799006|1800799024|376014|366016|22082099003|18002099003|3023799007|56012099006|11063799006|261022105027099003|261022115727099003|261022075727099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: qJbOhrQYEl5fiWaDElgqT5FqIkF/VUDxp2Casl3FynCaTTL7MjxRcFUD/d/qVxOWqAWsuKTIwpXwpSP+JamfNpBFw7Ijs4f+Mtf2S2SlTbK7EtjOTleh1M8LHyuoqk/8CCRlDm0IFKk6SAU8KdS7Jr2S+Xue1Q4fV+IYpGSa7bKKx+7KmR3dFUIGg9s0XPvSdnroBWJbUALuJWoievCLIvZTDCaxToHbYj8Hymzto8OyYnSjAFS54cFwtqwf7EqimSO/sxxvpZ4GNoihBKxzKCxYgF52kKN9oSLMEvK3ZoCMIYA2FwkJGkU7Lx9ecAg8NpYprze7975zHbtl7TEQDo1KC8R0WVjDPqDoEYHp9Oh6q1pQ9Jt1uaSPmqVFHNCj/VNoZt87Fqvy6MxQWh/MChATMElLDj0wAxSfWyUQyVRnL6ho06a8moRA1l/xojxylacXkpz3GAEndNQ6En5oh/0Legd+dycD+z2ykBq6cKyi2h7XyGykA125LA4PyadTiT1uQQPUGbZ4KurqGh3e7Wx6uGCd0jYPk2j2nqfu+0g6SK+lWm41jRW/u+yN6wxfjEz8V17JBGtM32dHfTDoSXaeU6FJqVy1jGz4RPvbholxsm2wMABU51YwBn6nxk2+GflusBVyjl0kE6BnB1Q6CHmJBThas9w1qEwoq06OQx0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM0PR04MB5121.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(19092799006)(1800799024)(376014)(366016)(22082099003)(18002099003)(3023799007)(56012099006)(11063799006)(261022105027099003)(261022115727099003)(261022075727099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+VmLuI9LdiUELh+0z3KJEYzQXaGJuKo5kzmG2czexbG5uRumCD2IvspzDZOf?=
 =?us-ascii?Q?ixTAufQtFfQDrIN4pA7t4DCL7rmcjiXu7uLNuBeqNIYven96dJ/cQXxO9pVc?=
 =?us-ascii?Q?jbzerPolvZSuiN2hg3PvQx6OOQWF3rRqAi7v0DbFSm5oUSd8QRKrV9HcsrmL?=
 =?us-ascii?Q?h7ah+pnx3fCEHxRscccE8yCo74HEj5TRr50jfP9MWd56c0sP1gbmUlN5I/wo?=
 =?us-ascii?Q?AFev6eMscL7EsxOGae1uG6M1EF+FtAxPEyRGRFSM+SSYLsAUWyIQe+ib7HEl?=
 =?us-ascii?Q?N4ke6KVhwB6PKCAeelZOS3ggWhKJ/cX0d5v9rAklja/sIZOavLkLRhkIoi7m?=
 =?us-ascii?Q?3tJdBhcDSLfLlXQdooEh/lN7yj0+rt6tVS+9F56Dmitxt1js38sAK50iW+/J?=
 =?us-ascii?Q?IM0pYhmBHLp4Nl5Dj3HjFHyINqENWTudV73loV/xy/95R2xoyiTZRH1Qh3U3?=
 =?us-ascii?Q?QbAxL7g5snhBeqAXK2+sywkst8BKckDCUHFQ9yj/+FLssSembG14V2X4isTg?=
 =?us-ascii?Q?CAOy8MsVu2liW6wHMcuqHIXMM9W1pFJDZRUc1mCdHSySpm14h8VUu2ktWi/N?=
 =?us-ascii?Q?DIuR6HXB8LA3GkFymRpF3XG5O1IgqIw5pw0zPzJYyuDIg+O/FAde2Swom4iX?=
 =?us-ascii?Q?o2Qkpiacu2Bw2ZpTd40y1jf71eKdkZ6bUNd9H+snWXLvtcREWTZAY6mwfHuy?=
 =?us-ascii?Q?UP1T9vfat1JqehvhdNzVJagPCBgPsG5sl/LXP+B9jbCOpu7HIPiU3SgUayOT?=
 =?us-ascii?Q?aXHHiMlk4l1a/kr5tSKcTNnczSELTJnwn+K1DdL3Hm8W9++NOqqI0tvSes5z?=
 =?us-ascii?Q?lagJGrwkryXtCSkOaMWwFDhaFja1ez39F7FbX20htiG6afocfCRTNNd8ynuW?=
 =?us-ascii?Q?TQGxZ0d9YD5WGA6nNXVOivmb22eVq5wk41eKfWR472hZccUNq546h4fvpnsu?=
 =?us-ascii?Q?VxLNJx2SX/7bfQtdAzV97JVbs4SQ/dJ3WEfDHYazFNAWc60BGlbOAwjF/XyS?=
 =?us-ascii?Q?HnMNUSW8T7s3SB5npB2FRBlyEiC9HBMAoUSYisdTqZ8AYMsd3Vd0o47zbpQA?=
 =?us-ascii?Q?q5wN6kKeLsdvUn59ZFJmxJjmVYk+TBM1nwXAWCCagi/Vf25gexacpdZIH4MY?=
 =?us-ascii?Q?LkoUJxlFvJKiLeOpq6mUlCGwMbAzyXHPcRAd7TFD+5r7mMyBa0+gZXH3x25Z?=
 =?us-ascii?Q?Qz0A5M69X8FWSMq8R/e85DYk3aYUWUaApjEzBhDCy8V3JWG9WGQMzgP8X137?=
 =?us-ascii?Q?0emq5Gc7MZ9EGo7KVRbusrT43Gjqh9fNo9EuoXjKgD+2U534/vyy/7cVjfh2?=
 =?us-ascii?Q?Af9B5rhCsM6tWdd7xKz+q2l4AQ6gi3XfkGEpwn31UkMsSZBTS6eXSnaKZMuo?=
 =?us-ascii?Q?/rgqU8DhVEBavqIm62komeGtmykMB8aGugyFfdoA3ijzAkSiO0g19wNisB0q?=
 =?us-ascii?Q?4vWHMffiyM3gm4+56zRQUT5U9kVJZSlKQ0+SIU0+FgRk4LfAAjEXWhU1/p7J?=
 =?us-ascii?Q?gdCBW5EiAhBM6NBIPuy3oxZrIJHJpU8SyVbXZMZ5WV2evrAeM/dFuZSkO7ub?=
 =?us-ascii?Q?VHekX2WVrSCY3jHrIHAJxK+ftgoiNIY6fy9dm8J/wWGy93AClZuRt3+wprPh?=
 =?us-ascii?Q?bbJpqG3XglvjVZSnALFpuKqUKKXXQNf0I5NokUaE9QJ2w05lY6HsUyroS4kK?=
 =?us-ascii?Q?+t59LH1jaMpyHf4LLJcViaEhVAFDV/maFy6Nzlbz4H9xztH/mk9EyxNcFTXN?=
 =?us-ascii?Q?3l4iUS4/1f9UrdNjOkZ7o4eCegW5LVM=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a0ee76c-c318-45dd-9bae-08df4f8d7a74
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:28:37.5806 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VNfTX0Ym53JOmXwBShj1T6K6mgDcxBspYRzpncUNYAEejGUF16JSCT9e3Zevi2o4z3izjvT8nQTEfaJE+8JTxrrnk40KdRiiKtj1pW530ME=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB10327
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ye Li <ye.li@nxp.com>

Add a thermal driver for DT thermal zones backed by SCMI sensors.
Use thermal-sensors references to select each zone's sensor ID,
and require a scalar Celsius sensor.

Enable the selected sensor and convert readings to millidegrees
Celsius with overflow checking. Support pre-relocation binding
without issuing SCMI commands during device binding.

Assisted-by: Github-Copilot:gpt-6.1-sol
Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/firmware/scmi/sensor.c |  11 ++
 drivers/thermal/Kconfig        |  12 +++
 drivers/thermal/Makefile       |   1 +
 drivers/thermal/scmi_thermal.c | 185 +++++++++++++++++++++++++++++++++
 4 files changed, 209 insertions(+)
 create mode 100644 drivers/thermal/scmi_thermal.c

diff --git a/drivers/firmware/scmi/sensor.c b/drivers/firmware/scmi/sensor.c
index 4d22287d15e..03fe3189742 100644
--- a/drivers/firmware/scmi/sensor.c
+++ b/drivers/firmware/scmi/sensor.c
@@ -8,6 +8,7 @@
 #include <scmi_agent-uclass.h>
 #include <scmi_sensor.h>
 #include <asm/unaligned.h>
+#include <dm/lists.h>
 #include <linux/errno.h>
 
 /*
@@ -296,6 +297,15 @@ int scmi_sensor_enable(struct udevice *dev, u32 id)
 	return scmi_sensor_config_set(dev, id, config);
 }
 
+static int scmi_sensor_bind(struct udevice *dev)
+{
+	if (IS_ENABLED(CONFIG_SCMI_THERMAL))
+		device_bind_driver(dev, "scmi_thermal_zones",
+				   "scmi_thermal_zones", NULL);
+
+	return 0;
+}
+
 static int scmi_sensor_probe(struct udevice *dev)
 {
 	struct scmi_sensor_priv *priv = dev_get_priv(dev);
@@ -322,6 +332,7 @@ static int scmi_sensor_probe(struct udevice *dev)
 U_BOOT_DRIVER(scmi_sensor) = {
 	.name = "scmi_sensor",
 	.id = UCLASS_NOP,
+	.bind = scmi_sensor_bind,
 	.probe = scmi_sensor_probe,
 	.flags = DM_FLAG_PRE_RELOC,
 	.priv_auto = sizeof(struct scmi_sensor_priv),
diff --git a/drivers/thermal/Kconfig b/drivers/thermal/Kconfig
index 3b7e807a024..54301eea6d0 100644
--- a/drivers/thermal/Kconfig
+++ b/drivers/thermal/Kconfig
@@ -8,6 +8,18 @@ config DM_THERMAL
 
 if DM_THERMAL
 
+config SCMI_THERMAL
+	bool "Thermal adapter for SCMI sensors"
+	depends on SCMI_FIRMWARE
+	select SCMI_SENSOR
+	help
+	  Bind enabled /thermal-zones nodes directly under their SCMI sensor
+	  protocol device. The provider needs #thermal-sensor-cells = <1>, and
+	  each zone must reference one SCMI sensor ID in thermal-sensors.
+	  At probe time, discover that ID, require a scalar Celsius sensor and
+	  enable it. Readings are in millidegrees Celsius. Missing zones create
+	  no thermal devices; other sensor types remain usable through SCMI.
+
 config IMX_THERMAL
 	bool "Temperature sensor driver for Freescale i.MX SoCs"
 	depends on MX6 || MX7
diff --git a/drivers/thermal/Makefile b/drivers/thermal/Makefile
index 475026a5ab2..530e7d1a1cb 100644
--- a/drivers/thermal/Makefile
+++ b/drivers/thermal/Makefile
@@ -4,6 +4,7 @@
 # Author: Nitin Garg <nitin.garg@freescale.com>
 
 obj-$(CONFIG_DM_THERMAL) += thermal-uclass.o
+obj-$(CONFIG_SCMI_THERMAL) += scmi_thermal.o
 obj-$(CONFIG_IMX_SCU_THERMAL) += imx_scu_thermal.o
 obj-$(CONFIG_IMX_THERMAL) += imx_thermal.o
 obj-$(CONFIG_IMX_TMU) += imx_tmu.o
diff --git a/drivers/thermal/scmi_thermal.c b/drivers/thermal/scmi_thermal.c
new file mode 100644
index 00000000000..b5b6b810098
--- /dev/null
+++ b/drivers/thermal/scmi_thermal.c
@@ -0,0 +1,185 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright 2026 NXP
+ */
+
+#include <dm.h>
+#include <limits.h>
+#include <dm/device-internal.h>
+#include <dm/device_compat.h>
+#include <dm/read.h>
+#include <thermal.h>
+#include <scmi_sensor.h>
+#include <linux/errno.h>
+#include <linux/math64.h>
+
+struct scmi_thermal_plat {
+	u32 id;
+};
+
+struct scmi_thermal_priv {
+	struct scmi_sensor_info sensor;
+	bool found;
+};
+
+static int scmi_thermal_sensor_id(ofnode zone, ofnode provider, u32 *id)
+{
+	struct ofnode_phandle_args args;
+	int len, ret;
+
+	/* Exactly one phandle and one ID; reject partial trailing cells too. */
+	if (!ofnode_get_property(zone, "thermal-sensors", &len))
+		return -ENOENT;
+	if (len != 2 * sizeof(u32))
+		return -EINVAL;
+
+	ret = ofnode_parse_phandle_with_args(zone, "thermal-sensors",
+					     "#thermal-sensor-cells", 0, 0, &args);
+	if (ret)
+		return ret;
+	if (!ofnode_equal(args.node, provider) || args.args_count != 1)
+		return -EINVAL;
+	*id = args.args[0];
+
+	return 0;
+}
+
+static int scmi_thermal_of_to_plat(struct udevice *dev)
+{
+	struct scmi_thermal_plat *plat = dev_get_plat(dev);
+
+	return scmi_thermal_sensor_id(dev_ofnode(dev), dev_ofnode(dev->parent),
+				      &plat->id);
+}
+
+/* Convert using unsigned magnitude, including S64_MIN. This avoids signed
+ * overflow and gives truncation toward zero for negative division.
+ */
+static int scmi_thermal_convert(s64 value, int exponent, int *temp)
+{
+	bool negative = value < 0;
+	u64 magnitude = negative ? 0ULL - (u64)value : (u64)value;
+	u64 limit = negative ? (u64)INT_MAX + 1 : INT_MAX;
+	u64 divisor = 1;
+	int scale;
+
+	if (!temp || exponent < -16 || exponent > 15)
+		return -EINVAL;
+	scale = exponent + 3;
+	if (scale >= 0) {
+		while (scale--) {
+			if (magnitude > div64_u64(limit, 10))
+				return -ERANGE;
+			magnitude *= 10;
+		}
+	} else {
+		while (scale++)
+			divisor *= 10;
+		magnitude = div64_u64(magnitude, divisor);
+	}
+	if (magnitude > limit)
+		return -ERANGE;
+	if (negative && magnitude == (u64)INT_MAX + 1)
+		*temp = INT_MIN;
+	else
+		*temp = negative ? -(int)magnitude : (int)magnitude;
+
+	return 0;
+}
+
+static int scmi_thermal_get_temp(struct udevice *dev, int *temp)
+{
+	struct scmi_thermal_priv *priv = dev_get_priv(dev);
+	s64 value;
+	int ret;
+
+	if (!temp)
+		return -EINVAL;
+	ret = scmi_sensor_read(dev->parent, &priv->sensor, &value);
+	if (ret)
+		return ret;
+
+	return scmi_thermal_convert(value, priv->sensor.exponent, temp);
+}
+
+static int scmi_thermal_find(const struct scmi_sensor_info *info, void *ctx)
+{
+	struct scmi_thermal_priv *priv = ctx;
+
+	if (info->id != priv->sensor.id)
+		return 0;
+	if (info->has_axes || info->type != SCMI_SENSOR_TYPE_CELSIUS)
+		return -ENODEV;
+	priv->sensor = *info;
+	priv->found = true;
+
+	return 1;
+}
+
+static int scmi_thermal_probe(struct udevice *dev)
+{
+	struct scmi_thermal_plat *plat = dev_get_plat(dev);
+	struct scmi_thermal_priv *priv = dev_get_priv(dev);
+	int ret;
+
+	priv->sensor.id = plat->id;
+	priv->found = false;
+	ret = scmi_sensor_discover(dev->parent, scmi_thermal_find, priv);
+	if (ret)
+		return ret;
+	if (!priv->found)
+		return -ENODEV;
+
+	return scmi_sensor_enable(dev->parent, priv->sensor.id);
+}
+
+static const struct dm_thermal_ops scmi_thermal_ops = {
+	.get_temp = scmi_thermal_get_temp,
+};
+
+U_BOOT_DRIVER(scmi_thermal) = {
+	.name = "scmi_thermal",
+	.id = UCLASS_THERMAL,
+	.ops = &scmi_thermal_ops,
+	.probe = scmi_thermal_probe,
+	.of_to_plat = scmi_thermal_of_to_plat,
+	.flags = DM_FLAG_PRE_RELOC,
+	.plat_auto = sizeof(struct scmi_thermal_plat),
+	.priv_auto = sizeof(struct scmi_thermal_priv),
+};
+
+static int scmi_thermal_zones_bind(struct udevice *dev)
+{
+	ofnode provider = dev_ofnode(dev->parent);
+	ofnode zones = ofnode_path("/thermal-zones");
+	ofnode zone;
+	int ret;
+
+	if (!ofnode_valid(zones) || !ofnode_is_enabled(zones))
+		return 0;
+	ofnode_for_each_subnode(zone, zones) {
+		if (!ofnode_is_enabled(zone))
+			continue;
+		/* Ignore zones belonging to another thermal provider. */
+		if (!ofnode_equal(ofnode_parse_phandle(zone, "thermal-sensors", 0),
+				  provider))
+			continue;
+		ret = device_bind_with_driver_data(dev->parent,
+						   DM_DRIVER_GET(scmi_thermal),
+						   ofnode_get_name(zone), 0, zone,
+						   NULL);
+		/* Keep the protocol and other zones usable if one bind fails. */
+		if (ret)
+			dev_err(dev, "Error binding thermal zone %s: %d\n",
+				ofnode_get_name(zone), ret);
+	}
+
+	return 0;
+}
+
+U_BOOT_DRIVER(scmi_thermal_zones) = {
+	.name = "scmi_thermal_zones",
+	.id = UCLASS_NOP,
+	.bind = scmi_thermal_zones_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
-- 
2.50.1

