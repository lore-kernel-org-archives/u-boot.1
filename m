Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC03606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 03:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fpQ4lEh7;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bSCyYj+Z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9F4F2606C9;
	Mon, 14 Dec 2026 03:34:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OgDW_18qKo2x; Mon, 14 Dec 2026 03:34:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D761E60604
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797219271;
	b=f7TIBJ16Oqrpzm7MZrqVftLZjeqReNj8G1ipSutTuCUB9OKdX7InlGODNRtHBePj9pSW
	 CaSzz88HzQ2gf/mqhnslKg5yve9lxpSS0Zrlj5NQBO8wDK8QgIsEzi0IRhzZrec37TMOz
	 HsLiLS1gPcSEuI38EJCmrqYmFNtwhMeateRdZVx+XcjoEF1ObZ3Q1/jACf/E691i+Rmrw
	 przDgGqI4CgI0P12uZ72ffzfzUZZMl43Ua8LKlknKoM9WsradpqUQtAENcizJ19BqvuSS
	 yVjkWr72TwF3jAxg2capuUo3TVvt1nqqMfSD6ILib1TTNY8ZSc/M1fTMAPCM9H4ZzIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797219271;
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
	bh=Hm3YDmKJFGUoZPR3BGFU2uM+Y38uUsMyhwLSlWqWt0Q=;
	b=eY6jay4vX0gYIx9XpsTQoYMc645XCV9oiTvVSyZkEg6iHq2OurPVrUxrKckrNgH1+7Se
	 W0IdCN5js6fsHqLzd2uARk3lkSxNbjt0N1rmucDevE5T7zYnUETC/LSLUJfBedgUBzIQz
	 ss7oJVKbtqB7uypl3jSDOBkNvNC7VO8Y3bkawn0nMkPrDcpxCUaeHMoCpahZYJ2seaiIO
	 83l88hqKr+4B3DhafhSQNixMj9P505TVJr257JrhzCacDwSNzwnaTtNsAn55cBvTnXyxu
	 nrRX/qUfkcrcIriUlQe6lfXntl66RldIMg09ezpGNKxaMnl7Rv3+ePV0DmciSmr8qcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bSCyYj+Z;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797219271;
	bh=Hm3YDmKJFGUoZPR3BGFU2uM+Y38uUsMyhwLSlWqWt0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fpQ4lEh7i1UOTs6UgAHTh+cK3BIeVNotSbaezzUFhHNZAmvAy+KRJZorZ/043cbu6
	 nhP65jm7w6BmLhLRKhswA+dVBNQ8uWAKNILSP64+XutT2GAKhMCgg+g142wcwY/bDz
	 qkzasEI4TASvBfBZakDyH/JaZrvLyjfeBKRXTIK6gpKezmKedEUDB4zWgxE0S6krY7
	 yH6Pu8HjWmo9OlLmvTEKj2jTpuedh4V6wJAW/6syCFrYUdX+B+pmhSka5M/YRvCeAY
	 Fv8M0LeF+qrfz6Bk0aijTCgHGaWncistRwSzKBSKC5jK0SCvVGdwKMUhZQ+l1q3LFK
	 n2h1o+jMZjdhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D761E60604;
	Mon, 14 Dec 2026 03:34:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 07589364
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E1DB960604
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xydjvwox1JF6 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 03:34:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ED7D3605ED
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bSCyYj+Z
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ED7D3605ED
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 03:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Hm3YDmKJFGUoZPR3BGFU2uM+Y38uUsMyhwLSlWqWt0Q=;
 b=bSCyYj+Z/AbnmD5aGDdq6/PvNWp264iYKSmT0JQHZXDagESlNs03y3mKrLcvwbUJjpUjFiLZN3oHxDTCz4UnIxmFvE22c6vCPDCDq3zj6O3+PDTUn7IbFUSDwN56CGoe6kWGLpWIwgi+R0obCSmQ8CJESLA9AYLepWMik2z72juEAgjpx/r2sNT8ExCLuuPFGT4l9RRmr+84b4qvqOFESPwFVwqinPGqN7zkm/fpqzA7hvokr5EQR/xmvCcfSRtzARIfCs3DT0uo5joNsmKXxTbPFZtCMVSWcuZd1xKg5UbXqJajuFWCmV+ak25eZbGJ5F2r5cPBLJ1QX7BPPr+ZQw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by CPJPR04MB504416.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 03:34:25 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 03:34:25 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com, alice.guo@nxp.com, ye.li@nxp.com, carlos.song@nxp.com
Subject: [PATCH v2 2/4] spi: fsl_lpspi: fix multi-block transfers
Date: Mon, 14 Dec 2026 11:39:32 +0800
Message-Id: <20261214033934.1632243-2-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214033934.1632243-1-ye.li@oss.nxp.com>
References: <20261214033934.1632243-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR02CA0161.apcprd02.prod.outlook.com
 (2603:1096:4:181::7) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|CPJPR04MB504416:EE_
X-MS-PublicTrafficType: Email
client-request-id: 37076688-33de-4e94-8c46-45339b66c607
request-id: 2ed4ced8-60ae-40e0-a858-08df5993267a
X-MS-Office365-Filtering-Correlation-Id: 2ed4ced8-60ae-40e0-a858-08df5993267a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|19092799006|23010399003|1800799024|11063799006|56012099006|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: Xis3ZK0OsUpnXQ/Pjyr0nduk1imF6f3ZabkPY22419BK6vKRE/uCJkEQjxTMkyocrQp3BjEC/P9xqOreC1QS89tAL6i/aOwa38byzkfBZNC2uuwD8CuomK86FyyCSALEt6j7B9Kupw6exdJ4Pn24P2JVMe2IWmCTx3g+H27kc7Ju4rB3ORHrffUzJLZmSWExPrWZdbA8f03TB/mK9/ixTa/krag5sTXsWCWua4isDiqDJXwC3vP8u6MVwv7AlZALeQEUNIOCKWRU2hjrAMUkUBfEumB2HpgvDf8PVJ1mrDRcAsPMKSXbqKynVud8ms6RmvzbFW6dEHUnpMezz5g71Xmr9a48cJzbn1owGPT6LiOik9v1JX80GPU9fSUeyJqm47oxtFJ7QllGAcucwYpgU7y8hK+w3x2+I/XbiHis7GVZOL+oPpHZTvsFVQfDt3R2S6Y+Y9fvff1BnRqJj21nNqqp/ITcrzJuAMrHIBZcu9mxYisWgAPCcx//9DruERkrDEfzaM8ocFQmuyeE3L+NbrqKzMJZyAePPYHUKp0iNueeN6hll3jPU/PCocCSFIzJY5hwLWHNFBYJ0En1UNpQ3DXYqAcmTGpwq9PC5MLulCMmMl+Av4o0w5FlcRZY9xj1ocWx1rG7NpMuz8BNlHKFGg0Fj1EIjaTriQ6dsaxnkSI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(19092799006)(23010399003)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?aFsFQlal7k0PJuBnagefr0yR4PymLgXebIW5DGYPlMtREPcaWipZoh7GE27g?=
 =?us-ascii?Q?ucZaTaqJCjaoRXAxJ0PWhmU2LnR3B9GSFzwSXgUXfYwHAWaKkqHXWsFFHhsY?=
 =?us-ascii?Q?TmSIaJNhkCDeqrILXUuHk6MBZboGnAz4T0iBQmRoO+nN9muSvcJQvRSeAkvw?=
 =?us-ascii?Q?lnQgtrV4PtSMecsD0KjCW2Hliq/6MYY3bGAbtvnoBJZBpp0hnyKWHRrbsxIY?=
 =?us-ascii?Q?AYTZDkX1EY16tIwD8uPlvIg7H9fVlHxMwmWnie/IahaJUee6bvsfgZOUfb47?=
 =?us-ascii?Q?7DM5GjyHby5ubzURf3yYVpvHRiLtCKKfWWUKIYhPjphIKva9x5dsvFBrQPPi?=
 =?us-ascii?Q?eez3hL5qXW8mfeqZ19Aqp1wFSjv6WsuYmTkmaNANZ/47Y4NhoHxIfoj13sMd?=
 =?us-ascii?Q?nkbL/lK4lcUbfvFe2Au4c708/jr/gdfilZ96E/gfRx8/7z3B3DEGZ38MPYaY?=
 =?us-ascii?Q?qyNIOazLcazc/QWnO+aX/T/UZL63UYbWmUBEuvjgwRswNkTqLpvKS0FCV5NJ?=
 =?us-ascii?Q?OkMOt/QyiQokA4KhxjFEBsyJHYgmSEqA/lRiETl67j5vAn+S7Wjq68JwBf2/?=
 =?us-ascii?Q?9va/5KO73u9WZpU2sXQsZbT9xxwq8syvgM+qOUM/xJfdJeyM2eXALtWGyg0B?=
 =?us-ascii?Q?OLp9wFiNadbuxULfrbS8JWF6g/VttdwOLF6qMbYNGIVmVLTtBQxy05oxi+FW?=
 =?us-ascii?Q?yYRO9xkCN7gVPVzp1byvvbvAcp1nM75HEkFchuyoAoem3ZfUv0A8fdZ7dCE/?=
 =?us-ascii?Q?XwFK2Fc1fK+S19QxM4yMjxUomzwITyFlH5s8xtI5pm3zbJmIS6pdG8XQGzj7?=
 =?us-ascii?Q?+VKvsqwG4vLr46PKe1YY7eloXtMlIc/AGRaFsThjL9uC9TlQvNbf7brJOF3e?=
 =?us-ascii?Q?1q6BY7rjtWPzPx5rAMUg0fO4Fu/O1Nwm9BSMnsfgoV1RgZsS8Jwk8aK1tltk?=
 =?us-ascii?Q?I7TolwXJ8JV9B9Et5SyVGB5x7054nphflcpn7d0PMpujCtRqNiCtKP1ZquOG?=
 =?us-ascii?Q?3zceSdU9zGJSxq35A1D2H8gykzy0xs/Zb1NZFfBXwlXw0VrEkatjVBdfvWdu?=
 =?us-ascii?Q?3qPQyDJT6HvfeeatMI3A/Ow7mhcWek0wocDRl9T58ZgIHe54yzpBBjIuKbZN?=
 =?us-ascii?Q?KvSS9CcKphuPwGdfUXl5yYx9Tm00YXZfWZlafO+5sz2Y8PB15XVd1ZtbaKly?=
 =?us-ascii?Q?C+JJYcSQoF01oOqimOy9WUegJh9NZuFlaexAi+Kk1iTTDpBACHvZunV5lhg+?=
 =?us-ascii?Q?xBfRAx2ayJXxQ8NCf39DAiOo95Dc8kO+zVvgGYQYWc7onFDBuG5hVfi78kcx?=
 =?us-ascii?Q?Xffe7j3wEW38MoayT5nz7OAN1bwDtlAP2/zdsEIS84dw6xgyd7UbTUIHoCoA?=
 =?us-ascii?Q?RBHWKJ1+y/0fUtMa95j+cegyUTjgsygXY+G/yLXIuWhQF5jAobYrNSJSFgdw?=
 =?us-ascii?Q?hJbHTlMKa95AoViA6Q5wnO9s6JZwkAq0DkdqEMhRVBDpV0KDUSKiMt99aZ/1?=
 =?us-ascii?Q?/mh1bm5ERtm92GFiP3I2GlpnUJ4xid4/cQe1DM2isYqcd+2QcIujwtZTOo0x?=
 =?us-ascii?Q?wQsWs5r/Ch7o0fGd3s0l+DYBSikgTZO0wwsiTNrFappP44L8hU3YRZPHF1wG?=
 =?us-ascii?Q?xiHj/eT/prvzzUmRN4nyoNWqbkzovkeGWqGOHkv4kjtUntHqRs2txj4DJCDX?=
 =?us-ascii?Q?AsyALiXgqzRFzstkWoueRebtFQ7MlpsHdZN1UYKnmsHJ98AC41yzBviJSSWB?=
 =?us-ascii?Q?AVOqizBIXnHKWUFX8QQuJyHwUw6rV4E=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ed4ced8-60ae-40e0-a858-08df5993267a
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 03:34:25.3409 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DoA4J/HOl1C4gBAHeQQ1XyCgW8nAq+jNZ9GZ6UkasMVgBY3DthH8rVsCtFlwwp7rlkcm/mEUCj8PmgFz0O68xVpesSCzEwDPfnLHGLiKyBc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR04MB504416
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

From: Tycho Kirchner <tkirchner@emlix.com>

fsl_lpspi_xfer_internal() already queues a transfer command (TCR), yet
spi_xfer_single() queues another one for every block. On i.MX93 this
causes RX timeouts during multi-block transfers, e.g. when reading from
a TPM:

  tpm_tis_spi tpm@0: lpspi_xfer_single: RX Timeout!

Writing TCR (like writing TDR) pushes an entry into the TX FIFO. That
command entry races with the data words: if it has not been pulled from
the FIFO before the block is written, the final tx_fifo() write is
silently dropped. The missing word is never received and the subsequent
rx_fifo() loop times out.

A single command word is sufficient: per the i.MX93 reference manual
(61.3.1.1), it "controls all subsequent transfers". Drop the redundant
TCR write in spi_xfer_single() so data words no longer contend with it.

Also drop the following "wait until transfer completed" loop: it is
redundant with the symmetric rx_fifo() read below, and was broken anyway
(it looped while SR.TCF was set instead of until it was set, and polled
RSR instead of SR).

Finally, wait for the initial command in fsl_lpspi_xfer_internal() to be
loaded before queuing data, so the first full block cannot be truncated
the same way.

Signed-off-by: Tycho Kirchner <tkirchner@emlix.com>
Signed-off-by: Carlos Song <carlos.song@nxp.com>
Signed-off-by: Ye Li <ye.li@nxp.com>
---
Changes in v2:
 - None

 drivers/spi/fsl_lpspi.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/fsl_lpspi.c b/drivers/spi/fsl_lpspi.c
index 7dff64cafad..6834eb9355c 100644
--- a/drivers/spi/fsl_lpspi.c
+++ b/drivers/spi/fsl_lpspi.c
@@ -264,8 +264,6 @@ int fsl_lpspi_xfer_block(struct fsl_lpspi_priv *priv, unsigned int words,
 			*tx += bytes;
 	}
 
-	writel(readl(&priv->regs->tcr), &priv->regs->tcr);
-
 	for (i = 0; i < words; i++) {
 		ret = readl_poll_timeout(&priv->regs->fsr, status,
 					 status & LPSPI_FSR_RXCOUNT,
@@ -316,6 +314,12 @@ static int fsl_lpspi_xfer(struct udevice *dev, unsigned int bitlen,
 	if (priv->active_cs < 0 && (bitlen || (flags & SPI_XFER_BEGIN))) {
 		fsl_lpspi_config(priv, cs);
 		writel(LPSPI_CR_MEN, &priv->regs->cr);
+		/* The command occupies a FIFO entry until it is loaded. */
+		ret = readl_poll_timeout(&priv->regs->fsr, status,
+					 !(status & LPSPI_FSR_TXCOUNT),
+					 priv->timeout_us);
+		if (ret)
+			goto out;
 	}
 
 	if (flags & SPI_XFER_BEGIN) {
-- 
2.50.1

