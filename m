Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42BFC606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NSCqqnAJ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=yABqNmtx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CC2340C4E;
	Fri, 18 Dec 2026 11:46:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8xgy_UtXzn6a; Fri, 18 Dec 2026 11:46:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5CE1D40C56
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797594387;
	b=YyySYy9PNH72Zk2z8S+8A61G18a8uJYy8fEt6oV9wgd0WGF9abigoiuM6/CWpuPIIniI
	 2CGM43bDxcGz0iwtJKO9musX6DK5DpkdTB3uDl8QP12wBC6N04TuDsE5LyTppWUYaUz8A
	 vJvJggOUEZayZ879QrJNOz8LIRU5p2sMECkPuvSBPYU0FUIfOIBzkP0RuiRY+JkHxyUVE
	 kiNx7arbjbuLzfcevZ3o14nuHDkCqTDRH+Wr2Xg491e4f/VJSoFaWNoL3YBqksh8DW2KV
	 gGubXQMVxijvoAokf5yHQD31UUSOC1OlW/SEIEb1KJj8obpMYycQw3pJbfZwuG2czcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594387;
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
	bh=XJKqgjB0F4sJWvaUm37LxS1/YoUjGZZv45E86uy94Wk=;
	b=XLh/jRfVJvnwpZ2QI5PJDSUKp8Gexm7ne+vCDtU7S1lMz0HOZNDef6NVU5/g3oBqtBo4
	 YE7snMRJoFPxHeqieDJljUBk86ozyRAaslWYqc/G4ZdaHrqzr3tXQxgbAs45Wh+xNisYw
	 UBB47/F8nHt0/UtgxZZPdtxVaISMuPkK/3towKb2fLD72aDQGaZ4uIf4x/I6B0uEIzRHv
	 NKwYsz9kQP9kQ724LQEISPXPJEGSq9ZFzhKszuhedIIS9EkgT9YAZI5SrdUrjFHpABzm5
	 OexIi7OP0OA4zRjHzuHGcgadA46I+H1zA8/MLjeZIgxh1eWuPEjHA5m8xNTjVpnK7sg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=yABqNmtx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797594387;
	bh=XJKqgjB0F4sJWvaUm37LxS1/YoUjGZZv45E86uy94Wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NSCqqnAJ7rLe2glUji9z6JO6fFEuC8piK8jf7izAc5s55eR5KYVxY+Y7B0wetTeMK
	 w95rVoZ9EmXVy6b2gu82tAvACEot4yPdiRuRL2KHs8AV/VWaKPJIJMU0lGDZ5CGBGq
	 rk/Dw6KmeATBKQpmVn9ebqgYEICapwVn+vk4sB8z/L06C1wdQFHfOytY0KllkFq1O9
	 Zu2om446Ovu3eta+QzUkHkjBo1JaVxtzVj1ZvVj46CLrTL36Dl5Uwr2pnKtsmr/vwP
	 GKEv8UENUJ5LeTNwe/C1w+uSgeeQrsUka+W99aXXPFqf5cgmEbeTn7U5YcCA+fvmC5
	 dwZzWG91VGi8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CE1D40C56;
	Fri, 18 Dec 2026 11:46:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CCE32B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E6A0340C56
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xQX49p-jZcGK for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:46:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0545140C4D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=yABqNmtx
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0545140C4D
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XJKqgjB0F4sJWvaUm37LxS1/YoUjGZZv45E86uy94Wk=;
 b=yABqNmtxN74i+WNFFUbBSTQx9MyrbQSJg+uoZEIeEOOxn0uPC3a/Refp/Tu0/YrEiM4IJJuSIE83gEXfjSqFbUsT/quFjjJJ9vJwO4awgAy3unH6L+bkJEx7yugo/pUpX3rZM5qghODTFYTgJbFkC1LhcLy6jvpOwpTSBF1jBm/66FoRdDUtuVrXT9DCbjBUJ2/APpLRhODR1oj/ihAPuW04RH0eczmpHrtJY/4T27g9dm1Z7JTrYQ/gwDrMvEESf3IGD1+a52+G4IDrmiEPAqnmDGeBosbMWb5g59kXMKdZGnbBa42MxsZq16ARWMMKbYVwBFGSW4T5yDXiGIz7uQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by PA1PR04MB11334.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:46:18 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:46:18 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 3/7] spi: nxp_xspi: invalidate AHB RX buffer after flash
 modification
Date: Fri, 18 Dec 2026 19:51:03 +0800
Message-Id: <20261218115107.3519034-3-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218115107.3519034-1-ye.li@oss.nxp.com>
References: <20261218115107.3519034-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR04CA0205.apcprd04.prod.outlook.com
 (2603:1096:4:187::6) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|PA1PR04MB11334:EE_
X-MS-PublicTrafficType: Email
client-request-id: ccca25df-959d-4871-8f41-da3093688acc
request-id: 6a2b6dc6-9726-46d1-9a26-08df5cfc8759
X-MS-Office365-Filtering-Correlation-Id: 6a2b6dc6-9726-46d1-9a26-08df5cfc8759
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: bDTxBqG5jvJxy6H6Zglj34RqoidYas1gYq/5ARsxAISMB4dmpZ9cGSfysCl3wQhjGRdKeuiFPFduNmyMYk9q5nYHPwYIINEfrQcbwKVziG+0XAz4i2VqGXdBh+PYIhqOJDWwLlyxkaD6e1IduvnVX9svU4dFikKLaeKSsDC0iptN6yTRE38oH6lS22Jm1OHMavzVlBDfYNVy8Nl8ka3yjqOWGrr+qHuh3Tck7rRt4NVSlD9DPEsdejgErtcdgbS4AX2Mnu0loqfHoVTLX1RPeE42Mu5fmGWau47vDsp29KHshSACu2pdoeR8Ivi6pwb2gnrI9BY7TMXqI8z3fElLCPqwH+E0qS/pe2nr/nvakYFbzb+YWp02VaFgERrDVK+XB5c+vdvf2/k4FFHQr4ssE66AcUEelCpb6NQbZX8r58EajFW8L1Uthy9kC0o9xUXoYm1E7tP/gaf0yS/Mng4qPjUzeXpFDbsjNooXjepraDWOAUimjVh9DDIhTT9iSYI3wOu90J7YmlGQ209UHV0bZjgDNxbUKqcV/HbPc7CrvufOMnO5/83J9aBpbAYpWbGuCJaoSwDph8GQLDJLoxebid6zXts7TVe7tT2LiHqTAtgMrgAYPldr7idBqfN7aj8+rSb5OlUcR3rgQScEP5U3KEoCrYU2RF+qKGen5kqeMI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qaMDEG/v+sFhp2us1lULaJ01al4CslxsmKqjrmgf7S0tjDCXe43k0ySSwkTs?=
 =?us-ascii?Q?zseCxGJcIv24dRndoG7jl/AM2R7xvZpTjXmvMBrm30D1vIiqzc4O925asZ+0?=
 =?us-ascii?Q?g/dFqDuiwc3lWTv8rqD0QttQDbP30OD/2ikwJntOD2Mrad0F0TzycMhfps+D?=
 =?us-ascii?Q?Gr5cWh54UE9HQY3FgJlZ47BPtU5Mb/+4Ps9KaeXm0iznd1501/jbTdsof3I/?=
 =?us-ascii?Q?ugDHr64ucQnBW2QiAixI/wA2fQdKeyjMctWpKWV5lXIU3pkDdxI/JcgCwg7h?=
 =?us-ascii?Q?cqo5RIs55xqONvRhnzuz9vjj5hddYKFYoLWvSJtmzVrFX5GBt2LXHP1UfcWi?=
 =?us-ascii?Q?o0Dep/9fMMvrfBZKfiw+GMQQfbfCrx9YeUHfJCmjkvjby9rGxzpiz/YlhKaq?=
 =?us-ascii?Q?CzhyhC6ST1i5Hx7Ytjh4mSMGzzbDYX78k0i+XHIZTYmvf7ewq6CkD1aWG/AY?=
 =?us-ascii?Q?ux//gVRqx3D1W0lIkDISLShzhgyZtJwZRy8+uYCfjZvkE28bzp85nYz/suYg?=
 =?us-ascii?Q?IBYEyF3kXRugMUdPM+zdETbSCWNoEpp/zPYiz1nx5XXHpplARf5ViaUC4eE/?=
 =?us-ascii?Q?ZrkZkRGBsVdITp3XbGEYmNUuqnIN7zAapdEIxdp1L696CCv7tV1sr4k3lBqG?=
 =?us-ascii?Q?zPBxtgBdDp7JobQ1dICSXVuLaeYEdhN3rIgJr56HMDM7a0gIpfPwjkj38OVi?=
 =?us-ascii?Q?sbS73R+3ak93rW1IinkfU/62ltSun53Vlu61liFEfmBuf3Mm/9mm/NNOoFkf?=
 =?us-ascii?Q?loHVLHQm59csL9uTU7B0PbgScfrn4hvlZRpnQitsBQH/MEvPlH5ZSsvuml6F?=
 =?us-ascii?Q?3r5BGyFlC8sD7XpF9/Ggouhqd1rk4KDf6zX8OoyG9q9xZiqB6xZiS/5Gy57g?=
 =?us-ascii?Q?yOx5uZT1eH9tkLMIlh2EnSnuPdFXgTWq6Kh5xM4QPzUhZcz2ujKNVmpIWqFw?=
 =?us-ascii?Q?z3Qi8TgnRUZiLXNGbC8rqLiOP41eCHB/i+0Fo4eAFI+3BGATjJPqAix1kLsU?=
 =?us-ascii?Q?ENXnwH8mZySEqWr2yG9/Xp/bPwXaWmYCw/w5hd/wALl3CoT0zuKsDKa8VKiU?=
 =?us-ascii?Q?TH4c7MzPZvgFOdSXP9a2S+pzIxJDPUtiQDTU0zx+oWipcpkADG5oDzidC86M?=
 =?us-ascii?Q?oNxdxHsPm7/qe/iQf1EhO/MV2PMFQhgmT5nVpy3FA7yZuNzXa2KeGul1cOxI?=
 =?us-ascii?Q?z83cIy8NeMZwKlGjaYRY1XoEm39BZTgzKN1o+SeYH7fDjP7DLcfKrJ7qAWrx?=
 =?us-ascii?Q?0Uvdb/tkUeHkuW7+VEyXH1mzvYK/0WWPdXhxd1sN+XMAGu57bmciffsBx4ed?=
 =?us-ascii?Q?RdF2/cfCTYjw9qsaRCzWoklQHok6QDg+LgEKmRkuJWMAwrfoU7bUc0xSN9IT?=
 =?us-ascii?Q?0822wlyc+fr651ItDHRltxAJNLNAOqABnsS0wLxCFaif6rBxhNnPl6WB1X/4?=
 =?us-ascii?Q?+kn6nb9QzlHl3ite6FU0jpq3JFzs92Qe7F/7fDlVoGo/Rk0iW3gfqonl1BVg?=
 =?us-ascii?Q?G1phYxEziZ5UzEdx6OXBi2aNHCmZsvoObRLUehT6JogRtoS3um60qoJy1ant?=
 =?us-ascii?Q?xGN46M+2yNy1N6AADLM/O4PnDFfHEYBzWNYcl3NI/H7eTwajA3T7zXKdPoTs?=
 =?us-ascii?Q?Q/MUm8M5mCdHqGjuwRtNe8pYeUFprFU12os53Ba1cuedtABRhtAEVUW8nBg8?=
 =?us-ascii?Q?YlNcIoAgkiJDoGGRi50b0RPM9Zn41ZAc2chiCDGIp8AcAqpvoNMyjyAXOCQp?=
 =?us-ascii?Q?+Tx0x5gLzClJsfAjVRx1mx7Kq8+FMOQ=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a2b6dc6-9726-46d1-9a26-08df5cfc8759
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:46:18.5379 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4gTF57YtLZgS1Uq5/lCQoT3i+GR31a9BCIc8dY7HmHeulZBPdnxwDuEnqFeWm31EevB1VlSoQyhJtvruzryhjrq5r3TmKACvPQrQGZfwPZ4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB11334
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
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alice Guo <alice.guo@nxp.com>

The AHB RX buffer may cache old content of the flash. If the flash is
modified via an IP command write, an AHB write, or an erase, the
corresponding buffer must be invalidated; otherwise a subsequent AHB
read may return stale data.

On EENV0, prevent stale data by:
 - Issuing a Software Reset for the AHB Domain.
 - Issuing a Software Reset for the Serial Flash Memory Domain.
 - Setting BFGENCR[WR_FLUSH_EN].

Signed-off-by: Alice Guo <alice.guo@nxp.com>
Signed-off-by: Ye Li <ye.li@nxp.com>
---
 drivers/spi/nxp_xspi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/spi/nxp_xspi.c b/drivers/spi/nxp_xspi.c
index 51547b099a8..a7d761b00ae 100644
--- a/drivers/spi/nxp_xspi.c
+++ b/drivers/spi/nxp_xspi.c
@@ -708,6 +708,9 @@ static int nxp_xspi_exec_op(struct spi_slave *slave,
 			print_buffer(0, op->data.buf.out, 1, op->data.nbytes, 16);
 #endif
 
+	if (x->config.env == 0)
+		xspi_swreset(x);
+
 	return err;
 }
 
@@ -792,6 +795,7 @@ static int nxp_xspi_config_ahb_buffers(struct nxp_xspi *x)
 
 	/* Program the Sequence ID for read/write operation. */
 	reg = XSPI_BFGENCR_SEQID_WR_EN_MASK | XSPI_BFGENCR_SEQID(CMD_LUT_FOR_AHB_CMD);
+	reg |= XSPI_BFGENCR_WR_FLUSH_EN_MASK;
 	xspi_writel_offset(x, 0, reg, BFGENCR);
 
 	/* AHB access towards flash is broken if this AHB alignment boundary is crossed */
-- 
2.34.1

