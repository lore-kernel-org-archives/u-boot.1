Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408CA606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 10:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Xfqk7Ca4;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eFNbOqDe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 186E26063E;
	Wed, 23 Dec 2026 10:30:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dzorjAPzRS93; Wed, 23 Dec 2026 10:30:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1CF20608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798021853;
	b=cfXyToel1t86j5mCXIjBtz9JA/kKrnC/z+qL+Z4gwlNiUxLVuCJEvN1TwHEEvd1f3Fh4
	 +B5dZZdLviBg0CbqohBXPkf9RO46Z8eWMQY9hTMvgssMAd6wbfHOdIMqRQeSwXhYQq5t1
	 xZhe0XdVE4vOVdbBeAOL/BL4cHR1HqoAUIDrn56czx6rJSvbgX3xnVWKGroCq7qmeoRae
	 p5OmwUoWJc28VMezAEO9tH2Sz9/MlRK6F1RtaOgmPOun57bwp2HvKszK6PdYj5UOUU+7g
	 HvFLXXK4396e4z0F14S/bE+xiS2vHccXjC6aAaS0hOvQNPVAlwmdnSenNQaUvXhP0VA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798021853;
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
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mFf16ZtA/dbt8bRMpEB4HXc6dFqbW0qMO2OrhVfmtjA=;
	b=P+ku8nhblJ2g3eCzNFUHRYX80kyXVF9rJr+BbHWYvfEsYsJvwxMOoqlH7yTbSVX83U2i
	 q0h/ifeXsA1J/420W/Rp1zKb73Bi/kUrYPpc9ih3IE5sroQ0XKn5GcloSOG4cZRliJ7Nm
	 txDDtk7OGuEQN740dxnleSSSeeWNwuKd2xqDsXC86/AzgbmY6hmUCiGF2Sg0P2lXoRorG
	 Wp1LHZWyxv6awjJC8LhLQL/0UeggDjoLv+HunK+GkAVxu0BpK3jOCzHpiDxu1ySKpCUdE
	 S6EEs3tlX1wutlQbbRs1jYMG9W4z9n0o1w8qcz4E05kapknK+dDGHEE4gZNN1tc4Skg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798021853;
	bh=mFf16ZtA/dbt8bRMpEB4HXc6dFqbW0qMO2OrhVfmtjA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xfqk7Ca4mzgGPEp6As8pX4efA+Efeh7U8deX2MAPkuYAgaxgo2GMgdwiscwmN9nCz
	 kPB35gZl/ES2TshWSBlyv7bPWqDXKSUxgZUCYfUCEZqQ2k/t9CCAPQE8MosgrpeFip
	 Jw1KoeNJ0TrvAXOx+Wuf7IyjB8mKJaxyeLyHh85ieXkJ5RFDi13+EhZr7gVm0P2Ikq
	 nd9+gaOqSC2I08xHGA1SZomLQ5TQrpp3n/3Bu4VkHTBKRSohs6ZGbsFZqKHnnNv3/F
	 dg1nO5mcfYswFciPLBoDGTBp7F2Cm5Ebpu7vXZob93Xglt6rgb8CLzNu+fp82L+O75
	 7TBrcBKLDMTnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1CF20608D2;
	Wed, 23 Dec 2026 10:30:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CAF4C22D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:30:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B0A5B80A83
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:30:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B86uCnxI60kc for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 10:30:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 302B9807A6
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=eFNbOqDe
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 302B9807A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 10:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mFf16ZtA/dbt8bRMpEB4HXc6dFqbW0qMO2OrhVfmtjA=;
 b=eFNbOqDep1FR8Yy+97iA8Sb9rL0jWaeM3xSMDIsLOPmhwsnbYEuaEa9bSARsnUjb+9fhVV2YpHGeWhkYfqZCtgl5bqVN9G7PdzRucEtUCQ5AHb83Uc8E3SCX5hUuWlJ+wYv5LXxTJdjdVE1ch7/6VmOVl474SVIYcNEZaJmHmxU9wu1O1fUcJSCzo62oKetxOVyxbmgxc6P4cabX1oMQBjamqRhY35GxVDTO+HE+MwZrvOicrmHDONXheSEDgK8Lnp81rPEfaXAKeOLM5g6dgqSetfhJv+1UTLRI09Id32NCMEgKB2PSSoQwcnxOPfsckYkO3oiFbpZFh7m4T3PO0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VI2PR04MB11196.eurprd04.prod.outlook.com
 (2603:10a6:800:291::22) by AS8PR04MB7911.eurprd04.prod.outlook.com with HTTP
 via P2P; Wed, 23 Dec 2026 10:30:45 +0000
Received: from VI2PR04MB11196.eurprd04.prod.outlook.com
 ([fe80::58a9:540d:8d66:4799]) by VI2PR04MB11196.eurprd04.prod.outlook.com
 ([fe80::58a9:540d:8d66:4799%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 10:30:44 +0000
From: marouene.boubakri@oss.nxp.com
To: Tom Rini <trini@konsulko.com>
Cc: Leo Liang <leo.liang@sifive.com>, Tim Ouyang <tim609@andestech.com>,
 Yao Zi <me@ziyao.cc>, Raymond Mao <raymondmaoca@gmail.com>,
 u-boot@lists.u-boot-project.org,
 Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v2] MAINTAINERS: add OpenHW CORE-V custodian
Date: Wed, 23 Dec 2026 11:44:42 +0100
Message-Id: <20261223104442.1060445-1-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218182826.1050614-1-marouene.boubakri@oss.nxp.com>
References: <20261218182826.1050614-1-marouene.boubakri@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR2P281CA0126.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9d::20) To VI2PR04MB11196.eurprd04.prod.outlook.com
 (2603:10a6:800:291::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VI2PR04MB11196:EE_|AS8PR04MB7911:EE_
X-MS-PublicTrafficType: Email
client-request-id: c8d453bb-038c-4211-88f1-6e23aa848c7d
request-id: 32d08764-b4c8-466f-e6c4-08df60dfcd11
X-MS-Office365-Filtering-Correlation-Id: 32d08764-b4c8-466f-e6c4-08df60dfcd11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|19092799006|366016|6133799003|18002099003|22082099003|10067099003|261009223027099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: W/FhV+6XCYAoQjrjdeUk1+THU+zJHDRi2fsocQfF40zKPC96yY6jP/Ns4gKVzbrdSeoJhre8V1vA8lmbDvWmf09r7h+lIlStfZE3iEL5hUveVKje+QjZwlzfyT4X6GrJUVIOIIgUSysgD5Px9vraEAtUMTv9uvv3PICuGtcEgSxxRZI84EFXJ24WMXe6mPZ2dKwj/a6NxAUxPU8X68XB2E6YG3M6XmB/iA43qCepQQzkKSep0Tx4ztd+NJZQPFcJ7ykFp2k1sHeoZHXd42edbXhqf4dM3zbW12ktBy0wRTy5cUXev/LIvvb7yeeQAGKUT0FV9pM+1RIJJTBdEz45gsZj8ZCWPEs4sm/EdJI+Bj3E2Rg98uG2kLxgUu4PiV5r6HSPSig9Pz8QvwWUuF+Ctgn0jp2zfFPyYRUUv5qDXEjbsU+lgsDM8481CYs3vZheE9ESzqLM9wXNfkLHDh30HGlmmek7r1SaGJNeX7V7VPEJLlkC8vrvrBy+NkbmKr1t8iBwcEjHtbm8vGVBTLgowaaoUqBnZLIMwZ4CbjWlRTOtNvPLcUf0LUEvlIpT+ut8x2xPoEYBwvL9ayJYKZqEee0+Mw2VeXxoYxLe9CN5m3q8AnoRPU3Kbi7GM4q7y+wz
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(19092799006)(366016)(6133799003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0pZ4PLNv6LuuD75wHOSJ2hqsnv9+HqV7MfbVkLCwntqJiO3ORYU/JH3E/93m?=
 =?us-ascii?Q?QmDcCdrNVU0msMkpOZR4AO0YUnB9n580U1P3qjDpniznjUvEnF2isi2kgZrL?=
 =?us-ascii?Q?1Tcr1RyGZPmhhotpD3lVe+Dpt34k2l7sPZHJ55JYrLx8ZUWOdCuBbWCpscb1?=
 =?us-ascii?Q?DCUOkNG/MqFViojOKPnTsZNWzCq+zDBFrr0OHm7etrqnH5748RUyxGx3ouIr?=
 =?us-ascii?Q?ilpqtwfc+/naaT4vebueXrZkixv7fQ/Jegesjq4ab6DpFeu6i6xUMcDXooph?=
 =?us-ascii?Q?MSMhMZo3B2icKfHVCEeZSBzG54LwWheuIqWlvzWWZLVZztEPXlYGOQzWKdkF?=
 =?us-ascii?Q?NwrMh34k44WwqNuojCNTorhs5/w0pT4pkN4YZFJUAj0ZJAFvfBeczeK2Hlgp?=
 =?us-ascii?Q?JaX0CXYniIHBWuw5mLrphVvTYBn8yzkncD+TcM85BwSru3uur1Cx5v12a51K?=
 =?us-ascii?Q?fazgb0+Wgl/eJBnHtSvKPHXt7pCT8drie8PGbHcbWHzHub7VkeC7VX0LryQg?=
 =?us-ascii?Q?dYFhXxumOjunj4AHFpeoiFAzhKQ+F1A5iG3Ar0Oq22zY/NGzTUAi9IQ9+4Ob?=
 =?us-ascii?Q?964XucsHvVv4OkN5gV6fGnQ5F4PBqYwmPODbE771169G8GbZLCG7bbQXGlKW?=
 =?us-ascii?Q?oc7Q5VREu7Oh2NIZ+ABh1Hmlu7cfT9tVuimvVtzaDHMgKqRUrT9jq0gD40qK?=
 =?us-ascii?Q?I/59mSlaeA4j8UV9Wekq7nCPj3St16oYRYpXUtTtWwAw2MGxzGL+2Cn7Qukj?=
 =?us-ascii?Q?jbHIk4uSWXudJKRZ+iS5SDMVXNoJQix+LC36AgKE7af6os8koJdVevT4mwJh?=
 =?us-ascii?Q?jU+EjIbFro8hl7+vfkbGHcQ3DWE2DhZ1HAT1UpHv9ffs7J4IkPc1GzXRbP9K?=
 =?us-ascii?Q?3xh71ZJdlE8q8KzepxsAcuD+ZcEkh95g10M20Z9okC6jfXMfEEII4jK4xxja?=
 =?us-ascii?Q?xKJkHN3t8Dk2ByyL139S6qoKddWSlYUmzIA9RkuAUVAlZN/xA+tXVlkEC0Hl?=
 =?us-ascii?Q?Dxqu4meHNaLmnwg443yf6bWaoG0HazNnwhFR9pQ7uI/O1P+x1ocUt1EcL7Ra?=
 =?us-ascii?Q?+nvhXxAFHT5um7r0ci1UWXSt4+gorotlF7CCDzhyyGagtBnKMU6fI8b1NyGY?=
 =?us-ascii?Q?59Lk/4zf86muMUPSu2aaEcmZpZhMB9U/E7Sr1ZhZenhToBfdGo+w3iO+xi2m?=
 =?us-ascii?Q?jXD/9vV5TJptMmmuBvZVxS6GNTxw8b3M75JzLT2mxoxqRel5LBMyyMzq1LER?=
 =?us-ascii?Q?yZ0N2Pn7mGzjjLfZs4ojRzbcMUjyjQRf+ufsJq363hcuB7YzB2QUK1SfvLEK?=
 =?us-ascii?Q?qgRfbM+1BlBvxFTXwAGLPrX7fzmJw1muNCdAmMHvfaJ2m8eEhzruVeYp3ObH?=
 =?us-ascii?Q?Gav8upo1LtPabFNF+oK4aN3dhSPb17kv3QrDEHaZxTtfEymTYuHDtxksC0+b?=
 =?us-ascii?Q?Hr7iKV/xQGIXqkJWJSYs4MQQe8DSMt90BWva6zebW48FN1y3vTykoJT3NmVR?=
 =?us-ascii?Q?4MVmB48OdTI1twWROtmQXsFxL7L6N4VJCppPGQ7oUINNspq+fI57acNhj/z6?=
 =?us-ascii?Q?z14DZjtNb73Qw52YQuM0S8lamM2wdwMB9c4Q/VfHARs20LBwOh/b7ic9WwFL?=
 =?us-ascii?Q?opOZFYvUOoVo0yjKX5RpKUPOQeEfdn2KSdr55STpvUIzrpTLgx13LOE8TNtg?=
 =?us-ascii?Q?ASe6Kera1RXp1m4ntEteTPdyXZKQH4S5YoBBOXViUcKsT5GklKEVY84T9jgX?=
 =?us-ascii?Q?3Z6CE7x5f1wtDvW+zYaDnm4GOZ0n9I11ljdWP6OytVFsYZ3aKUkGguODWjZi?=
X-MS-Exchange-AntiSpam-MessageData-1: zCWCmHfK3PaLFA==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 32d08764-b4c8-466f-e6c4-08df60dfcd11
X-MS-Exchange-CrossTenant-AuthSource: VI2PR04MB11196.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 10:30:44.7990 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3CHVQyjLrgd3TY8gPYHXan0ivX84jUiObdNjD76XejyOMRRx/AdnJaPpn4/OwWss+BNDzLiNteD6TLofbd4/ByqBKm6VD1wYJrRzVpeJlE5CQrDSqmiRiSvA+F3At4WrPh8g/75nksLMs5gbwEVYNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7911
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>

Add a custodian entry and git tree for the OpenHW Group CORE-V cores,
starting with CVA6 and leaving room for the other cores of the family.

I upstream CVA6 support in OP-TEE, Linux and U-Boot and test it on the
Digilent Genesys 2. I will review and test CORE-V patches and send pull
requests from this tree, which takes them off the RISC-V maintainers'
queue.

Signed-off-by: Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Reviewed-by: Yao Zi <me@ziyao.cc>
---
Changes in v2:
- Rename the proposed tree from u-boot-corev to u-boot-core-v, to match
  the CORE-V name
- Add Yao Zi's Reviewed-by

Tom, this is a request for a custodian tree; the tree name above is a
proposal. If you agree, I also need the repository created and
maintainer access to the U-Boot project on patchwork.

The paths are added by "riscv: add OpenHW Group CVA6 APU on Digilent
Genesys 2" (v5, reviewed by Raymond Mao), which I would send as the
first pull request from this tree.

Leo, Tim: Cc'd as RISC-V maintainers. This takes CORE-V patches off
your queue; please ack or object.

 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3fc67d4fc6..eceb58da89 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1568,6 +1568,15 @@ F:	drivers/clk/clk_k210.c
 F:	drivers/pinctrl/pinctrl-k210.c
 F:	include/k210/
 
+RISC-V OPENHW CORE-V
+M:	Marouene Boubakri <marouene.boubakri@oss.nxp.com>
+S:	Maintained
+T:	git https://git.u-boot-project.org/u-boot/custodians/u-boot-core-v.git
+F:	arch/riscv/cpu/cva6/
+F:	arch/riscv/dts/cv*a6-*
+N:	openhwgroup
+K:	openhwgroup
+
 RISC-V SPACEMIT
 M:	Yixun Lan <dlan@kernel.org>
 S:	Maintained

base-commit: 357b2ed9f1ea02f24cfc79d8af129b5103f35ee4
-- 
2.43.0

