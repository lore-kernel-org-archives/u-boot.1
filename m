Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93ABE606A329
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:24:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PN4j22u7;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=SP6uYt1U
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 647CC82066;
	Thu, 10 Dec 2026 14:24:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vCscNOynm9hK; Thu, 10 Dec 2026 14:24:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D7D378207B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912640;
	b=MjCyzv2VDKddTb+t6/LIncKA0hNdFZ3EGFiFqOGexQKOn3VI2JcWoV2h+IhOhbxeiKL0
	 79RmCKbUhYF7b0f+RsaXuB56IQCeQpyDVahKQ4DKRB6z56x8bp6FUhyC6fCgYpfuI8K07
	 2+SYUP9xDf15EjSztMZfEVETHlRc4/zXuw6zsXyMePboHxu7PA56fumShSlHnNr2o8fQg
	 gf89xbaEe9sgYtOScn+QyXjIr6t7bfnNjHOPKSHde9aOl82vcKHzkL+qEjvdLSVKxYr6s
	 k91xdW3H2SaUjsgzAU9C8AcapWFkCYWHjHCU4SHwebU7w0mMPaFdThqCFjzNFqlPQFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:X-Microsoft-Original-Message-ID:
	 MIME-Version:X-MS-Exchange-MessageSentRepresentingType:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=F25x8KUztPrZVlXM2skgHN0yTGdT83gAYD5R5RE8qV8=;
	b=Ljhz7prDgWV4a6Ma3z35GNqB+6SxR5uvJ8KKUHK6u/iz0zLyQJaqMbsrf1ETKbZtNVPr
	 6smaW7ruYqBm2iNJzTJMGmy2EVK46Hp+sjlr84Z1z1D98OvP8q+LxFsvLNnaix9eVUlSU
	 UA8KUHiARD0e9On99PXZwsQ1ulEi/p2bEpCabTtVnrfUExEJmkDnqdpX/8V2kaistwHxd
	 Da0BfEq6swBxVsAWlOzQLgw7ywRAgc3PDz6rNha0nhWHmcqg1zmKHkBjTKJejK+6KleX5
	 k7Vqpi/9FuioFVkBoKW6BLysUktTWYoPTy1dlBv1bwsOsBhGlLd/1RyFttPSy4nK1jQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=SP6uYt1U;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912640;
	bh=F25x8KUztPrZVlXM2skgHN0yTGdT83gAYD5R5RE8qV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PN4j22u7UyW1Bdj+WQ5qoayKQIeIQil9zR9emWe7qzXHItbwdyf9hQtQ16fyuLNpY
	 ZvwpUv+bXzj8ytpW/+jPc1chuvGU0Fc6jH4F3x0bln7exCYknN46+mrVyVlioztbsz
	 fX/mROTLW0PmZjnwK88iUxlEpydsC33fwwkDyneKhGti+EPQEpMaS4GMvtcfpz9zLu
	 WfRvfOg7sagYBUNzuV6Mq/5t5oaNmAZfoaNRDeFfasbcvLYtdbRJDIiEev1aKmZh5H
	 qrSjVs3xeHCY4SN14Rr0Y+FemF99nYSUUM3ObqMYtXUqr5ot+gRgJZsid8vgMUPLB3
	 9yp1GhgzZtLfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D7D378207B;
	Thu, 10 Dec 2026 14:23:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 98666762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 89F9881F5C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AqUD8LQUpzsk for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:30:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A778381F6F
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d405::1;
 helo=tyvp286cu001.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=SP6uYt1U
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A778381F6F
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F25x8KUztPrZVlXM2skgHN0yTGdT83gAYD5R5RE8qV8=;
 b=SP6uYt1UUIlh11Lw2wh8QigFuan+NT825cEZ/vDSsxsQmvwnHQRzMDX8u1cTXPBWxoEuGkCutA5HJnKQDPoaN23eR31DZefTfWs8aPTBACRwdWDxi+mjoxhrGigwoKBpPOIGIiI1jkJk90tWSH1sPprqNALJBI4USQizOovqfhvCD5jwtAjNwwCGuovvUingHd6Y/YJqJAePzHdY/+adWuudc2YawpAfMPdt+fkQ4joZa9Mc4dPNOs0+h0xLZSR/u82R67n7x8/cmMuzRRHx6F2S/GWMBu+6jhY/mWN1X8lhzt38vQTaL+p+JFcmwf7pHH3DnjhzxrL+HDgkwQNyQg==
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14) by TY4PR01MB332499.jpnprd01.prod.outlook.com
 (2603:1096:403:702::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:30:07 +0000
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514]) by OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:30:07 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH v2 2/4] rockchip: bootrom: Do not re-enter download mode when
 booted from USB
Date: Thu, 10 Dec 2026 09:29:52 +0000
Message-ID: <OS9PR01MB15774C1AA742F4161D62243C8C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0050.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:3::6)
 To OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14)
X-Microsoft-Original-Message-ID: <20261210092954.158427-3-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9PR01MB15774:EE_|TY4PR01MB332499:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a13ad21-3e18-4b15-32bc-08df56a02dec
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|25010399006|8060799015|19110799012|8022599003|37011999003|260925184616899003|24021099003|12121999013|23021999003|15080799012|5072599009|41001999006|12091999003|3071699003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?ykSL12aiNr5MFmq26JIqg0Aek1iv0YCUXYZ6zKU6ERy5kCBpR/RNgLQje/rL?=
 =?us-ascii?Q?i8849C9SQwLC8xTGdX7Ic7q5M4z5wdHC5BwiCeq6Y4ILPq3x5zeqGU4B2wFT?=
 =?us-ascii?Q?N6uepd+PqiPW1wuHaMa/bXGhiFb3Jc7+LVHWMqjqy7u+Wwn0OZ/hi1eljp0R?=
 =?us-ascii?Q?V3+rRx8PL9uQTxceMUhBFbQ9T0T31uPiabv0Y+Y/mcsvjtyzQrv3YpZ+XhFv?=
 =?us-ascii?Q?D9TFjIWtPkYdB4211pCh07J3zzC0Ib68872gL136fCKsY3Je82SKKzzGI2sJ?=
 =?us-ascii?Q?OG8/m6oSzldRki7TqmFtUEL6EUYEpt1HUzSXwAgsrhHULI/8d3IzKwiivaRn?=
 =?us-ascii?Q?GZ14uY3trndHhQsxZIYkV4qIvHnMqelES8O9YMR1F8vYdwckYFHdEYP+RcQg?=
 =?us-ascii?Q?7mSxI/aGLDfvuAXAXZ5lR1w8vCsZV+UGXxRdiaKR8VP/Qinumgl6+9ETMXmp?=
 =?us-ascii?Q?WteWen2Om3A7hfz/q89lSu8FX5euNsDm0dVlaHHpvz93Fehs1+gI2ndpoYv+?=
 =?us-ascii?Q?D6En6CBJMJlwBw99C0ZuzKgXItTc1HoLt17MSqWT9Ceyndw6rYGePCJwnQgD?=
 =?us-ascii?Q?ewVYtZjMTeIYAD6tZ14PkDIAYJKfLUhzDx/xwEiWF2JqQMqf9OgWGAnrz/wu?=
 =?us-ascii?Q?vfdc51SgSNvHW6fO+ovckpBMRXnrvGN9mGslaSiLcOdTvZicFANvMy0KJR9Z?=
 =?us-ascii?Q?2oYeARN6oKUl6SUKdXjgyVk5LjquZJ2SuKcVJBLCe5XAYeKMk068v9ttNvTV?=
 =?us-ascii?Q?M7YYiw2+Y4qpwmNk1BxXEGYA5k/oXldQr0sPKswSx6fxJ1+FvnrV9Lpa7ux6?=
 =?us-ascii?Q?SgOQsDTA9kD4jkUv0BXEfz1aErKEZS3Tb0hxiyY+27jupf9Rxc2ugxG+FTu2?=
 =?us-ascii?Q?cIc7jNYu/UDtHrGU6CRO7TqIOMH0pw+d7BG/sjzBRhNBrxf5jhzvkHj7mLJK?=
 =?us-ascii?Q?Y6Sb1E8fibAxoQy5vVinFpu8w5jlB+aMp+/35hiae12kHvLN5yCgTNfz2UJ/?=
 =?us-ascii?Q?hwwDYQe8uIYPg31dA95mQJjPj0uPJKi2e++4IkzqbTvrxU7KWnmaDawqPbIL?=
 =?us-ascii?Q?pZzNpIkSzOpEeOkvVyuOfP98AyyDVw=3D=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7hlTsYiS6qfUg9/leTex+vzIzdr9i4I99ucSBHPZnQvE586YNkjknSh+h3eM?=
 =?us-ascii?Q?LXYgtwAj0pL/0o4+JbYKLhNDfdu6AEpJDFrFrhSoohX2/nYJnfS43LrRdYad?=
 =?us-ascii?Q?tgNi1X+N7x9uti6Pwa0oKh8PGbNlMiQDVZCY11beGcNo2+EvNjF3isZy6voO?=
 =?us-ascii?Q?ErfsAnN8rWlIVKK0dJzHxVN2XGkDnBTlGWkPzxqe1EBCRn/kGC59aVrvKAV3?=
 =?us-ascii?Q?K7FwTOmD/YQre9nS6oXamygsoQzTHkfTJ+8pVFmoEEpi6l6InedSx42eU18H?=
 =?us-ascii?Q?IQL2KVC0ca8Le8P33poSAp7gSB6KOTLgc5UD2Rshn0ID0GQha99VaifV94PB?=
 =?us-ascii?Q?edM3RCDxvOvPzgeyxDjrsO4cpJawoHnJ1jjlFClrSTKlWJ20iGqcQuQ3HQfp?=
 =?us-ascii?Q?hESQd+w3EwzHsYLUYJ9wj5Xma+0ZjxEJgr7hCVLecUmUqSClKps6MwkQocUU?=
 =?us-ascii?Q?skBzG0jSblTOCe3NoJX4e2PARp4u/YIIDWG8O8V4vGsh+c3Nq3MycotFU5FE?=
 =?us-ascii?Q?9WCyPh3zaUyDihrPdOHo+L+fT1kMmvuq2iZzb3/4ilzaL5OC4p0/sEG+SFqa?=
 =?us-ascii?Q?/pH5kjhLtnHrCDUfhQMw5NyHf/Y7I1MZu0pfiqzWFYRJpL3M7QOAFLW+5wHJ?=
 =?us-ascii?Q?B0gJ9KpS7FYZ3bsDS/stkUgbdnjZQZ+suFmhzecGFb3kXrYZZDIFf8TOliJf?=
 =?us-ascii?Q?BC763vwPtwiBs5ZdB6jwozoh84pe4Gu+PcmRw/omV8wFv0+HZyEmqKDPblZ0?=
 =?us-ascii?Q?hJ/LTH6Mr+oB9AzbKhAcXJ3rIvtqAEWqUYXtKlxiV+XZ+WGAlPAPn2aweuMi?=
 =?us-ascii?Q?aNUgDeiv5UNrLw0F4Ap05rpX4qX/KcJa7vDEK5M5Mgb/xmy8BfQ9OCAM/vAQ?=
 =?us-ascii?Q?U6Kxqj6FDuE27jEc5a3lq+XPS8rrmrAJyY3G2v1Ek0wLaiZgda71JmPtg4rN?=
 =?us-ascii?Q?pggRCWp30l7xo1RCcTtlDZCRniKWPrzr1tFYFi3kyEXFzeqC0chmlGdiyKOO?=
 =?us-ascii?Q?gY3nEIsC2pJ4q+7UKddLGEbzUFS2AhIghXcZc9OPGIJkCEOxjno1T3cdx9As?=
 =?us-ascii?Q?g1ms7jNsKfDvivAKZnA2jXYfT5Co0+10WgbVrs2/5kU4J3nc+xfq32HbQjfr?=
 =?us-ascii?Q?b6vA6S0exRmLzVf8RJmC/nmU32NpItnB87tAJWbA4aCjpacIWZoEa5UQmxXs?=
 =?us-ascii?Q?06R7Fat9q/cPDsJ9FYMvU7p5PT1YiLa2EWFaAQG+itPr7gJSWg3T+Z5HxZ9X?=
 =?us-ascii?Q?1Ip4fAD2JvrDOP0TMgttV1yvkG7k3eHASKub3c+VXx08d/IcFbkpCoYuz/TV?=
 =?us-ascii?Q?vFDhGSd7aKYYIHp/ILs9C3Hbu6wyNiJXsnoz0YbF/PcMJeR3BkgkbU7z5qbs?=
 =?us-ascii?Q?uAoHUbUoB5p6d+R9je63IWlAp3AIjcRCCOGRU1uF4tp0z9zLIdGtVvUVVEfe?=
 =?us-ascii?Q?Fr1IBul9DLYiPj7TGgi5rbh153sbGgNx2FPh5jq0Gg1WKtk7kkoyNQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a13ad21-3e18-4b15-32bc-08df56a02dec
X-MS-Exchange-CrossTenant-AuthSource: OS9PR01MB15774.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:30:07.7795 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY4PR01MB332499
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:54 +0000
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a board enters Maskrom download mode via warm reset (leaving
BOOT_BROM_DOWNLOAD set in CONFIG_ROCKCHIP_BOOT_MODE_REG) and an external
TPL does not clear that register, an SPL payload subsequently uploaded
over USB (0x0472) sees BOOT_BROM_DOWNLOAD in save_boot_params() and
immediately returns to BootROM download mode instead of continuing boot.

Clear CONFIG_ROCKCHIP_BOOT_MODE_REG as before, but skip returning to
BootROM download mode when the BootROM bootsource ID indicates the
current stage was already loaded over USB.

Move read_brom_bootsource_id() from spl.c to spl_common.c so bootrom.c
can share the existing bootsource decoding in both SPL and TPL. Return
BROM_BOOTSOURCE_UNKNOWN when CFG_IRAM_BASE is not defined.

Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
---
Changes in v2:
- Move read_brom_bootsource_id() from spl.c to spl_common.c for sharing
  between SPL and TPL, with the SRAM read guarded by CFG_IRAM_BASE.
- Use read_brom_bootsource_id() != BROM_BOOTSOURCE_USB in bootrom.c,
  following Massimo Pegorer's review.

 arch/arm/mach-rockchip/bootrom.c    |  2 +-
 arch/arm/mach-rockchip/spl.c        | 16 ----------------
 arch/arm/mach-rockchip/spl_common.c | 22 ++++++++++++++++++++++
 3 files changed, 23 insertions(+), 17 deletions(-)

diff --git a/arch/arm/mach-rockchip/bootrom.c b/arch/arm/mach-rockchip/bootrom.c
index 1db38546..4e5f87b3 100644
--- a/arch/arm/mach-rockchip/bootrom.c
+++ b/arch/arm/mach-rockchip/bootrom.c
@@ -51,7 +51,7 @@ static bool check_back_to_brom_dnl_flag(void)
 		boot_mode = readl(CONFIG_ROCKCHIP_BOOT_MODE_REG);
 		if (boot_mode == BOOT_BROM_DOWNLOAD) {
 			writel(0, CONFIG_ROCKCHIP_BOOT_MODE_REG);
-			return true;
+			return read_brom_bootsource_id() != BROM_BOOTSOURCE_USB;
 		}
 	}
 
diff --git a/arch/arm/mach-rockchip/spl.c b/arch/arm/mach-rockchip/spl.c
index e989c148..f3fb3d64 100644
--- a/arch/arm/mach-rockchip/spl.c
+++ b/arch/arm/mach-rockchip/spl.c
@@ -17,7 +17,6 @@
 #include <asm/arch-rockchip/bootrom.h>
 #include <asm/arch-rockchip/timer.h>
 #include <asm/global_data.h>
-#include <asm/io.h>
 #include <linux/bitops.h>
 
 DECLARE_GLOBAL_DATA_PTR;
@@ -33,21 +32,6 @@ int board_return_to_bootrom(struct spl_image_info *spl_image,
 __weak const char * const boot_devices[BROM_LAST_BOOTSOURCE + 1] = {
 };
 
-__weak u32 read_brom_bootsource_id(void)
-{
-	u32 bootsource_id = readl(BROM_BOOTSOURCE_ID_ADDR);
-
-	/* Re-map the raw value read from reg to an existing BROM_BOOTSOURCE
-	 * enum value to avoid having to create a larger boot_devices table.
-	 */
-	if (bootsource_id == 0x81)
-		return BROM_BOOTSOURCE_USB;
-	else if (bootsource_id > BROM_LAST_BOOTSOURCE)
-		log_debug("Unknown bootsource %x\n", bootsource_id);
-
-	return bootsource_id;
-}
-
 const char *board_spl_was_booted_from(void)
 {
 	static u32 brom_bootsource_id_cache = BROM_BOOTSOURCE_UNKNOWN;
diff --git a/arch/arm/mach-rockchip/spl_common.c b/arch/arm/mach-rockchip/spl_common.c
index 208cd22f..649911c5 100644
--- a/arch/arm/mach-rockchip/spl_common.c
+++ b/arch/arm/mach-rockchip/spl_common.c
@@ -3,6 +3,9 @@
  * (C) Copyright 2019 Rockchip Electronics Co., Ltd
  */
 
+#include <config.h>
+#include <log.h>
+#include <asm/arch-rockchip/bootrom.h>
 #include <asm/io.h>
 #include <linux/bitops.h>
 
@@ -13,6 +16,25 @@
 #define	TIMER_FMODE	(0 << 1)
 #define	TIMER_RMODE	(1 << 1)
 
+__weak u32 read_brom_bootsource_id(void)
+{
+#ifdef CFG_IRAM_BASE
+	u32 bootsource_id = readl(BROM_BOOTSOURCE_ID_ADDR);
+
+	/* Re-map the raw value read from reg to an existing BROM_BOOTSOURCE
+	 * enum value to avoid having to create a larger boot_devices table.
+	 */
+	if (bootsource_id == 0x81)
+		return BROM_BOOTSOURCE_USB;
+	else if (bootsource_id > BROM_LAST_BOOTSOURCE)
+		log_debug("Unknown bootsource %x\n", bootsource_id);
+
+	return bootsource_id;
+#else
+	return BROM_BOOTSOURCE_UNKNOWN;
+#endif
+}
+
 __weak void rockchip_stimer_init(void)
 {
 #if defined(CONFIG_ROCKCHIP_STIMER_BASE)
-- 
2.56.1
