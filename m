Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03C3606A31F
	for <u-boot@archiver.kernel.org>; Sat,  2 Jan 2027 11:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=amG683ND;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LCNcyCgc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 756EB60606;
	Sat,  2 Jan 2027 11:00:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sxHlHZTtXk1o; Sat,  2 Jan 2027 11:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B38D660611
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798887653;
	b=lkbWgUllGrrYk7u2DVZN57I5Ifi8ngHdws1PBHb9PfbgqDHmssnWhF3UM5pmmssLMLjh
	 1JwkFmQCWdrUuZ0HNFpmrEsNlgvLppYzTHqWJ9dhoCiiIohCqEaE+LsvpBPOPf1pee0Br
	 Q6R5f4c8wXhpAg2aHwGAslYzghfFhCnw5Xvcyi9gZH3IqQNUg5GlYsM2z5UTgeh9HLQsP
	 Z1wIoNAW+g7NZramVYGBPc8oVXZLCG5tym8bc81syIOzQDMkggm3p5c/Ky5veEnWC/wCy
	 RF2L0DzmG3n/0nljE/mgKENVKQPcCn5SJ5B4YBNL8SoToz506s4Ja2UdnKh+SA7/fow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798887653;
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
	bh=06kECD04b+fHLxCJfoVpbY44zFxWJRKzrHmuXQsD4qI=;
	b=l41Y8lQ8Ca4N6O84YT0y/d6nzfay446DFj9a1djaeEovp+d0lsudm7olGNe+G3pxNEGy
	 xYpmob8H3P5dGk3wCZjjt8yHWbxmdK2Iidj8iVn7AwPhXDKqwgv8VQWYbRw71l6Y85Jpj
	 0bd9gyGPf06MXpCMtxRtUrLkIaLKtm87Hh8G5wftgQLP/P4wgXsQ/ioY7vbLdKDs7yyx2
	 vq4lHK0+IHIsae8qZr/X2DFwmGqzLYlhuYy9NQV5hVZZRTWvqVzE3L8w3pugOCS0IvPnT
	 +00mTq81wkMb5Sl7pMHt+XC0PlUmo6H0um/EPaUAzsxnblgQ7yBvEcGmocv1MwhXAfQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798887653;
	bh=06kECD04b+fHLxCJfoVpbY44zFxWJRKzrHmuXQsD4qI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=amG683ND/Ge8ojACff2XoYAN1JgL6MWwcQaWJ89uy4IgiDG5bNkVn5EIgdGnz/VWF
	 g38yf3zJAlsPfATMIRNhXMalIji8YOcAyY6wYNSqni2gCUAkMMFqhZEpaMbY34jbob
	 ammvkwMiRPhwonmCGwMfME+2LTiWp/6zD0xCQE5jm3jUwaQ2w3dcYVzunrz2y+2lFK
	 088VWxc0BEueyFxF/O9oAj32ZRGzQv469bTTPBz7Iacn3qh3fgY2XCA7HBjLA2XliQ
	 1cH6YIkOrN3QH+Hmh6cWgkhpDA29e/Le61IJQ/EuiWdzA5Z8Hx3pAw1JdQqt7CCnRU
	 7ARHEoSVBe3uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B38D660611;
	Sat,  2 Jan 2027 11:00:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BD2311A6
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 11:00:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BAB79406B8
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 11:00:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LqIWjo0aPEPz for <u-boot@lists.u-boot-project.org>;
 Sat,  2 Jan 2027 11:00:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E2000406A8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::3;
 helo=mrwpr03cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=LCNcyCgc
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E2000406A8
 for <u-boot@lists.u-boot-project.org>; Sat,  2 Jan 2027 11:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=06kECD04b+fHLxCJfoVpbY44zFxWJRKzrHmuXQsD4qI=;
 b=LCNcyCgcXFXDL8FzZ8hnUwOvueW3ypnjh0b/ZPeBvQJENdxahFLlv0lwipPkxS1aasztFXW1KHBg7IKTCaLIgcYbe8pRkgfLYK5ydXNmV6/O1GuuLS1+QkU6Q0g8XPCVnqjJNAR52RUb8cziD8QVB14X8eYGftNRvIBeHIj9c22HB93ZczZp8dolciqDu/IVwqxutv89GkN1ZOGacBjGSPTm0Hh8dgw1+D+ZG+yImClZvVg5pdmbbxjvIeOC4SARrCzntd/kCydA/X0qmTzW9t99T5e2AUM3eOc82q2p+3PG47IkDSA4dAI35qRm/eyqFZ2AYKXRbJqyblV0yRazZw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by GVXPR04MB9928.eurprd04.prod.outlook.com with HTTP via P2P;
 Sat, 2 Jan 2027 11:00:44 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 11:00:44 +0000
Date: Sat, 2 Jan 2027 18:56:22 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Peng Fan <peng.fan@linux.dev>, Neil Armstrong <neil.armstrong@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Bin Meng <bmeng.cn@gmail.com>, Torsten Duwe <duwe@suse.de>,
 Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 0/5] linux: import cleanup helpers and use them in NVMe
Message-ID: <azjX1leVnncwvyVC@nxa18884-linux-1.ap.freescale.net>
References: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-cleanup-api-v1-0-564d6afd34d8@nxp.com>
X-ClientProxiedBy: SG2PR01CA0188.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::10) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|GVXPR04MB9928:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f1cb283-7638-4baf-819b-3ef9bcf168f0
request-id: 3b68cd4c-ad6f-4d7c-afb2-08df68bfa5b6
X-MS-Office365-Filtering-Correlation-Id: 3b68cd4c-ad6f-4d7c-afb2-08df68bfa5b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|19092799006|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261026140227099003|261102123227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: LB4iKVTWD+/EXs/W+uc+q/KZMyhD1NwCo0d+djPy47nNrE1Gp3bYwSzNvKI4o4laGBFz0/W84wdI+jy3wkykTn3rf+hyIaqOdutEN3XjryY1JR+wPJa50h2EeTN8RJBEttRrnoKJjCClJUlx7t4FcWfobHRC8Bzs6djrl23TdxdancNhwLMf9uzU9fTms1t0DUkpFxASAliiDqbsbiT5HqgIzRb4+76vD8VaoZ8Vbb8+3vFZBWu2iIi8XWsy4XhEKT0+v0BP/jbhrx6iRsJ3iY/vrRKyHGJLOCDpk9FGWCbU6KmKH3ALE7oEMu46oNoV/CWstuIj9bzk5Zcp+r/6P5HTBDKlqkU1y0JFTqjMETrFLMUUQKsOwGdH4Ykdp/jjyWgyNKV4INsFWTXWI3X2Mutn0nB4T9Aknw6pt+bwmkIaHxSjRw/w5PhB090OjOzzlOx1P1o3ninfHyfDSodb4YGjWgWy1tqpFCeUng2x5WrsmPa2IDM5aGau3G0oUzA/78gak8Igk3PEUaCB2EHNnB7lls3bRudWOWVIoGX0WwErDVZ88hfBMF6rI8mkpq2Lu3UurLCcgFUYHT/mjBBsJIrfDT3rIA+rd2c7nrN4POzRWzqsaELLwOiOv++SwEVL2COi6Wcpu3w1b1iXJcYR+92tsQGhInNMA1GHVOdUy4k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(19092799006)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?25/jgaCl2zRdJltC5aq4trcIuGUrDTDb608PAFs3096BuhM72uIIGi/fd9cT?=
 =?us-ascii?Q?pqW9lOFIjnrYK8xMrMJh8u94LCnBQY7op1nYDNzcW7cfIUNXo7KVCS4Zyiyw?=
 =?us-ascii?Q?A9f7ZgMj5YXxs6/TtC0CimM+5Jtb7YWxWSNQzsCpmMrUi3VDb4KwZFutji2N?=
 =?us-ascii?Q?NFifzM7w7EGuOcwm05FgKz306Q7SpeDc4Y2CyeeapmYCKF3eIOGbQspfVVHt?=
 =?us-ascii?Q?2cry2GScjjO2rKB+kQoLQ7AQeY7u1C/dz18tFF8KAWqAtaWNM4zdvS5khNGm?=
 =?us-ascii?Q?0kPvgGP2FszVy5c6RJgeHMyD0uqJBXeEwGWVYD1LgG2pN/0zEkZGXYe5J5Xl?=
 =?us-ascii?Q?MnHuCI533OOxDRdLxXdm6uSNGrNzD+gTIQ3GC9Be20lP8nyCENFric9GUvF1?=
 =?us-ascii?Q?kM2CpZeEzjLWhvJP/urixu9O/ezyqATEDXckpzkXVUp9XHRdzl8c74jwu78d?=
 =?us-ascii?Q?x4a0fjxB7+st/T2ipc4Q6/+u8zvC+PIJaMpxPe/xWdKn220UMv65bTZ6lCJd?=
 =?us-ascii?Q?I11A+GmwDWw2liskiESCzUw6yP+P2Gh8svUVW696RCNHokXRyGpjTHc0WfK0?=
 =?us-ascii?Q?Z544CVvhnYzblwVEEJ1L8Jx2KuPnEnf/qD+e3DDk/PAfSutxqM8phc6sPTxA?=
 =?us-ascii?Q?JFwAXvobFG8WlpZzEPpv8wfznq/9HHTRYJmluR22R2Q3tTLJp92VbHVEmjMk?=
 =?us-ascii?Q?Rl4uxi/MecIBzS1ivIek6Lnpx5+XJM38MseZg5BcaKQvg6GY9xFuJwYT3Vm+?=
 =?us-ascii?Q?KVzcLgT52SXf8+Sb6ruXkYJfHSoe+ocm5hkM3k8kMShRl5sQ6kMJllW67Ypd?=
 =?us-ascii?Q?TEcXn9OM95Jj0uU+NbQXC08V1shlTobkuLpxFAxS/zTpI4kOdOT1OHSIK5bh?=
 =?us-ascii?Q?pOuz9ImBpeeGeOJ5a5s0tgy+yP27gbEkBIdvl7YiD5Gta/bHao1PdhPmiMjK?=
 =?us-ascii?Q?cfXeYxa1enxVPH9Br6CBxCUBy7heJHdMCAdrp6a83NOa1shRpgZoFz9+LwXR?=
 =?us-ascii?Q?CPM+VZ3uM6fpwkj3J+dduEUrlME5ayFOnfp7mqr2aiW76pSZOEBP5RmtqTYs?=
 =?us-ascii?Q?qvxqGS8WeDCr6HLa1LjyjUfMhWVECNAd6/G/JDfP/nwDLoFnD2LUKl1/Vu+t?=
 =?us-ascii?Q?2fU7XxE5L7myhti+MPIcEzWAepQXZidkJVvkJ9te9AI7zPyIyH+ZvsKHC3QF?=
 =?us-ascii?Q?sZaFo750kJGP60YCkq5Kfuw2ywC/zHHSC7oy6GefuJKyjIsa2jeBFPwy7dyv?=
 =?us-ascii?Q?vhVVanfQBcwqONDJK8RseZtNmpLxG0ISyHDe6kIdWbDV47dx/yEttHnvxq4W?=
 =?us-ascii?Q?q5Wmy5IF/iKS+y4RTLc9khVnwb8gn+cKA3RJPiIAxKJT+ZpM+NL4X3FWOJbZ?=
 =?us-ascii?Q?YqCHnhuihwaxKn18alodDXCoxksH4bdUqDTBDLtUBtP7Jk8Z1BXCMVS5YhRC?=
 =?us-ascii?Q?B/PvuacijZjwirNafET0OLf1tOQmhcj+QD1h2OiBfYrLmlP24Dcmu3b4TXQo?=
 =?us-ascii?Q?4H4P0bEmdxQzglhIzfSDGF1axNSmL++wJ7C4pNjDVlLqp7qboV//Fxf/irvu?=
 =?us-ascii?Q?hJvUCJegBaAvH4d+Ny06rJ8JYavwl0w1Hz+xHANj8/jTsotY8jMruruJWrE7?=
 =?us-ascii?Q?A6PYxYtVHkMimlJNR1ymjakRU3BlWwjQpBAd+MToZERT6iG96QWhkQG4nTX+?=
 =?us-ascii?Q?ED3EP6shiBpu8Ymynm7QkoC8a80IoI/FUICVNukCIIQ8KbVKmFXD6hk3dWVF?=
 =?us-ascii?Q?fCcifoKUCmcU9KiselgfprX5meSPxMCYvyH3mw2EFu90oVnQezQl?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3b68cd4c-ad6f-4d7c-afb2-08df68bfa5b6
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 11:00:44.1028 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1bjQl082vY8bryft0uE8Sle6p3VZw0fij0e5KUhJILtD0FmShgWZ0ky9vJZr9pOxtBVL530RZuCasihrNr44Txw8LXOu4otDrMDFqM/9Z4BAeX3/108FTWIgRQDXojxV
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR04MB9928
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

Happy holiday!

On Tue, Dec 08, 2026 at 11:01:49PM +0800, Peng Fan wrote:
>This patchset imports the scope-based cleanup infrastructure from Linux
>v7.4-rc6 and starts using it in the NVMe driver. Cleanup helpers let a
>resource release action be declared next to the resource, with the
>compiler running it on every return path. This removes duplicated
>cleanup code and goto-based error unwinding, and makes it harder to leak
>resources when a new error path is added.
[...]
>
>Signed-off-by: Peng Fan <peng.fan@nxp.com>
>---
>Peng Fan (5):
>      linux: import cleanup helpers from Linux v7.4-rc6
>      linux: add cleanup guards for malloc() and kmalloc()
>      nvme: free identify buffers with cleanup helpers
>      nvme: simplify nvme_alloc_queue() error paths
>      nvme: simplify nvme_init() error paths

This patchset was delegated to you, just want to know whether you have
any comments.

Thanks
Peng

>
> drivers/nvme/nvme.c                       | 157 ++++----
> drivers/nvme/nvme.h                       |   1 +
> drivers/nvme/nvme_show.c                  |  34 +-
> include/linux/args.h                      |  28 ++
> include/linux/cleanup.h                   | 586 ++++++++++++++++++++++++++++++
> include/linux/cleanup_mem.h               |  18 +
> include/linux/compiler-context-analysis.h | 482 ++++++++++++++++++++++++
> include/linux/compiler_attributes.h       |  15 +
> include/linux/compiler_types.h            |  25 +-
> include/linux/stddef.h                    |   9 +
> 10 files changed, 1240 insertions(+), 115 deletions(-)
>---
>base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
>change-id: 20261208-cleanup-api-6e9c5635f090
>
>Best regards,
>-- 
>Peng Fan <peng.fan@nxp.com>
>
>
