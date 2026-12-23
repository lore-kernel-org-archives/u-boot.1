Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA142606A337
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 06:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LZOCTyBl;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KuWFoAMg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D40960A5E;
	Wed, 23 Dec 2026 06:44:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 805fMGuZ3zgH; Wed, 23 Dec 2026 06:44:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58BB86063E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798008273;
	b=W0H1aYRo8mxKIyYHbmZr5RWsGOkclWibWpMFDMEsUqXduJY3yvXeB/P76aUkHGW7fxU8
	 vKeoBwy98PDJBI4Yu27GS4QEn1blY6XTeapXE71tzPe68yQ4zYa4upUt7iy7f1M8oNqxE
	 rXA9GrSupzhh5MFtpubMCg3xbPB3lY8xe1GU8mLqllp6nX4fVZgvgSCz7XnCcnyOZQX11
	 rf64rqfbhHnVcBdQOF3XgZp01LvGtWxRIsfUqC/jAKQ2Ste3gz46EyqXhTBb8qW18lS3j
	 gDSCIkT44XrXTbCkNa7N2pjA5lAujKlhcefjYjKp6c+VFgp8Tp/DarpRSpAYq7u56UA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798008273;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=yvfzPHKfSPwdYrYQ/btes8QAbWaLL+pMhTWcU3/k6A0=;
	b=CfU8EMWfp/4ThcnsQU7GPf9QLzgaPUzLz56cbXmn4z2konPNNEykQq6kXnr3Io6TAMc9
	 /heaT1cakNCzqJVwe3g59nSKkLoVkUXYjQQeL18MPFtDDAes/12eaIpd2u0hzb6g14LBs
	 z+4F7CV8c+mlrxT+4tgI24wJQjysNSuUj+MF2obOOtDK18gjM/MRQ+GF6/KRsnrMVe7pg
	 39KK+i+fHQGj1KfVM/SmaKuoOReXYeN++dipDYv1BR7pSSR26dQHLyCO+AHehBOg0TkQ4
	 aIgPgnNI05c/Ykq27HrmZdiJhJnRRhmKoQK8wtcTHig4TYFwojQ5jH8gPXD6Sm/VUxQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KuWFoAMg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798008273;
	bh=yvfzPHKfSPwdYrYQ/btes8QAbWaLL+pMhTWcU3/k6A0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LZOCTyBlJ/Y2d7KWdGfQ/Yt5f73uFAFcMphdfRL0/Tq6c+ug2g514n7o2p0mfoWrs
	 UNvio/vXW0O4p+BtyW/I45fgU86fUgXpTQQs3CaBdSChg0/rDdoz6Yt+RoldBvnh4F
	 Jaj9VespxDv4LreP2abaZlVOVKPWpiKRVStUa30m+EFNP4Y9vYo7GQq58ubT1gRPVR
	 gJC1L9jkusr2AaP/l2vFzeao5EoTvst4TCMD/ZPQ9HQAKAw3X9dDG1tfOo0Ryv1+lt
	 ZATtmv4DabB4QVxOj7WTMpo8Mn2VY9iuJrfNfqEqWbc9/LGu4b/5LeVxeKmuYmftva
	 2EG7S+RT1raZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58BB86063E;
	Wed, 23 Dec 2026 06:44:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AAE322F5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:44:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9C6C66063E
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:44:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ayMayybReAns for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 06:44:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4CF5B605D5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KuWFoAMg
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4CF5B605D5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 06:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yvfzPHKfSPwdYrYQ/btes8QAbWaLL+pMhTWcU3/k6A0=;
 b=KuWFoAMgVRFsWg8Va5VCnnCK9Mm5zeXB4NM1Us0b4PBw/e9IqstuNfwUwOTdXorkemZ0rBLn3+TC9oJuMvsR0sneCGOtohne1nSrfKuWcsNL3cYYTRsmnj8ovVl8kgnN7Gnf/3izzfPtxMDGcFFSEjJI8+03joBApjs6oXEr5NA6T22ifLSIAAKUHsjiFgQcX2sWZ6yEK0ZQuwuNG/kGVK9OTaNaIwrJy1b7z6XHiQU0x0SUQUNCPVJVrHdypIvrkRpP/bPgUockadZ6EWeUx7rwOBoeUtn5JoQU4Q87GEV5gQa8JLVFlbjvMQAVKUv+NBrZWyG8TOBDZJHXxAC3CQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by DU0PR04MB9669.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 06:44:26 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 06:44:26 +0000
Date: Wed, 23 Dec 2026 14:40:26 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: u-boot@lists.u-boot-project.org, trini@konsulko.com, peng.fan@nxp.com,
 jh80.chung@samsung.com
Subject: Re: [PATCH 1/2] mmc: Add the eMMC temporary write protect helpers
Message-ID: <ayts2kFJY8t18acI@nxa18884-linux-1.ap.freescale.net>
References: <20261216085519.3740794-1-joshua.yeong@starfivetech.com>
 <20261216085519.3740794-2-joshua.yeong@starfivetech.com>
Content-Type: text/plain; charset=unknown-8bit
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216085519.3740794-2-joshua.yeong@starfivetech.com>
X-ClientProxiedBy: SGAP274CA0010.SGPP274.PROD.OUTLOOK.COM (2603:1096:4:b6::22)
 To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|DU0PR04MB9669:EE_
X-MS-PublicTrafficType: Email
client-request-id: d30a0072-dfaa-4c66-9728-bdecd99602bf
request-id: 703ee54a-681e-499e-1ba9-08df60c02fb9
X-MS-Office365-Filtering-Correlation-Id: 703ee54a-681e-499e-1ba9-08df60c02fb9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|19092799006|23010399003|376014|366016|11063799006|56012099006|4143699003|18002099003|22082099003|10067099003|261022105027099003|261009223027099003|261022115727099003|261021121427099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 9Uak2J2BiB3K8TPCHdReaYhJcdJUac1fZg9eWFXHpf/40FeoiJewRlZ5Lnx1BxoyXKTfCgTzS/cDgSfuz177VlSnvSONf6QISyLZ+mOGM8Apfr4MntCgGkjgb9d9NRN754HQ5xKNKj4tiiEhxiIZcWPLAdEenRgG+fHUP8zSmj5oDggMkrcbj94khPhQdWQM3psVYJ6H/0C7Et5D1hY1cxxlbrUYtDKNYu5RGAMcryZdJj9KiD6WmVzaM9K3SZ5ZSFiWg+kzdxyrW9EOtWfRjktuR414wwKub4NQdTYL3g9fozt5IqIyRGCngaKZV0CtlQ1Rd6SFCJ045/gJx6GCELfY41PsAowtSePzwnd0Fri2zoEQgehYRA+1HgA5t1jB3DqghsUGVLVoOMfaFhUcrhe1kODrAnbKXoqtGPvOQkKKfNCp1i6OmquGSEP3a59yQI+N1VrX4NnCbCvD0DUgYG8debzYMycwgES+PqBflo1jKgQ3K+O4cz8cYm5r35qJ52+/DYHH2ZHWuUUNY1x1f3cHJFuoJNvd2E7ZDfySEqSw607r86Coy0SvpquXBiPHA9U9iGEMAci2m2/qOxpv5+fwfytIVPTKc7FmpL04yLEMzSPb6KOQEAmN0t7k4LymC5BjQ/ypGrOT2J4yZJax7ZfB2bfVuHDc1bsOS7FK+YA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(19092799006)(23010399003)(376014)(366016)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261009223027099003)(261022115727099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?cRyeWELWEpu/meyJqllrZx9+JEPRe+maYzp8KA1xZdKE48yDP0oPBrZrW/6z?=
 =?us-ascii?Q?rFWqbYmktzDh+rBZfLcDODcNVvndRd+J69dFWOjFhs+32VfSDfzVtPa0IR1E?=
 =?us-ascii?Q?Fou9KwndWr3Dz3nUjnEN51MNw+JPyuhKL2WG9cIr4ccs2CuUFUJoLy6BZ9K9?=
 =?us-ascii?Q?DQYqnp4Qf4kAh9rBv2r0ubIqbTM1Kw3N/9N9ObKdlngOKgnwAIaaMIhYDm4Z?=
 =?us-ascii?Q?EtTp0W3NX9a5ESt8ablt8AVJvGo8lj9I2H/Rr6lfZqMmIwKbo7sFmwyJq9cx?=
 =?us-ascii?Q?Nnfwl03FpPjdjYxnWKGbDdYz2kzxCWVqtTnkfCWJB94+zkmG4mr91RqEjamL?=
 =?us-ascii?Q?UnRhJ5zVZqN5UwHTvhhCtBdVEp754y+qnemCGWBQ0BHguJqhbfcTyz8hgDgO?=
 =?us-ascii?Q?AQsN8/4ldc1la6vp+hcYt7tfZip+cHF6hdx7AjAYBizLUyFNQ7ard4JTJFcL?=
 =?us-ascii?Q?bZuY2ksmz1MzwlPPDuhrybmxo2BczT9Of0AptbCz7xRuCPiwdsrDnajFV08F?=
 =?us-ascii?Q?/LpRuqmbGzNHCnIjBvOFCuF1H5+3IW185wfkRj4MoNPM/dm43nT7rt3pEqIO?=
 =?us-ascii?Q?5Ir5gPMPGM1hzdKZZyWx9FS18QahRuAPBgtQuW5FchfNm+W0CWBLhMpvAzr8?=
 =?us-ascii?Q?uLM5ztK2xzbHFDPnMx56rxlDM1BY7KfHuBRCaAvazUx9yT+AlHrE6CaQZLyD?=
 =?us-ascii?Q?Wg3GnighDbJXNPDNLdbidaT8wJAhdEasdbdz6OoJXL7X4VynzkG2br+b7LEH?=
 =?us-ascii?Q?6tFeyj6U9/4++2rmy2JhTmNxrbtbz72GNt6FMW/RHJzj+7s5hstAJ8rX09Et?=
 =?us-ascii?Q?X6d5D3yeF8kwsTVu3Wks3Apw9Sy1TzumYeLrXqntBKeWAJBcf5lrHlUIcE/Y?=
 =?us-ascii?Q?bxJPxz7kofTpJwrxjfNxF1vR/GXX8CLuqShv/Mj0ISdT7UUT/UorBNhKalrd?=
 =?us-ascii?Q?+3ge4vQDaUg3DeVV8LWjRRPhWzCOGjMZwn6zFQXw2aR/F5Gx8Gwwzvg+KxGC?=
 =?us-ascii?Q?USNJc7ahTiqiVkudR6IQxGjfaXGU1FNScFPaXdOmk6nKWH1kdrXLxQOq5hDU?=
 =?us-ascii?Q?Z1/kQAA6+AHd3yL0d/28Od4HPzIaoS8ohqGllSe800M6GhrBgSMmVK66sSj/?=
 =?us-ascii?Q?dz2mYchXYTzNeTixM9Siasta+u7OFSHRnu4jBHQQ/+PbgQzKj33K3R2CXtUU?=
 =?us-ascii?Q?ikWFqu+qqqZL2qnDtJK5wGU9e57eymZjijPZHNVn5/abnSn2THYf3KKDsIxC?=
 =?us-ascii?Q?/rrXoJomAZ4GWvFAnMwSkKVqnENrsp2StG/UeQH9xunsUlljtI7ajqZMnLlu?=
 =?us-ascii?Q?/+VTE4PhQp1B5zdRqW6EVm/dGbSfoml9LoE+JCvI/1+REPU/1LRsESvmNZGE?=
 =?us-ascii?Q?zLTGjVqBb5+DbSCO3OLsmmeOYGD2eyAQkAZ7PR1qtuvh4YEpIp0j4o+VsmFt?=
 =?us-ascii?Q?D8rLjYDvZ+Y4n9HZ5fnUYu9wuzfcreTBvml2f5+aHjhPXVrSZLJeL62kq84K?=
 =?us-ascii?Q?AMSTY7CWbYWYiUDXf7Dz/gr/y8zcJywzfhNw1FYYGxTemzrDaPMT4Jn0TSB4?=
 =?us-ascii?Q?e2KcCflZ/K28FHT4e4hTYcW3MFHflQoiGVhcF/jnScu59fAwSKkuk95dIbiN?=
 =?us-ascii?Q?HXnQOYubco2l3IWXPrNMO+lHsxF8ZCMJYZC+m3kwI/OdEWT2clcCO+aAb7m3?=
 =?us-ascii?Q?UOOwD/unCx6Nw/J3hC8dnSsFLSgz/fIqo7I+Z7CiMabyQC4FTQWPRmINCHUo?=
 =?us-ascii?Q?cPipdRO9rY5KWZrnqZKthVefqf/kVYnxSWg7gKAIc4qSSEK/o0FE?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 703ee54a-681e-499e-1ba9-08df60c02fb9
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:44:26.4117 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4FjR/HtHuGXOGSIENodfrb18sGpXFq8/CRTyv7puFomHt6wc+aGW4xDusdSmU/9scPwRRLUq+ppfVg88Q85QZqMHj3ofECBO/W8buGVGWz9AFd4PSC+dKGokBY3viflf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9669
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 04:55:18PM +0800, Joshua Yeong wrote:
>Add mmc_user_wp(), which sets or clears the temporary write protection
>of a write protect group (CMD28/CMD29), and mmc_user_wp_type(), which
>reads the protection type of the 32 groups from an address (CMD31). The
>protection stays across power cycles until it is cleared, so a boot
>flow can use it to keep an image from being overwritten.
>
>Both set ERASE_GROUP_DEF first, so that the high-capacity write protect
>group size applies. They are built only with the new
>MMC_TMP_WRITE_PROTECTION option, which depends on SUPPORT_EMMC_BOOT for
>the partition helpers that the next patch uses.
>
>Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
>---
> drivers/mmc/Kconfig | 10 +++++++
> drivers/mmc/mmc.c   | 68 +++++++++++++++++++++++++++++++++++++++++++++
> include/mmc.h       | 27 ++++++++++++++++++
> 3 files changed, 105 insertions(+)
>
>diff --git a/drivers/mmc/Kconfig b/drivers/mmc/Kconfig
>index f9f7aa5cf97..c0e0f42e2c3 100644
>--- a/drivers/mmc/Kconfig
>+++ b/drivers/mmc/Kconfig
>@@ -159,6 +159,16 @@ config SPL_MMC_IO_VOLTAGE
> 	  support. For eMMC this not mandatory, but not enabling this option may
> 	  prevent the driver of using the faster modes.
> 
>+config MMC_TMP_WRITE_PROTECTION
>+	bool "Support eMMC temporary write protection"
>+	depends on SUPPORT_EMMC_BOOT
>+	help
>+	  Enable mmc_user_wp() and mmc_user_wp_type(), which set, clear and
>+	  report the temporary write protection of a write protect group in
>+	  the user area or a general purpose partition (CMD28, CMD29 and
>+	  CMD31). The protection stays until it is cleared, also across
>+	  power cycles.
>+
> config MMC_SUPPORTS_TUNING
> 	bool
> 
>diff --git a/drivers/mmc/mmc.c b/drivers/mmc/mmc.c
>index 670e92ee12b..4c96fa8944a 100644
>--- a/drivers/mmc/mmc.c
>+++ b/drivers/mmc/mmc.c
>@@ -964,6 +964,74 @@ int mmc_boot_wp_single_partition(struct mmc *mmc, int partition)
> 	return ret;
> }
> 
>+#if IS_ENABLED(CONFIG_MMC_TMP_WRITE_PROTECTION)
>+int mmc_user_wp(struct mmc *mmc, u32 blk_addr, int set_wp)
>+{
>+	struct mmc_cmd cmd;
>+	int ret;
>+
>+	ALLOC_CACHE_ALIGN_BUFFER(u8, ext_csd, MMC_MAX_BLOCK_LEN);
>+
>+	ret = mmc_send_ext_csd(mmc, ext_csd);
>+	if (ret)
>+		return ret;
>+
>+	if (ext_csd[EXT_CSD_ERASE_GROUP_DEF] == 0) {
>+		ret = mmc_switch(mmc, EXT_CSD_CMD_SET_NORMAL, EXT_CSD_ERASE_GROUP_DEF, 1);
>+		if (ret)
>+			return ret;
>+	}
>+
>+	cmd.cmdidx = set_wp ? MMC_CMD_SET_WRITE_PROT : MMC_CMD_CLR_WRITE_PROT;
>+	cmd.cmdarg = blk_addr;
Data address for media ≤2 GB is a 32 bit byte address and data address for
media >2 GB is a 32 bit sector (512 B) address.
so only account for blk_addr is not correct.

>+	cmd.resp_type = MMC_RSP_R1b;

CMD28 uses the mode selected in EXT_CSD_USER_WP. The function reads
EXT_CSD but never checks the power-on or permanent enable bits. If either
mode is selected, a call advertised as temporary can instead set
protection that CMD29 cannot clear, potentially permanently. Reject a set
request unless temporary mode is selected, before issuing CMD28

>+
>+	return mmc_send_cmd(mmc, &cmd, NULL);
>+}
>+
>+int mmc_user_wp_type(struct mmc *mmc, u32 blk_addr, u64 *wp_bits)
>+{
>+	ALLOC_CACHE_ALIGN_BUFFER(u8, buf, 8);
>+	u64 bits = 0;
>+	struct mmc_cmd cmd = {0};
>+	struct mmc_data data = {0};
>+	int ret = 0;
>+
>+	ALLOC_CACHE_ALIGN_BUFFER(u8, ext_csd, MMC_MAX_BLOCK_LEN);
>+
>+	ret = mmc_send_ext_csd(mmc, ext_csd);
>+	if (ret)
>+		return ret;
>+
>+	if (ext_csd[EXT_CSD_ERASE_GROUP_DEF] == 0) {
>+		ret = mmc_switch(mmc, EXT_CSD_CMD_SET_NORMAL, EXT_CSD_ERASE_GROUP_DEF, 1);

Here..
>+		if (ret)
>+			return ret;
>+	}
>+
>+	cmd.cmdidx = MMC_CMD_SEND_WRITE_PROT_TYPE;
>+	cmd.cmdarg = blk_addr;
>+	cmd.resp_type = MMC_RSP_R1;
>+
>+	data.dest = (char *)buf;
>+	data.blocks = 1;
>+	data.blocksize = 8;
>+	data.flags = MMC_DATA_READ;
>+
>+	ret = mmc_send_cmd(mmc, &cmd, &data);
>+	if (ret)

If fails, should we restore the ERASE_GROUP_DEF?

>+		return ret;
>+
>+	/* The data read from device, the last significant indicate the first addressed group */
>+	for (int i = 0; i < 8; i++)
>+		bits |= ((u64)buf[7 - i] << (8 * i));
>+
>+	*wp_bits = bits;
>+
>+	return 0;
>+}
Regards
Peng
