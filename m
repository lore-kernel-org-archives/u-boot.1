Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BDE606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 11:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RuTmBxv8;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sUFHUIEr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 873046100D;
	Fri, 18 Dec 2026 11:46:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XW6YvDkNDugm; Fri, 18 Dec 2026 11:46:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D178160FF9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797594410;
	b=CkopiGETU0dUsep03CShwCyg4yg3Eczb264A7xyOJ7GN4T80mzymOhbOHIXPK/yAIq/b
	 yAypn+i/hIs1IOrh3Vyc8hJn+hzdda09QmG6+7V/e1LWJUNyE6DgnFUqUE+Sn+9kYhhpx
	 DZ+IAkCDtcN8ygtF283+95tZ363hKPdI4+H0sy5Lz9IHuqa9Snz9LrwGFOpJwD1R4JCSO
	 ywGRq7qAFQxNqaQJXjgPHFe+IAnyZGDL7oi7nqIF+95Bek0PxFbeqxe48hnqBRYncguRR
	 JBFdOS/hUV955lSwbOvGsSISOLbwImLxi8Q9aBKOJEo95kLbx+GkMJ3DC/dVvuiP3ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594410;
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
	bh=jvhXw5ek96hVlWs/1i7+CQz2b0RqhfMPfEwt8t0uIYY=;
	b=kDLLpUFJFSs+bDnojq1E08cdn+DHlIayiAVyEUruP+YDU1zUrDOqqEFiaBeBuIvcjlrb
	 kc9K2JQdJg4phSW6nWEDzpFx4BqY743CycNB1EXxYUp8839TJX1NerurVnYikeugqqzX+
	 QbenVqZgTzFJKycozzpyZBJwgF1+dWLWniRfJpamkLeUSp2+MQ/4o0/9FMaiHZxUXbjrH
	 UcEUaSnYDopCFO5lSnkUqs4W3bXVzW/bzGrarQVyrhbff6RRkPn0EToDJ6xdnahSPC+D0
	 b7U8TlVLLf6S3Tb7ckxjANCSEeQyhEkJdboVrwDAZXxjJ3I84E8HkBnPmanAu1gcNtQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sUFHUIEr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797594410;
	bh=jvhXw5ek96hVlWs/1i7+CQz2b0RqhfMPfEwt8t0uIYY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RuTmBxv8tBKSL+mqHHEBZJYhAvCY7T4xva+84ClmjC/q40GPbhrUDo95ZVzJ1ke/F
	 radK9yfuJ0DtKfdfVKk4QAJteTCXTSKQ+ycmt3eorVpBB0LorvtEbbll4fEbDdrrQp
	 LRNPRCc1slFYnnDk+q+oZQttNAryq1PDVyJwSQ1Jtr8PQutRaAXi4OpYtbiA3tsdmv
	 h1GHjK/xI9XWdEQJuIVQf7KUC/4V0G7dv1SkyVs385vsAMVAtg2omz0K0GQQ3IPeqa
	 21UCpMxeD0QvDYRC3NrmdxtQxiigjTnVEQ4vIn7uQoXobXJjJnffvFuh3wgpnmWDor
	 +l77GKWKptGtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D178160FF9;
	Fri, 18 Dec 2026 11:46:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C48F9D3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B6AF060FF9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 77MRNpLZHe1H for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 11:46:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E58F560FBD
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c202::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c202::7;
 helo=gvxpr05cu001.outbound.protection.outlook.com;
 envelope-from=ye.li@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=sUFHUIEr
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c202::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E58F560FBD
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 11:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jvhXw5ek96hVlWs/1i7+CQz2b0RqhfMPfEwt8t0uIYY=;
 b=sUFHUIEruLzAZ1a7L/A8ZtsMcfg5aZ4nZ+6vOEjGsxiO4+rugpHOsFvLtxwAuSPs4ObMGGD9sh1MTwDl32PEjyRW5QT3cRPfTbIhJQ5+i8vw5LbQT5KQH7Ix8igS6hIU7053ucyKqxoF7o4aHufJU9XUwfP4W56jJjyOVUGeAJH+F2HafcFMyk0TN1jZVaJIIu6+DGz2oyNMos0V/3LuFsRpQkU866eWIBYlSowxk/f1fXCV8BNXBaHwx6Mju17mbWoQ5f2T/OT+L5A6r1aRH8AYIkkjNGmi+Sisq8trrC2uBHRMBTtl9LlnGwSOtK/SGRg5LkXjwoEXVcGFaizKfQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com (2603:10a6:208:c1::16)
 by AS4PR04MB9386.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 11:46:43 +0000
Received: from AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592]) by AM0PR04MB5121.eurprd04.prod.outlook.com
 ([fe80::da59:a278:1b1a:4592%5]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 11:46:43 +0000
From: ye.li@oss.nxp.com
To: festevam@gmail.com,
	u-boot@lists.u-boot-project.org,
	peng.fan@nxp.com
Cc: uboot-imx@nxp.com,
	alice.guo@nxp.com,
	ye.li@nxp.com
Subject: [PATCH 7/7] board: nxp: imx952_evk: Enable XSPI driver
Date: Fri, 18 Dec 2026 19:51:07 +0800
Message-Id: <20261218115107.3519034-7-ye.li@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218115107.3519034-1-ye.li@oss.nxp.com>
References: <20261218115107.3519034-1-ye.li@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0036.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::20) To AM0PR04MB5121.eurprd04.prod.outlook.com
 (2603:10a6:208:c1::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB5121:EE_|AS4PR04MB9386:EE_
X-MS-PublicTrafficType: Email
client-request-id: 700756f2-da65-4b77-b3ea-c58d126af1fd
request-id: b988ec78-b783-4ba5-711c-08df5cfc9679
X-MS-Office365-Filtering-Correlation-Id: b988ec78-b783-4ba5-711c-08df5cfc9679
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|19092799006|376014|22082099003|18002099003|10067099003|261021121427099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 3qmHYXNK63q7yDicjXmReC8JO8kpGmn/jmNoSMxf45Yhn199s7TMnd6+7AD9faSql4E+fZejF14LIam7j0xM8VJqH3vFHQSFCSgeUJXAOCshNiWGH8eFQXBnvUzKrYbjHu+DBiD+Y9EeDVgKmETp08VVMYdsDJT1xxEZqlLFC9aE8Gk9amqBUot8fUAa6hWYvFRUaLqtZtW1o4NMyr2p7sPyeSNZWdxoNRXirrJtwU7jgE2vhfAHPiXw+fznKtmTKVv5BP47O3VkvE6n0aFm6yl5CNjMZGFRuc6XMY4fnetP9oBw2WWaPRgeONlJCK/G3xWWfbXM3Fvsnj0d01q+sYVCICRfrD4oNkBYPqZpiuswKVi/oT3wDrzPtQK4rKF89PksOWh2h5/zZoIIR5rf9nYuRbABAJhcEIckop7VYVRIc2T+37rJ/Ka1Bvvu7egr5wNhe8aggfc7cemAxKmCFEdxioVEw89k1DVL8qPqI/X7URRtchb/bzn9mzzjrTdi2Q1UcXc0ULn8Nx791Hfwa5KlZSDL0QfjaaypE2wxarJGfqZbFjGq3iU2C0XqBm1Gan3qgNN/n2EmgLzIdB+0p2qGBIbOcV6B+vZsDsdbqwA7qR07jvxe8sVzl4Y6HLIF6qLwaEhqzCfK+UU9qFFXiCyfanEfhIhDXK7AYRwG7FE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(19092799006)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XxkWfb9Fg74hQvnK9/qxxX8P4WzPfgpazhWRIDX35HLnDxnkahTO01Cj2jpm?=
 =?us-ascii?Q?HNhyGeIHCVS7PJKLFNPdxSIosQjwrv4pHRmN58R/3WvSxjDUUlpecXxo7iBo?=
 =?us-ascii?Q?gsrAkeqadIG2q4VQLxxNbZ/js6yq/KVuC3OTOqe1bfd2ZhShFsCMgyKvtsMy?=
 =?us-ascii?Q?dKvSrJ/ngxpomLXFIl7EbY91Rq/dcqPpjULmMK0m4fHKccWzfhrQMcHL5iOx?=
 =?us-ascii?Q?kqWMPVCcuIaCWpDPcSKty5VqB1vRCUtR2ZAzqSsMPgz+ONjFDXE5RnFpvuii?=
 =?us-ascii?Q?vAMb/fEFjhXVXCcuW4jf1PzC9k0Kj1kzyXpa80xVCyhg7blGXdbRkl+YlN8X?=
 =?us-ascii?Q?MxtjVvMKgoiHaHtUd+jyygOFV0p77ZzvTv9szSBMoINWmkhkKNCE+K0b1N+Y?=
 =?us-ascii?Q?nf3OOLG/4dCzcFOmaEzewoniDgdo6Az8ou5/rS9CQNyXzDvJa4pbK0vk3Gc8?=
 =?us-ascii?Q?H35Ag/w6Wd6e30rmzA7ify+QEjiPDAd+8pb9Uf2Sn0Bn4exah3VXxwrku1ge?=
 =?us-ascii?Q?wz4sfxYwqGq+Y8776uSY8DhLMnPzqP0aT4eLp4tsnkmoE2sc63FFYNdnmOX3?=
 =?us-ascii?Q?w5B1sYAWkEhmOrrAxOBDHrWg0NQnhI1CNnBRahnqnRsUA9cxfNCFG+hzRlyZ?=
 =?us-ascii?Q?z4J+59kHhfO7TIDVL+anyJsBlIDAE+rRWiYNINrsCsyEzIQT0lvJcKuchYcW?=
 =?us-ascii?Q?T7XljSjB5Lt3938BrOe8iAsxe25jQuoyOT6zJVvHiMG2p1QFAe99CCPwEBmx?=
 =?us-ascii?Q?WGpj+Yu4idCzgNfu90i933c1mHrtV7pEVUXwQj67oc7c4Kv/PhH3JOKt39MX?=
 =?us-ascii?Q?yC3sSzUG4KDpRy2v3QRS2yQIprjDFGU1lfzN0JfdP03h2fRaGfFDMerTAJqy?=
 =?us-ascii?Q?+R180vbGDX8C3N1cdeHSDLpfAkXO+WEnRcFFyj1IBLXWjQZnO+d64J+igrQI?=
 =?us-ascii?Q?YPS/3JrIbdNyHEUC2lu23WIt93SrUESk4uketY7x6tDJTUOL7XHkR5L/EmbU?=
 =?us-ascii?Q?XaW8lkBzKCkg+iGCtlUDpzOx0MxBsw7gcvIqOXcGyzLuQsxB7f2q3/cmypbo?=
 =?us-ascii?Q?QwMuNDx2z2tevOMFqUKpSofnDr1gY0PzTIxqI9qenS/NFS0Ds3R6DA0m0Uw6?=
 =?us-ascii?Q?WnpHgzrRutKkFtOul3T9xDZfl/CEU3Kx3uqKmSh0PR8oqZwLwRyEneu43Qwl?=
 =?us-ascii?Q?yLKpELrMwwBWzNaidVeaes2MgdtL+QEzEQZXDTl1VgZ2PdmL/okq5CpbeRdI?=
 =?us-ascii?Q?CfErdlQWQQ6y9z3PuCLI+C4ITPP3QoU2vf+cp1r2NNHI+LUau7/J/AJlFrwD?=
 =?us-ascii?Q?3FGg2XRRWxk1gY8aNqo19DeuP8N2CuoMuoaMid219qzvtyWSCeQNspqxaaxl?=
 =?us-ascii?Q?aViEUlSGC1vqO1TEwGnzWTtfH4/oKl47zhXRslzTMi/3UlyJ8WsNO6sqavW+?=
 =?us-ascii?Q?pX7gVzdy+81Ph/0CnHD6/W6zLdMz7ObQ5SfQn2Y/3dbKLuy5U0DI1zroaTPI?=
 =?us-ascii?Q?hues1R9qR1DT6A8/Ksy84Np7GDWDxEhQLdcyX6S3NKy43/m6zABC0THNLLAq?=
 =?us-ascii?Q?Hgstih6DZnrsAZzVHwk4gBi9Zbx6SEBd3FAoIxKebEPG3RTLalDfEsy5cQsl?=
 =?us-ascii?Q?0gsa2IQC3EhEaR2hsr9sqUphTP0jGlI0R/rrouTvPfi9zC9tUP6+pGo6tqeR?=
 =?us-ascii?Q?coMCFBDpUsJfdHkD0bTx0tzxoNe9RtijcG7Pe4V/2e0oJy7tqpHhUDKDC/6B?=
 =?us-ascii?Q?G7zgrG8lV26Oi8WGHXmWQrHGI1qGYFk=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b988ec78-b783-4ba5-711c-08df5cfc9679
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB5121.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:46:43.7079 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oz6j1GriHsLeA6Sezc7ir1Qh3yQWOo3BzAjvb9zOqEngtV3yES3cwBIOv2s103UHDnBIYxLlTqoHHQVJArcOkY4yxWucGZS/vjPGQ1NMuuo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9386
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

From: Ye Li <ye.li@nxp.com>

Enable XSPI driver on iMX952 EVK, so SPI NOR flash can work.

u-boot=> sf probe
SF:    Detected mt35xu01gaba with page size 256 Bytes, erase size 128 KiB, total 128 MiB
u-boot=> sf read 0xa8000000 0 0x4000
device 0 offset 0x0, size 0x4000
SF: 16384 bytes @ 0x0 Read: OK

Signed-off-by: Ye Li <ye.li@nxp.com>
---
 configs/imx952_evk_defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/configs/imx952_evk_defconfig b/configs/imx952_evk_defconfig
index d1fce5fd2c7..4b113f6a60e 100644
--- a/configs/imx952_evk_defconfig
+++ b/configs/imx952_evk_defconfig
@@ -148,6 +148,7 @@ CONFIG_DM_SERIAL=y
 CONFIG_FSL_LPUART=y
 CONFIG_SPI=y
 CONFIG_DM_SPI=y
+CONFIG_NXP_XSPI=y
 CONFIG_SYSRESET=y
 CONFIG_SPL_SYSRESET=y
 CONFIG_SYSRESET_CMD_POWEROFF=y
-- 
2.34.1

