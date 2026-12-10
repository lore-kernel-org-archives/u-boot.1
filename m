Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64ED2606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=D9oLbr41;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=tnUqjlKO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F94E60B0E;
	Thu, 10 Dec 2026 14:24:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BGscp4doZltA; Thu, 10 Dec 2026 14:24:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 67E0F60AB4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912642;
	b=YFu0WwsZvEOxKMx3HUl6ejo7ufrWx2mG8WcsU7dlv9emxdq9CxxvPmAPZqKzdcEvzlPK
	 FQXXtKbECjVM52wG6cQM4rpU2hx/UzeGTGFUkIpPs1PWFavdoOI2rdVKLqytwhOhgjSWz
	 nGOAuTVMDfX2o5WYT5oS511JN/3DJSeeNVj59FxTi1nkhCmK1KlSoHZFlfW0JuRWw7Mo0
	 d1snByf3cI1ZsoQdrfm7LFoCusNJd935b0UMjF1SeHZz1HTf+5yQNVk69tWvPe7wYeQoe
	 kbkQkSg9UaTpHF0euvRdhlTkAuvnTWWpz289MS7L5EU5/uxPpk2cmXqTbsAEvUXBktQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912642;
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
	bh=B60NbWBnk97Un2bMXWYTn4UFipnyu1Bun5kjAoUxmzQ=;
	b=NZYvPs0/cY9q2Oqmz0s6dkma8DEkG9pC+zoAEmyTdHopnng3vh7EJrWFzcNJ5UKgBtD8
	 iz9q4yPW3L+2/DIdgA5C9kwq10NiZQYU8XhhMyKjKbDjbfqtbZCBhNf3e1YlxUcHjM6bw
	 jhVLEfy0XZMBHhXZrB46f7SIxd3t5/miwaNgVRqzHck+1DRYBBi1ne2X0vzN7SrVn7TPk
	 gjYqkH6+f38kEgMqSJkUaxdqAaDti+ijSyw+kMi95DPcqAc0xR/dcBqX2Uc/DCY9Pu4a+
	 +C7RtWW2RtEVG6xGNBV368Bn7X9bC345LHWVOzh/EKzv1W1D+wYLnNa+CEue9bcUxvQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912642;
	bh=B60NbWBnk97Un2bMXWYTn4UFipnyu1Bun5kjAoUxmzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D9oLbr41+8Ylbi2my1URXvqAzZSFNnpwGlcNsUAnrbSH37qPXoiIaF8ZVRBcDjNn6
	 ngSfIcu1+6svYe+aw26yYLrARg9/RfzXiOU+/5pn5wbUmhDb3VqElIRIfJO1c+EFWT
	 GAYpc83WRMW7pUjLNeVsswB4ZZRMeIa0pl0WBIiXbfXkUSqxp/ryAsi9iBowExTKyU
	 8z3A5hhcaFTY0EzrkRzrDmtVuStjM25yovBYZIElVsLnNQMtvnr7YWWLH3htC0P9e7
	 n4q02b9eIAzbSwSYGlk9CBxWG1rp0AT8+N1UH4GCBsEO+0wrXPvq72AM44E+6rlAVL
	 m3jok1uOwhmwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 67E0F60AB4;
	Thu, 10 Dec 2026 14:24:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FEBD762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 72D5B40384
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ajYluea3bOb9 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:30:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A8AF040071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d405::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d405::1;
 helo=tyvp286cu001.outbound.protection.outlook.com;
 envelope-from=zhang_jia_ming@outlook.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256
 header.s=selector1 header.b=tnUqjlKO
Received: from TYVP286CU001.outbound.protection.outlook.com
 (mail-japaneastazolkn190110001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d405::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A8AF040071
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B60NbWBnk97Un2bMXWYTn4UFipnyu1Bun5kjAoUxmzQ=;
 b=tnUqjlKONsgRLujuS2XOvY3/iOk3Oc5iTeYdBDbbrSX6Lagx0YA6VHaEBHhoMd9nlUglfujPnCuSKBeDMENv66d3KbK3SQXPA+shSXzetYhrXsfRkWWGltmVnaghUlniI9ZlIUt1ho1esjpssF5+XzqoyZpmdqUZLBANo5CLlBZjk8SZljNY6tvSYbIXNGjt+kojne4Actm93acGl3x9ZnVD/X9Pl4Fp4SY1kuVivdGPY9Zile9nNfHQAAbgmjvmtRykQSl8Q6W8ldmtNWSzXk8R4wepxACsBWEehRzpAgUzxYfn8xzmDVxQNuNc3U/ssflTz9GDTFF6ye7pC7ZQRA==
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14) by TY4PR01MB332499.jpnprd01.prod.outlook.com
 (2603:1096:403:702::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:30:09 +0000
Received: from OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514]) by OS9PR01MB15774.jpnprd01.prod.outlook.com
 ([fe80::4040:98ed:caae:d514%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 09:30:09 +0000
From: zjm54321 <zhang_jia_ming@outlook.com>
To: u-boot@lists.u-boot-project.org
Cc: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Quentin Schulz <u-boot@0leil.net>, Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>,
 Kever Yang <kever.yang@rock-chips.com>,
 zjm54321 <zhang_jia_ming@outlook.com>
Subject: [PATCH v2 3/4] rockchip: rk3308: Configure WDT and TSADC to trigger
 first global reset
Date: Thu, 10 Dec 2026 09:29:53 +0000
Message-ID: <OS9PR01MB15774AFC6849D2D8D69D1CDBDC9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
References: <TY4PR01MB1577709B08E0BD871323F505BC9562@TY4PR01MB15777.jpnprd01.prod.outlook.com>
 <OS9PR01MB15774348DD5A1374C5BF66B25C9542@OS9PR01MB15774.jpnprd01.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0050.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:3::6)
 To OS9PR01MB15774.jpnprd01.prod.outlook.com
 (2603:1096:604:3d5::14)
X-Microsoft-Original-Message-ID: <20261210092954.158427-4-zhang_jia_ming@outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9PR01MB15774:EE_|TY4PR01MB332499:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ddf7995-ab40-46ed-4ad8-08df56a02ee7
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|25010399006|51005399006|8060799015|19110799012|37011999003|260925184616899003|24021099003|23021999003|15080799012|5072599009|41001999006|21061999006|40105399003|3412199025|440099028|26104999009|1710799026;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?G+tnAlTUdV2eS09kx/GdMlVwjqeErFrbLOzSK7lapGPHlAwZx611lMMsZ/b2?=
 =?us-ascii?Q?vo0P+QxWSDs21oINzLZ0YBXTt9LeFx48oyfq1//pUaiaYQ+V5DLdUhS0evpa?=
 =?us-ascii?Q?V6nTn3PpVKunAqY6vnfUDtUVy6sbOf0f8yvUENNVjZXBiug3l44YPs2DJA9H?=
 =?us-ascii?Q?CW4PTdI5ntSTNRV1scdTu1jDpz1jssLRVKnyQZDgxr2EJhpoPL9Ap+j1AHBX?=
 =?us-ascii?Q?YkylQ68PlWQfSBkitz8GFMAAjGfioUKkzWG0XZpnD+RyA6Saxr73HfwfhG0j?=
 =?us-ascii?Q?k0GhgD6KRzyhGVorZC0jFB8yzE/eBnh0JXrHx1CtvJVv/ZyjVBTlHrpbVDHH?=
 =?us-ascii?Q?5hYrwSjyDK//KuhEbeci3RvXzIbPgQMh8cFOSVT1ODd42iAr6ZwVELe5NzW6?=
 =?us-ascii?Q?8odKw/Gs5vJ4TMSl2N5gl/AF8cSJVohAY3qOERArOSpxdPHYsI57ByQtwp1G?=
 =?us-ascii?Q?xUrp5RT0ZcxMGJtfCcDWp0XNIOAQi7MufaT5ILE7dPIN9xSgloMtWYi1aMfU?=
 =?us-ascii?Q?MJgiVOVR6EJvnge/DgrwaY66sF56gYuw7+6/iTwZFxTlNJ9tvzUllt1ks1zE?=
 =?us-ascii?Q?A3vgi3272b/LcmZW1cj/oI8XxGYGP5+fHwru0wrGCKjLkavZq5RJ2FNNrgt4?=
 =?us-ascii?Q?Mn3H4bDLd0fWzirdwOgoP/If8+wFC6g0jt9ngWIL6CiL1Vvi21ccfjVXdEII?=
 =?us-ascii?Q?JC71ztiigCWlbLyyGulNTeACn2TpzKvE9T2q5rjkRPZ1/wPiAGwsRInuZED9?=
 =?us-ascii?Q?Zo3HVi7ScFjI7PR8Pacrppl2GxKJopD6ivezaC+To8KOXtHZ8JReRwpua5mX?=
 =?us-ascii?Q?ekSoZY2hgzcLju9z3/5bbKCTmodKs56Ka987Ee54Ds1j8OCuUET54H1zpDIg?=
 =?us-ascii?Q?bB/ZPuv5sEYIoqR1eXqoljSWW7g9ApVLB2t0stsVFKfNqly/xF7MFctFk1EN?=
 =?us-ascii?Q?GHbPvmd/YY69FM9KirGo3cXsjjBFlDKccR+9GZU4cGoiAbpZLbDMKYN2ZvlA?=
 =?us-ascii?Q?+WdBZAEfaSc0TU+52Ud3ex/Py6/Gj4URlEUyQfiohVG7B7STQ9f3wJANkzMl?=
 =?us-ascii?Q?5VhN2mEK?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ZUAufJmJ6i0cPg3CKl0IOl5ACEkmh9B/qBkhsjBYZuHmJcDxjeDXXj1+RRee?=
 =?us-ascii?Q?y/wc8hc4MjexhfSNrFwIuFacHTDibkuiUSgbgH3yod/Ve6xUSVGPLetF3lun?=
 =?us-ascii?Q?mTpAliSmuIF/hD2dC1J9IlV4J32ByZTpUx9lVh/S9jiq7A3UBaOVYgLeWYzU?=
 =?us-ascii?Q?TF1XZjI5qWWrw4WrhZ9KqBtS93EfU9GQTc/jG4a0l8VYXTG1xJo2X0JgddV7?=
 =?us-ascii?Q?581wanKfYNVpdffRc8e7FsolpkUo/xK+fhblVDWTOD3SbmhaRVqPcCQqXGPP?=
 =?us-ascii?Q?BMTjq/slUb68SJ6xUQTAptPlPb/+/LAFqfn3LcDGjXM1qMBxbiDC9tuzS+X5?=
 =?us-ascii?Q?0iNgopuPly6fRcTYq7cJanzrUyE7tO6j6ao6bqPFA1fD3m+z8CNsjQl8khr2?=
 =?us-ascii?Q?gVPgNWgp9223Aibd028wHFy9wOz1JOUntb4oRiIEIm58q/a4Opv16UyfG/nj?=
 =?us-ascii?Q?QNolVO019RKeNztpDvDTtsvaC4H5CxJdcK9I4xZqUKBDMFk5UNG2pyb5U+Th?=
 =?us-ascii?Q?0CjUwDIWdTb2nG7g0PhiqbevLvoKME19uVvtGuJ26FTBSYQHcPiC9fUpXAGv?=
 =?us-ascii?Q?OJR29OvaRxKv39w7BhRPNksJ6SrVCdYA3pQ0kfB4xKLkzbLRLt75FZ2l1Raf?=
 =?us-ascii?Q?nL2rVUz02ogdc1Q/LnhXHsrkgz2O96clYweGieprojI4P/IiL0UIG+7L3ByT?=
 =?us-ascii?Q?nWPhabK2Z3xZKTinnC112D60VxlSmHOUX+3PaiQH4YKsKaUro27MSOvTX22G?=
 =?us-ascii?Q?8pZ0HF30rtaMcWchEq32/+iQ18CXcU0l69BsdlVfrvwZYkj8ag46xJGQ3Vfr?=
 =?us-ascii?Q?JSb2DNq4h+zsEa7qnJr7PFOTT5yqRRulqvmASLJ5w9MtCzl0eRjVEwdpayFw?=
 =?us-ascii?Q?UGpG/aptd4GLMQLRY0n+HooceAm+nYPDZ/XMPuvp/2xH7pytxsVRkCNR7TOM?=
 =?us-ascii?Q?7tDfVOZcuFVQEXVVDb9PXVAzCvgvlaJaQM4lYnIL2Av879T/OuWdGBHocoph?=
 =?us-ascii?Q?msIr3jMxbnlBcvEzgGjhevk7G6PLGtlpy423Wd9mD8lK1toEjmmVSjbiy4cr?=
 =?us-ascii?Q?rWCrm9VOo3g/UOmz+sHbA096/KOu/53RqjWSxU7PQhp8jpvSkFCKCB1ztXae?=
 =?us-ascii?Q?3vQKxW6T0Ziacto/2Jm34zjMMkbNajd3ZXYVKMPnqdXLY9SA5OL0I+JaJOL1?=
 =?us-ascii?Q?Oure01zQyKuhEyvWoljNjQuFfbY4UI02wmIf2NP0Z0AQ1cquDkwTp23EaRqj?=
 =?us-ascii?Q?Cl+g8JnVmh2R1Ig7KXPks1REJkv6Vxom2omdCqBK7QXBNeiCGhz4ZT+qx4OK?=
 =?us-ascii?Q?CfuGjz/pUpfw84FyHe0PcfTctP9wh5fJC8Nkzrgr775T5vT+QvG7KzyemTEy?=
 =?us-ascii?Q?dnrucENHtSXwD6XczsiadS1y75fxt/RwYQ5P3woX7uEUEbEgVw5RFM3v0ghv?=
 =?us-ascii?Q?tEDHeMcVe/XTUgLZm99nTfeJtqKABGDLGtP2xmY+/QaGTO2VC7Y22A=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ddf7995-ab40-46ed-4ad8-08df56a02ee7
X-MS-Exchange-CrossTenant-AuthSource: OS9PR01MB15774.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:30:09.4793 (UTC)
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

Configure CRU_GLB_RST_CON in arch_cpu_init() so both the watchdog and
thermal shutdown trigger a first global reset, matching PX30 and the
Rockchip RK3308 vendor initialization.

Define the WDT and TSADC reset controls in the RK3308 CRU header and
use the named masks and values instead of a magic number.

Signed-off-by: zjm54321 <zhang_jia_ming@outlook.com>
---
Changes in v2:
- Use named WDT and TSADC reset masks and values in the RK3308 CRU header,
  following Massimo Pegorer's suggestion.
- Drop the redundant inline comment.

 arch/arm/include/asm/arch-rockchip/cru_rk3308.h | 10 ++++++++++
 arch/arm/mach-rockchip/rk3308/rk3308.c          |  9 +++++++++
 2 files changed, 19 insertions(+)

diff --git a/arch/arm/include/asm/arch-rockchip/cru_rk3308.h b/arch/arm/include/asm/arch-rockchip/cru_rk3308.h
index 091ae82d..38dda1fe 100644
--- a/arch/arm/include/asm/arch-rockchip/cru_rk3308.h
+++ b/arch/arm/include/asm/arch-rockchip/cru_rk3308.h
@@ -134,6 +134,16 @@ enum {
 	APLL_MODE_SHIFT		= 0,
 	APLL_MODE_MASK		= 3 << APLL_MODE_SHIFT,
 
+	/* CRU_GLB_RST_CON */
+	WDT_GLB_SRST_CTRL_SHIFT		= 1,
+	WDT_GLB_SRST_CTRL_MASK		= 1 << WDT_GLB_SRST_CTRL_SHIFT,
+	WDT_TRIGGER_SND_GLB_SRST	= 0,
+	WDT_TRIGGER_FST_GLB_SRST	= 1,
+	TSADC_GLB_SRST_CTRL_SHIFT	= 0,
+	TSADC_GLB_SRST_CTRL_MASK	= 1 << TSADC_GLB_SRST_CTRL_SHIFT,
+	TSADC_TRIGGER_SND_GLB_SRST	= 0,
+	TSADC_TRIGGER_FST_GLB_SRST	= 1,
+
 	/* CRU_CLK_SEL0_CON */
 	CORE_ACLK_DIV_SHIFT	= 12,
 	CORE_ACLK_DIV_MASK	= 0x7 << CORE_ACLK_DIV_SHIFT,
diff --git a/arch/arm/mach-rockchip/rk3308/rk3308.c b/arch/arm/mach-rockchip/rk3308/rk3308.c
index 6916f1a2..4e0f7470 100644
--- a/arch/arm/mach-rockchip/rk3308/rk3308.c
+++ b/arch/arm/mach-rockchip/rk3308/rk3308.c
@@ -5,8 +5,10 @@
 #include <init.h>
 #include <asm/armv8/mmu.h>
 #include <asm/arch-rockchip/bootrom.h>
+#include <asm/arch-rockchip/cru_rk3308.h>
 #include <asm/arch-rockchip/grf_rk3308.h>
 #include <asm/arch-rockchip/hardware.h>
+#include <asm/io.h>
 #include <linux/bitops.h>
 
 static struct mm_region rk3308_mem_map[] = {
@@ -33,6 +35,7 @@ struct mm_region *mem_map = rk3308_mem_map;
 
 #define GRF_BASE	0xff000000
 #define SGRF_BASE	0xff2b0000
+#define CRU_BASE	0xff500000
 
 enum {
 	GPIO4D3_SHIFT           = 6,
@@ -123,6 +126,7 @@ int arch_cpu_init(void)
 {
 	static struct rk3308_sgrf * const sgrf = (void *)SGRF_BASE;
 	static struct rk3308_grf * const grf = (void *)GRF_BASE;
+	static struct rk3308_cru * const cru = (void *)CRU_BASE;
 
 	/* Set CRYPTO SDMMC EMMC NAND SFC USB master bus to be secure access */
 	rk_clrreg(&sgrf->con_secure0, 0x2b83);
@@ -146,6 +150,11 @@ int arch_cpu_init(void)
 		     GPIO3B3_SEL_SRC_CTRL_SEL_PLUS << GPIO3B3_SEL_SRC_CTRL_SHIFT |
 		     GPIO3B2_SEL_SRC_CTRL_SEL_PLUS << GPIO3B2_SEL_SRC_CTRL_SHIFT);
 
+	clrsetbits_le32(&cru->glb_rst_con,
+			WDT_GLB_SRST_CTRL_MASK | TSADC_GLB_SRST_CTRL_MASK,
+			(WDT_TRIGGER_FST_GLB_SRST << WDT_GLB_SRST_CTRL_SHIFT) |
+			(TSADC_TRIGGER_FST_GLB_SRST << TSADC_GLB_SRST_CTRL_SHIFT));
+
 	return 0;
 }
 #endif
-- 
2.56.1
