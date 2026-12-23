Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1B6606A334
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 08:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hI0wuxbS;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iUpUVR3y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24FBA40AF0;
	Wed, 23 Dec 2026 08:21:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qHuPrEC0Cw7E; Wed, 23 Dec 2026 08:21:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CDF1540AD3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798014098;
	b=TE+2EXZmj9lgbWj3/4bgq6YPL7Lx8IErIsExxZXZPz1ZMgcDHMoB0AeVK8mlKbp5H1qw
	 3mpZneqJiESlWi9zrfbsh0aL91p+y7YH86W5yVv3p6Hm0i0dSn+zll5f4fD2HNJ58z02F
	 e+RueA1zXEBOOMPzv6wE2h801x8eKPZs7OjWTCewx3JttSodHGZEO5+TJ4lXxqhx/PecY
	 AALsA7wdD/ggeSa6i9TMlPbTMHLzaBVLE61tW90f65h42R6+iPf7jROgjEOR87zrPmvP8
	 8Etx2B9higUVOJ/ao81zMgGykUy9bf2z8o8CxA0AWuwOefV0K/lhbWo6ac1GruU5o5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798014098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=NRN0U00Kln8+1KGEFA2s6I9P0dL6dYRKCAIKnUxpUwE=;
	b=pNwCEatQjTWYZAO8aWUH4eapviEW2OchdqubbywH4n04hRahWbK8VrGrwGvULcBF2vFo
	 2a56oyb/bl3hp5Q237N0h/ssFgfCA1MCZaTgT01Movoa3cBpmlh8Fcs+hXj0365hI+n68
	 NAPFTuTKJzLtGj3nLQnjjSODQ8WmplFaircJ4SV75MGgWsLZXbKDV5qN2H7Z9+OOnW0fl
	 02hqxIOT4+QcCjVDpi9lvxN88UAkDLkIJr6rF+xGyopxcnVrzvfV07ihbJtNWpl4l8Xsq
	 1GR8sD+3Zf2S/jh2BabPGmEmxHUxChDxo8Z8+CQU9BCnLrXv6/LFAia5On1dpzIqffg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iUpUVR3y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798014097;
	bh=NRN0U00Kln8+1KGEFA2s6I9P0dL6dYRKCAIKnUxpUwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hI0wuxbS0PgNNIFi9/WrG1KasfQ0L3tCLyZUt3xnFtdpEreUTJEByhURRl7rPjcuq
	 uQ/67Jlag0yBGMA/ZFryzp/MHYa7gOKQJJy4f+DvP61FM1o5bDdrqwIVhJ7lWkJ4QN
	 3qOy2BUjOEytEO2AWBjt3s1t85jwQffixC6h2hbQb54w2S1V/rnmyTaZzcyMRmj5SW
	 mhll+eeK3Frs4LJe36LgWrmRKNsXX2ZJYz0LMg8KBPzl/5UvfYAW2qhF5swwnBGjG6
	 uKw0DUIieQmigKyzHUZ6yKZfUDRuvFOQ7NsKHkcOJgvCP/c39XxcMO7bG5mOF3w82A
	 p3+hJKoalNEBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CDF1540AD3;
	Wed, 23 Dec 2026 08:21:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A57426C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:21:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8A62240AD3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:21:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nLxM2BS1z8kn for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 08:21:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 094F840AD0
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=iUpUVR3y
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 094F840AD0
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 08:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NRN0U00Kln8+1KGEFA2s6I9P0dL6dYRKCAIKnUxpUwE=;
 b=iUpUVR3ym4rqftl1WbXPocGXHqYyhoHc+Kqm21T8AP15tZlWFKPeqOBD3FtGjT9/NDjp7fzbABKwp3tM5jpNyjswAR31RK528NxgMupoA2W7qUSWiYQLwnVtB9cdq5oGWN6swwmPu1zdinT0bR+2ivS959dtaUh5rVeupC36LflA+rkuLNquohzxmLW7GbrH4qPRMty/OV9/qgGEoDw1PiJNJjh5iY4kXWWwVLrYIfFfvb/Jh2a1DSls/LKF3gjypwD/m9oBG1ZonkfGnPRIrNAkORc3nkWyqdFYZ8EBkUzaYgYp4LFAN3L9CPLXEXTkDms8X/bVUUKTdaJww4MW3A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM9PR04MB8937.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 08:21:29 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 08:21:29 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Matheus Barbosa <code@matheusmbar.com>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, linux-bsp@toradex.com,
 u-boot@lists.u-boot-project.org,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 Leonardo Costa <leonardo.costa@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Matheus Barbosa <matheus.barbosa@toradex.com>,
 Antoine Gouby <antoine.gouby@toradex.com>, Joseph Guo <qijian.guo@nxp.com>,
 Alice Guo <alice.guo@nxp.com>, Johan Jonker <jbx6244@gmail.com>,
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
 Franz Schnyder <franz.schnyder@toradex.com>,
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, Ye Li <ye.li@nxp.com>,
 Joy Zou <joy.zou@nxp.com>
Subject: Re: [PATCH] board: toradex: add initial support for OSM iMX91
Date: Wed, 23 Dec 2026 16:17:27 +0800
Message-ID: <20261223081729.2061832-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261221-add-osm-imx91-b-v1-1-07f58c3713c4@toradex.com>
References: 
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0032.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::23) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM9PR04MB8937:EE_
X-MS-PublicTrafficType: Email
client-request-id: 45d88530-3492-41a8-b960-fa1452babd98
request-id: 73803df0-25ee-47ab-4d81-08df60cdbedf
X-MS-Office365-Filtering-Correlation-Id: 73803df0-25ee-47ab-4d81-08df60cdbedf
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|23010399003|19092799006|1800799024|366016|56012099006|11063799006|13003099007|22082099003|18002099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: XjnQ350Rg6pQtzMIfnrJQpBZ4xlTNmFTvN+00Gve678K/ID171j8uD/RRLhOWgLZWbXo0nLYOZtTB1nzDQKa9e2UgdP7p9F+RtRlG4cuB5BI91VXb+aYOpYwbCkbYf8yuLV2AGbczurJutwwk8rQ8VDguo5eLnRIaCC7mR1yNkDm0LyK1djCIdN2CoF2sUZCuj674vdyUTQCIaRGTk7soz/jLoNrUH3kxgK6HJykjcpdxy3po+sgIUamtPXkQZ3f/x+sGl24RW4yiUPVOxqpF2pMcZUDyKxdlTV4+diUju2z/zx1c0BHKBJqw5gmd3HI8AgAX3n9J9DeD0X9qikYdoQ8/X52ZDmSV/tWd9gXIsBcnWIQRJ8487UFccjNBzzFAqEX/u5ekfyLdVsDWFSS5aoxE93pTbrOkekzAvpRK7Y//KRpwSfE/RX+hxgPnHT2J2uj9y08ketu2De+9ufk+ch3YAlsr3KpP9e81eM0Fu/MmTT3Pi9N3tQ0Hw7puFCQRmB9n1/O4IIAUCDSnBU5o6PjgMC/hU0pgycSrIKCtw86K9OiTrb4kJWU72HGauifnqlIv+idVyOX86fNENWQhtR7d7EEwC0oVIT/xVAUd78=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(23010399003)(19092799006)(1800799024)(366016)(56012099006)(11063799006)(13003099007)(22082099003)(18002099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KmoiactpkdoH7nHupYXqRB6oJvfns4WvihnMH2sfBwIbJgfRIMymDcwmzd3g?=
 =?us-ascii?Q?xuw1X18RjdxtigyIdLF86DIgEwY5jUe6OGVgnHJ/thORzLd4cfisfLOBS7kO?=
 =?us-ascii?Q?HS1kFNcc3rUBMEqUahoal8z6+tSlBaosGyWH+fn/1xCs7CF7X+FJjweWtjBd?=
 =?us-ascii?Q?wW6g3Le4oOQvgcm1BFb/YfgB/YUF2DquwZo8VoTkZYE7kKm+jgtMVQz7t4yu?=
 =?us-ascii?Q?vvP+RCaeBzNKq1e3VnYFr8uowgujsur/DutRn2fAr4+i3X275VGi8hSYP01c?=
 =?us-ascii?Q?fVhU5mbihq1bbIDShU3xQ7drBinfu2rcq63OODbytL4kdKkzy94f4GFUBw94?=
 =?us-ascii?Q?t0s11RjgAUGwtpfQozyu4yjFA8HHsyGikWS22as5bz8Y/2X5mh0a24JdRFHX?=
 =?us-ascii?Q?DaZDbxNBtQrmTfUOZh6VrAESgYikxdiuTrZpyzrDipbX2N6tz0i/SikK+c7V?=
 =?us-ascii?Q?xvaJ3dCuZDJUPopaYseqv25LBEOIxXJoQT71faNVL6G1h6ac9LiWv908i7O9?=
 =?us-ascii?Q?BtfvPTQqtXIECMDl04tNwXwEEYu4nCiqOYChijRGfKEfvjGko4EjXD1hYdGT?=
 =?us-ascii?Q?vYlJ5qiHL0Gho1Vv89REaLB0sus8iTzBMnmg/AuoRBCxR5N5Zkj/IIa01Jvz?=
 =?us-ascii?Q?t7CA/PI+q0ti1c/lOacuNbmsDdzxeXbDBWtJzZhpC4QPrTjEnFOa3CZk1sVj?=
 =?us-ascii?Q?NtYgj5XGDwAwsulVM60got/FoGQKfV4CkjU8oDL52hDc+V7N2CZpvJoUuOny?=
 =?us-ascii?Q?BBnfbLQxIRlsr/Jc5j2AnvD8zxEADMCcCm6b0vwVvi4nBoEElo0HKgrFiAIf?=
 =?us-ascii?Q?4ot0ioZVfCiVhNsrwBUmsnq7BBr+uZGqABgwdMhK17SgAPeyh8xQtQLAZ9/D?=
 =?us-ascii?Q?cLTElFUr4qh8mcxeyC8SV7E9v4ko0AAVm8ZZ3w/qzMY+psAV6QKyj1VWZnTe?=
 =?us-ascii?Q?D7fvG0MWX6ab6a2M0j5zwwlotimoRHGe7lmn6pj82M3L3s5mlXf05sFkA7v4?=
 =?us-ascii?Q?xHD4iEsynOrzhj618WAzpjGRYfVrOrwje29Lt3Tkot3Ov/bOOghWIgJ+u8NB?=
 =?us-ascii?Q?z21YHNeU9rqHiIRGx85aAsZVv+nsaB3ZZsL3vbmpRuNPPKUjwvDCDXzuBRVq?=
 =?us-ascii?Q?Nxs3cf9ALDb367X83yOrE47UKmUkevSvIn1RUJiT56OKEIoK/oawsdoEA/9t?=
 =?us-ascii?Q?LpatYmUuQu6umocNZpM8LQl0SyrHBNCMm7vmIt8RynwqMTDZj6AE560RMNzh?=
 =?us-ascii?Q?8xJBiRLgQ6GGyvKDKS3ay7sIyqyZqj7OUhWYB+qCvKK5zb7tWaq5G23AZExu?=
 =?us-ascii?Q?nxv8rNg8xE5drDyGjwz8/ShRoMH5rWnDwcbE4n1+oIRliGbij1lErKDQulkc?=
 =?us-ascii?Q?GDzWP8zxdawhDcBK3xpKo5RALl/68vNIPZIcJ8gzis8sCnMGpG559u22hpjD?=
 =?us-ascii?Q?nf+L6XfF6GVhN75r06z+vn4ZVB1i0nbgJMN0mbSqwrEOeZLcco5deZmuP6kh?=
 =?us-ascii?Q?r/O2qREAOy4NuxpwygbxXkpXMkcbaOgjefDbgNrlGTj9A+StDPhYn6t2HFce?=
 =?us-ascii?Q?ErExvCAZABB3iS//+ZvgpLwzae7t+BVcWMK5WjBYY3X3C8aG3hXfgb7ncUqY?=
 =?us-ascii?Q?XgHaadfzLfZ+zi5e+lO8UuLchVhVTs90rrjZf8Aj5npMznMZxg41We5cscXX?=
 =?us-ascii?Q?5zQ8/h9Y/PWz+y8AAMqv1bnWk/+n4F4OurQIU3omLcEwcdlJc9tDh0lOBO+H?=
 =?us-ascii?Q?Eq1CPYyyoJ3QH8iTG8xntf3jSTcc+OoBTotIIkHzEkBPo1odGRiY?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73803df0-25ee-47ab-4d81-08df60cdbedf
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:21:29.8294 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RXEu5cgbC07vkxhKWAfOIT5arsF/UGuBOhQ8JhlDVGDZrGppb0LeH3kEIBgfp4kV55pfaaejQuEycsY73T7ujiKNeLbix9EcFSiE/3mUEb48zUrGe4RfE+HBlNMGXQnl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8937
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 14:07:39 -0300 Matheus Barbosa <code@matheusmbar.com> wrote:

> From: Matheus Barbosa <matheus.barbosa@toradex.com>
> 
> Add initial U-Boot support for the Toradex OSM iMX91 SoM, mated with the
> OSM Development Board.
> 
> The device tree files are copied from linux-next (next-20261217). The
> board will be moved to OF_UPSTREAM once dts/upstream is synchronized
> with a Linux version that includes them.
> 
> Link: https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
> Link: https://www.toradex.com/products/carrier-board/osm-development-board
> Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
> ---
> This patch depends on the OSM iMX93 support patch, which adds the
> shared DTSI files:
> https://lore.kernel.org/all/20261218-v1-osm-imx93-add-support-v1-1-bed4b7bd030e@toradex.com/
> 
> checkpatch complains about lpddr4_timing.c but since it is auto-generated,
> it is better to keep it as is.
> ---
>  arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi |    5 +
>  arch/arm/dts/imx91-toradex-osm-dev.dts         |   22 +
>  arch/arm/dts/imx91-toradex-osm.dtsi            |  303 ++++
>  arch/arm/mach-imx/imx9/Kconfig                 |    6 +
>  board/toradex/osm-imx91/Kconfig                |   36 +
>  board/toradex/osm-imx91/MAINTAINERS            |   15 +
>  board/toradex/osm-imx91/Makefile               |    9 +
>  board/toradex/osm-imx91/lpddr4_timing.c        | 2000 ++++++++++++++++++++++++
>  board/toradex/osm-imx91/osm-imx91.c            |   13 +
>  board/toradex/osm-imx91/osm-imx91.env          |   21 +
>  board/toradex/osm-imx91/spl.c                  |  107 ++
>  configs/toradex-osm-imx91_defconfig            |  153 ++
>  doc/board/toradex/index.rst                    |    1 +
>  doc/board/toradex/osm-imx91.rst                |  116 ++
>  include/configs/toradex-osm-imx91.h            |   17 +
>  15 files changed, 2824 insertions(+)
> 
> diff --git a/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi b/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi
> new file mode 100644
> index 000000000000..525806221a9a
> --- /dev/null
> +++ b/arch/arm/dts/imx91-toradex-osm-dev-u-boot.dtsi
> @@ -0,0 +1,5 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +/* Copyright (c) Toradex */
> +
> +#include "imx91-u-boot.dtsi"
> +#include "imx93-imx91-toradex-osm-dev-common-u-boot.dtsi"
> diff --git a/arch/arm/dts/imx91-toradex-osm-dev.dts b/arch/arm/dts/imx91-toradex-osm-dev.dts
> new file mode 100644
> index 000000000000..ec5e701fb275
> --- /dev/null
> +++ b/arch/arm/dts/imx91-toradex-osm-dev.dts
> @@ -0,0 +1,22 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +/*
> + * Copyright (c) Toradex

Year is missed.

> + *
> + * Toradex OSM iMX91 SoM on OSM Development carrier board
> + *
> + * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
> + * https://www.toradex.com/products/carrier-board/osm-development-board
> + */
> +
> +/dts-v1/;
> +
> +#include "imx91.dtsi"
> +#include "imx91-toradex-osm.dtsi"
> +#include "imx93-imx91-toradex-osm-dev-common.dtsi"
> +
> +/ {
> +	model = "Toradex OSM iMX91 on OSM Development Board";
> +	compatible = "toradex,osm-imx91-dev",
> +		     "toradex,osm-imx91",
> +		     "fsl,imx91";
> +};
> diff --git a/arch/arm/dts/imx91-toradex-osm.dtsi b/arch/arm/dts/imx91-toradex-osm.dtsi
> new file mode 100644
> index 000000000000..ee89e96ce1ba
> --- /dev/null
> +++ b/arch/arm/dts/imx91-toradex-osm.dtsi
> @@ -0,0 +1,303 @@
> +// SPDX-License-Identifier: GPL-2.0-only OR MIT
> +/*
> + * Copyright (c) Toradex

Dito.

> + *
> + * Toradex OSM iMX91 SoM
> + *
> + * https://www.toradex.com/computer-on-modules/osm-arm-family/nxp-imx91
> + */
> +
...
> diff --git a/board/toradex/osm-imx91/Makefile b/board/toradex/osm-imx91/Makefile
> new file mode 100644
> index 000000000000..a919a85281db
> --- /dev/null
> +++ b/board/toradex/osm-imx91/Makefile
> @@ -0,0 +1,9 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +# Copyright (c) Toradex

Ditto.

> +
> +obj-y += osm-imx91.o
> +
> +ifdef CONFIG_XPL_BUILD
> +obj-y += spl.o
> +obj-y += lpddr4_timing.o
> +endif
> diff --git a/board/toradex/osm-imx91/lpddr4_timing.c b/board/toradex/osm-imx91/lpddr4_timing.c
> new file mode 100644
> index 000000000000..f2ceeec9d01b
> --- /dev/null
> +++ b/board/toradex/osm-imx91/lpddr4_timing.c
> +++ b/board/toradex/osm-imx91/osm-imx91.c
> @@ -0,0 +1,13 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Copyright (c) Toradex */

Same.

> +
> +#include <fdt_support.h>
> +
> +#include "../common/tdx-common.h"
> +
> +#if IS_ENABLED(CONFIG_OF_BOARD_SETUP)
> +int ft_board_setup(void *blob, struct bd_info *bd)
> +{
> +	return ft_common_board_setup(blob, bd);
> +}
> +#endif
> diff --git a/board/toradex/osm-imx91/osm-imx91.env b/board/toradex/osm-imx91/osm-imx91.env
> new file mode 100644
> index 000000000000..9f025234fc85
> --- /dev/null
> +++ b/board/toradex/osm-imx91/osm-imx91.env
> @@ -0,0 +1,21 @@
> +boot_scripts=boot.scr
> +boot_script_dhcp=boot.scr
> +boot_targets=mmc1 mmc0 dhcp
> +console=ttyLP0
> +fdt_board=dev
> +fdt_addr=0x8a500000
> +fdt_addr_r=0x8a500000
> +fit_addr_r=0x82800000
> +kernel_addr_r=CONFIG_SYS_LOAD_ADDR
> +kernel_comp_addr_r=0x82800000
> +kernel_comp_size=0x2400000
> +ramdisk_addr_r=0x8a900000
> +scriptaddr=0x8a700000
> +
> +update_uboot=
> +		askenv confirm Did you load flash.bin (y/N)?;
> +		if test "$confirm" = y; then
> +			setexpr blkcnt ${filesize} + 0x1ff && setexpr blkcnt
> +			${blkcnt} / 0x200; mmc dev 0 1; mmc write ${loadaddr} 0x0
> +			${blkcnt};
> +		fi
> diff --git a/board/toradex/osm-imx91/spl.c b/board/toradex/osm-imx91/spl.c
> new file mode 100644
> index 000000000000..6b80db704322
> --- /dev/null
> +++ b/board/toradex/osm-imx91/spl.c
> @@ -0,0 +1,107 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Copyright (c) Toradex */
> +
> +#include <init.h>
> +#include <log.h>
> +#include <spl.h>
> +#include <stdio.h>
> +#include <asm/arch/clock.h>
> +#include <asm/arch/ddr.h>
> +#include <asm/arch/mu.h>
> +#include <asm/arch/sys_proto.h>
> +#include <asm/arch/trdc.h>
> +#include <asm/global_data.h>
> +#include <asm/mach-imx/boot_mode.h>
> +#include <asm/mach-imx/ele_api.h>
> +#include <asm/sections.h>
> +#include <linux/errno.h>
> +#include <power/pf9453.h>
> +#include <power/pmic.h>
> +
> +DECLARE_GLOBAL_DATA_PTR;
> +
> +int spl_board_boot_device(enum boot_device boot_dev_spl)
> +{
> +	return BOOT_DEVICE_BOOTROM;
> +}
> +
> +void spl_board_init(void)
> +{
> +	int ret;
> +
> +	ret = ele_start_rng();
> +	if (ret)
> +		printf("Fail to start RNG: %d\n", ret);
> +}
> +
> +static void spl_dram_init(void)
> +{
> +	struct dram_timing_info *ptiming = &dram_timing;
> +
> +	printf("DDR: %uMTS\n", ptiming->fsp_msg[0].drate);
> +	ddr_init(ptiming);
> +}
> +
> +static int power_init_board(void)
> +{
> +	struct udevice *dev;
> +	int ret;
> +
> +	ret = pmic_get("pmic@32", &dev);
> +	if (ret == -ENODEV) {
> +		puts("No pmic@32\n");
> +		return 0;
> +	}
> +	if (ret != 0)
> +		return ret;
> +
> +	pmic_reg_write(dev, PF9453_BUCK2OUT_STBY, PF9453_BUCK2OUT_STBY_650MV);
> +
> +	pmic_clrsetbits(dev, PF9453_CONFIG1, PF9453_RESETKEY_TIMER_MASK, 0);
> +
> +	pmic_clrsetbits(dev, PF9453_RESET_CTRL,
> +			PF9453_PMIC_RESET_WDOG_B_CFG_MASK,
> +			PF9453_PMIC_RESET_WDOG_B_CFG_COLD);

Better add error return check for above three.

> +
> +	return 0;

Regards
Peng
