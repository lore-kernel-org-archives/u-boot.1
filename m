Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6460606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 11:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wr9tQmrk;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NYNaBsnj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 643B140662;
	Tue,  1 Dec 2026 11:20:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pm-_-ExUDB0v; Tue,  1 Dec 2026 11:20:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B98E9405E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796124024;
	b=jSv5OSlaKNMaIeWKi6DOIwsmkp8EsYBxqTimdC4PPKmBsFBfx5dUvu46iHyvEu4wSpEc
	 i4qepBA/s0gVB6WEoKeLyBBmRKj4fVZupzi3hvei6A4NxlLyR2Ba5imlhhzGwr1duo1+h
	 1uAk1yWrft4KPMyDvL0bzlBum4OZ1uMXjmGW1mz2hjJTmWzIpkluN/3LG0fIgZpy45oJz
	 84U1LJegRODvZypKpVL6v4Px1gXyRDW+94kn5Oy38evm5twEiho9yJwh1bT99yOtLnbRH
	 vZ0vYsx6NJg4D5M3Nzcnxh4aUia1E0iS3/LqXN8ryVP4qij7TWv+hHbtOz9LTFnspeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796124024;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=tE6ZSVRlK9wPOWKxKCxEyuzPn2XNDtp4QUFbOZyEp20=;
	b=NcJ0NHQmjEsJC720jWmazzCKANvi5luW7fdmf5Ue/OCaNDBrUT2GgYqDbN1JcrZG98Pm
	 y4Ahh13InUb2ud3vJeTm0joaCkYAcHcAU5q+A7rh59l6Gx7bMS+omwXZwgMPj9/aSlCUa
	 dwuB2iR85ols1LVJZAye9Bh0RYXWQotGBml5T19JHBQhFl1HvSLhmcNYFfJDl0bUxNH/v
	 xy+YhurvZqTMTK9W7G8+EfAbfrj3Jq8tJFYOSOp+kc+Knam8++RSWMPlPEUq/JbyAuPLl
	 y7/3qaFBTKfLGIFrmahQZaRVpleHaJO2qj96O3ArwcPPwekcN14VFpu7Lo6HxPP655w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796124024;
	bh=tE6ZSVRlK9wPOWKxKCxEyuzPn2XNDtp4QUFbOZyEp20=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wr9tQmrkhJX1n0RvX1vambaKaMsyqZCtAocTo+hBjF5+Di24R/1S1jot7W4ly9z9X
	 PiWgzXPvPNFmAtPJPFeCJCyfjcWqMPRBFOUqmKkz4XRD7/InpQG4i/jQotRNQ8IF7h
	 oUxSehOoGohrh5/LzOMQ5tt/upZGeRKWw/WPjkDIa/lXYRhZ09AK21r0MNcN+wSbuX
	 bP4TVbqiJCwyGcZqqLElFbldBIrFIbjtHAdOUWZNNqJaSgrU1I31KpcEHVys4fVc3E
	 5X4BzZvLTALDnK39NAtWOsfhWfElLC0bA2S9JXvin3GlmUY8Q0cFKkiXJ5X/6RhB7a
	 i2fShE5QQ9Z8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B98E9405E2;
	Tue,  1 Dec 2026 11:20:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A2C37A0F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 11:20:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 97265400B5
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 11:20:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WNb90Qb2aeBp for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 11:20:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B07AE40024
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NYNaBsnj
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B07AE40024
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 11:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tE6ZSVRlK9wPOWKxKCxEyuzPn2XNDtp4QUFbOZyEp20=;
 b=NYNaBsnjECXtRlfODyf5JK380JxbidHXCacKYCelcskW8SN9c+an24WF9vwWm2YeluCQO1TZ8L9Wbhb5vN+nY0/6iXD51yibo2t2g4Fpb4RPg2KgOESMbOQe3mF8cpdD5qg/mh+Dy6vpf0cNJqoRev6ZghKIsgZKJcnWfwkZcVPE7SNyhOolmBFUmAM/tbjTsf5O28xKvheuSlmWI5I5NiVxB/TsG6L4lVIf2n4KXM1yLWVbiwfll/BGYpefcl7tWNp5Tx/5B+I6U9u5sn+IdejlWO/fqRWu6g1k4v/hpCuu0eixAqu974PRiXlRA+m1p1bhSA2O3Nhm+ushI4Wcng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AMBPR04MB11744.eurprd04.prod.outlook.com (2603:10a6:20b:6f7::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 11:20:17 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:20:16 +0000
Date: Tue, 1 Dec 2026 19:17:05 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Vincent Stehl?? <vincent.stehle@arm.com>
Cc: u-boot@lists.u-boot-project.org, Ye Li <ye.li@nxp.com>,
 Alice Guo <alice.guo@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Tom Rini <trini@konsulko.com>, Bryan Brattlof <bb@ti.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH] firmware: scmi: fix temporary buffer leak
Message-ID: <aw6ssYVEZdal-d9q@nxa18884-linux-1.ap.freescale.net>
References: <20261130-leak-v1-1-9780a57cab97@arm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-leak-v1-1-9780a57cab97@arm.com>
X-ClientProxiedBy: SI2PR02CA0043.apcprd02.prod.outlook.com
 (2603:1096:4:196::12) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AMBPR04MB11744:EE_
X-MS-Office365-Filtering-Correlation-Id: d8f1d508-efa1-474b-e3ae-08df4f9d1375
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|19092799006|10067099003|56012099006|11063799006|261009223027099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info: vtn4gIC9zK/CdpCHtmOaRwTo3VZKLmjGaUL3hloBqc6q6svw/LaL2AFLNXemP6jrXekxfAb1LGzogVRN3yzSSiNPvXKBV/vkQk05jtxkG6xN6aCmHsIICYd7hgd8Ga67/D4S+w5XFQwKGssnyrgxrCobdfP/LMxukfE38JmrGvNCChOGobhX7kEzVrQOfpSP+2xNkYS34kupi7fEbBWHRtyGopPSCmNEtI3PIq68bp4PU56kVmI7riXoRfzWAZF3Amoraq7LoxcvHIjFX/sb9z3yWy2h/8JuvcNhJv4Hx1St9RyQk4D6Qs6gY7iPLfa4QJU+gT325MCHH+gbuE30y0Qapq5HvPXi7lLEyM8xafLocq04wMazmQx/dodMcQPA024zZiQxCspFqnMvJAG7YMyhyxWguygvh1jtijcY9zOR8LnieF4N/Y85RQxLdzxZ+H4N+XHnAPqnthX1u9hAXeLQSCXJNIANIzNUupDHJxGSiE7h3qp7P5zycTA5Xt5W2/n2yTmyiqrVaSl6HE1m0I2EdcAwe2cvnCR50rrhiEx7H2uyIyRYXPK18CtoZJ50HYcBH85CPmCmlWVbSvkVVluDKsVSRrQyYMXe+biHWVBCxwZmAU9WUvA0hQ259ApRKG6AQpD9fKHWuTyr/rt+2hGq6YU3+RiDuGnOfdCf/Ls=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AM8PR04MB7874.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(19092799006)(10067099003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/5ry6tUOJKXYL8uxFcqheO6RaMGhUZ3FrH2z/SuCRL3d4/JN3uv7xEmG47ye?=
 =?us-ascii?Q?v8/fSIoQ4L6bBWaS6BcBR7+r4ic4QqmZDqiC0nJM5eflL9NIAKBiydjKnXMf?=
 =?us-ascii?Q?EQNmwGSB9v018BGSoFQNmcDFF6QXUIXv4gw4e8mT547BhdFNWzaphyregdsm?=
 =?us-ascii?Q?8pewaTPn1Sqbd+JZDDWP9P//C/OkkK3JYMsRKvKZRItUNqf6RNT4FQf69YmW?=
 =?us-ascii?Q?bRLdDD/fn0+RkQi2iZ5ldB2MudSLGqAFrxSp4ZT2YRve2Ap0yrB83kJ3d52M?=
 =?us-ascii?Q?nVN4ubRl6XmbThdp93lFYCb+7kowquwjhKtuz2MXO2ixAPZZBIZwzz+OgQx3?=
 =?us-ascii?Q?HIxNHgCrc9mFQAGuETE/5g42VUiZloUavM9+Cd4xCB90oZGsjWYWSoxWB9x+?=
 =?us-ascii?Q?fQ2AJbFjY02PKSFPdKyj+rdyy7F7gxNSiU+OByF2vlbL34CnH1BM+slxLQS+?=
 =?us-ascii?Q?CHoqbobjyy6E1H+tb6hGwcwTGhIFpmLIe5IjIihCWk0/xTFcBjGcKbmXNqDy?=
 =?us-ascii?Q?KIeCg6bEDsKznEEURCeU/M80d3xuWpH/+gXb+nnG2+Feyy4yzqfsPfnKewM/?=
 =?us-ascii?Q?UknCRfwZN75LSfNhOIZ024FMkn+f4V5X7AEZjKGpMeQfhvCloytoSiajSIhk?=
 =?us-ascii?Q?UDtUb38Za+Hv+h744VmF7fY5zqMtcGw0u1Xya5mDsx7XlKWq08msW3lR+0YH?=
 =?us-ascii?Q?SANyjsAthLVaD3y+ANVNlCrxuFR7mChapf9W39qVbGKk8Yj+TzQCCzRJ17Ti?=
 =?us-ascii?Q?2S2ub/T3/mBkQTBXYnQGfTw3ZIfpEfw3w/lspyIVnZ55ZvQN0oj+Plh48DVV?=
 =?us-ascii?Q?biNasJAtyk1QmtBGpVTYBxhiQaxI8r01oD5Ske1Kz3t3p9TzEHBK/VvKI9cN?=
 =?us-ascii?Q?Zya8eWuY32PLMAV6w0TurBa3WNqiClBZlKLnABHhXeVuht5z/YfhyPaaCiV6?=
 =?us-ascii?Q?hZ4WYhHw+bIYTIVvy3PQg1d+ul5A8o/1tQXz8hbZ3PpcorjAgHw5hwwTZgGG?=
 =?us-ascii?Q?NrJPB3F8ljNWpiHktW0s3KbDcybzxw0ew7DM25ciJjsCX+ZBA45bFJye2jjZ?=
 =?us-ascii?Q?mmKHNrgPWN8DxWgki9KkR4g3WknbSXU7YRrJP9dunE8L8fwCxVVb1qvGGWXU?=
 =?us-ascii?Q?APfl9fMA1I5j24mDjaCBrMI9zVzn4xh8s0kWocZT9QwMCtqGBNx9Yd54s+Nw?=
 =?us-ascii?Q?R/YxYE7yqK23S+D+6vH7JycuScbUgj71TP9xIpoiD9si42IMfKut2ujF32Fw?=
 =?us-ascii?Q?O1fZq23X0W+JTdClivFbf8tYkyFaxBKZGNckxbQJeYHHveQlX9EWGLVxINKA?=
 =?us-ascii?Q?EppYybtGoAYLtVB1FXxsq76EtiHAku+6QXwdYfKwOyWB3curVXceWDQWu4Jj?=
 =?us-ascii?Q?QKqIzW8kJDZYFH64KvkmP50nJsX0uyZmYQPpetEHV5MealZKET/rntd/yh9o?=
 =?us-ascii?Q?+ixCcIkwlBOu0SVpcGCWuD88uVGLi3+qp01EBnHskEs9WM5dahE8xMV1NPJE?=
 =?us-ascii?Q?uX52PzN/ItW0fLestHR0ehptf4mStBXcK2CJiZHWFQ+E/pdqTFiEMLwZr3jm?=
 =?us-ascii?Q?QIxf3ouJbj1OA8OjYykUgmH3XYyh/74R5+Z0tcheYfnt4kkp5NP49tp/xvTk?=
 =?us-ascii?Q?2dkP38SZsgsWaGPVHcI7QD92n/d4WyG5IGMNQDaWvM++NAjHeJSctogta1K9?=
 =?us-ascii?Q?EizGX2pEhBcWsrLKNoOwBQ4vY5rn3b1e7enSG+bhRkeF2svkJhgQ/BfMIU5v?=
 =?us-ascii?Q?u64QET+GuwzdVEIGVWsIsSg7dCYWe3yMBgSEg3Q/nOo2uZAhj3TU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8f1d508-efa1-474b-e3ae-08df4f9d1375
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:20:16.5956 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sk9drhvmByYBmD+EvP2jMYrJjDVxtcvf7uV7ac2S7kEtdRUgc46NBI15qmuVrauhVYxo4s6JES8ClGqYuziNUtKezsovTsxKQa3DYtyJ7tMb/SyZYEcltsjjsFBuhvCX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB11744
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,T_SPF_PERMERROR
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 06:04:08PM +0100, Vincent Stehl?? wrote:
>When it returns successfully, the scmi_base_discover_list_protocols_int()
>function forgets to free the temporary `out' buffer that it allocated;
>free it to fix this.
>
>This can be verified on the sandbox built with CONFIG_VALGRIND=y and with
>the following command:
>
>  valgrind --suppressions=scripts/u-boot.supp --track-origins=yes \
>    --leak-check=full ./u-boot -T -c 'ut dm scmi_base'
>
>Fixes: a881951c6315 ("scmi_protocols: update struct scmi_base_discover_list_protocols_out")
>Signed-off-by: Vincent Stehl?? <vincent.stehle@arm.com>

Reviewed-by: Peng Fan <peng.fan@nxp.com>
