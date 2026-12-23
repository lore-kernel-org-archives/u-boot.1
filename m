Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31740606A333
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 05:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=W3nwc8WE;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=djqq51lb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F116B6071F;
	Wed, 23 Dec 2026 05:09:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9PHGZXsKqEyH; Wed, 23 Dec 2026 05:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 27EA4606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798002584;
	b=ITgD9mR8qt+F2nqmkUg6jjbNnMxnqOWXnwghRPsAp68ADW4FQ8L2QtfMuoXduXfMcAa+
	 K+u0452QpXsfW8tWV/m5fYw76d84539d56w9tIVGuy+vYI8LPnNAIbnPTMQnHkux0VCvh
	 2U6+dlq96JdAA5F8oVygfjKlp0OGTNf/GuWNKXEL0ZERRMNe/JG+UrZCIy/Rz7Fl74ueH
	 rKVKfKpFgGn3apjVIxzvMiGK+Tifr9wektPmVRM2OI4VyJ/H8+mON4Gp8qNxFpdoagAyr
	 NhG0ZS6S5J6SGd4pZPHKRgVQwkkxPsJPWekg8Sc0hjO264VziSj4nitimUdhlHEkjLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798002584;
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
	bh=NyO3lcof1nbbihD5qa4y5F275nfDi0APrcXtaoA15xg=;
	b=HyRHUkRNWv73tdjZi1p+E7g6ki8zSrzQdENhiw7tS+kMBd0xuS1f30kxRJ0QVM7o4ztq
	 3bivX0Al8/AgjSBylGOmchFf2CtmWyacVZOcXnouMfuefSOfV2JfY7Ya61u5NFUZ9GS79
	 rBRdeDAsEpYBrsDhUo+lEQ8tWGjzfJl/VkzHnmw6qpOBUA0+jnzeuPAKkOqcihZzmJghX
	 m7GjyaXaWtDOCkb33ZF9oTY6f3Jsv296SIbzvCOw/VkHc8qvqJ8844/Gdez/WqdP1P1+H
	 +fJN6N8/ujszC0x/T9swAczdqoLJjtOqqhGO86C34bX9QhfyJaro/L9HAYIWbL5aNcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=fail header.from=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=djqq51lb;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798002584;
	bh=NyO3lcof1nbbihD5qa4y5F275nfDi0APrcXtaoA15xg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W3nwc8WE+5iFdwn3UkcR3cEUkDjbwaVh2zYvqvCtDXNASQUIvdK7uRUtOc3UV5Yr8
	 F1IKAUaeVZewO3ZzTP+w3HrIfsg3evX7SAype7EaNl8GyBWgXpGAcbAVbAC5fXnOg+
	 nRpnoKSw8ioZVWW/Vb6Ds/M2FVpJ2udvKlGlnSeV6OChn/nz5y5Lksw7V+LTUYPbaQ
	 pJVAFOxv378b82hlwwviZMoGeg6YWRZlf0BLgUunKTuSlfbUC4KaNaHqvy7CZJLfyK
	 3Gk9AW/S2Rm33ZRYp1uvTr89naY/Gab3hu+nP595taXFRf2727Y8Qu67lzs8Cxa1Fe
	 HESpgdK4ye+fA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 27EA4606A8;
	Wed, 23 Dec 2026 05:09:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A0AF6C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 05:09:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1EED8606A8
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 05:09:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tvtCb6oanWze for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 05:09:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B26C6605F3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=djqq51lb
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B26C6605F3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 05:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NyO3lcof1nbbihD5qa4y5F275nfDi0APrcXtaoA15xg=;
 b=djqq51lb+4CWaxTaxpkoeCPUBxrm/3hMOPlsp7gcIO6mmQZeHbQoElkCsIjd41yDJi/AUszo0yNBjQ4GWZOGnZzZQFptNXgRTwW64oGoH/HmEJI7McxWpfviAwZYv5ubFJdJTtdryuA3k1YaoX7GHfYghIv3iWF94x3VM9zsdac7o3SA5RFugTCKtiHQ9cHa2fA605Ze9IEaLUX9k+Qc53uHq2cv2ogD41vNjn3fht8kgdkwi2eKOqDCOGL4VxA3kxbmVV3o7BrSFCngD8ro7VZ1Ah3VLKJ7F8iTSSo8GUeQV3zVp4nqFXz7zPp/ksghJj2dLN7CAAHKZIHZCWcDHg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by PA4PR04MB7584.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 05:09:34 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 05:09:34 +0000
Date: Wed, 23 Dec 2026 13:05:34 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Lukas Timmermann <foss@timmermann.space>
Cc: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>,
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>,
 Johan Jonker <jbx6244@gmail.com>, Joy Zou <joy.zou@nxp.com>,
 Ye Li <ye.li@nxp.com>, Raymond Mao <raymondmaoca@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
Subject: Re: [PATCH] power: Implement a simple smb347 to enable vbus on USB
Message-ID: <aytWnsUPXCkVH2pn@nxa18884-linux-1.ap.freescale.net>
References: <20261220-smb347-powerdomain-v1-1-c06398fbcbc1@timmermann.space>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261220-smb347-powerdomain-v1-1-c06398fbcbc1@timmermann.space>
X-ClientProxiedBy: SI2PR02CA0017.apcprd02.prod.outlook.com
 (2603:1096:4:194::17) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|PA4PR04MB7584:EE_
X-MS-PublicTrafficType: Email
client-request-id: cd82640b-8db7-4c8c-ba9d-ad65c80b5ff7
request-id: b2734203-681f-4594-1cdb-08df60b2ef1e
X-MS-Office365-Filtering-Correlation-Id: b2734203-681f-4594-1cdb-08df60b2ef1e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|7416014|376014|1800799024|23010399003|19092799006|10067099003|6133799003|261028144727099003|261026121527099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261102123227099003|11063799006|56012099006|18002099003|22082099003|41080700001;
X-Microsoft-Antispam-Message-Info: qEKpTTEL3YrWLyl+bFghu7/1WhIT7SbZzbNtE3Fbqf6uKTx51HjSaNoAfNOkCB0Z4K2xQ5+DdxU/AAr14lswr7XUOytosOPg6Tmy2FEsHCzrUGaEefvUkld1ZTdbAdc/qR/gmYOsKr/QYFDPFKA3Q8ZEenaGBHseyWk0bsvk6TXwjpBZZvCveH7bofmtzKnllcgnxuhWrdIV2HCL3VUpWCuZQLnyGP7np/Bsq6Olyz4ySWOA567PbKBeXX31ddjR7YQ84gdd95LAV3tpFFQddgu0spgtNMewbp+tF+erC+++WkEdzApxu5BRTWJEAWY1nXkFcxLV21vLxErtwu33sIw0nbOYFaF7etCgip+JmcpudseRn4M2+E8TtIzZX6tDkZSpJ9nlcJe5Rgxh4/MB7dGLnhoEdsVdQmnk3FeDXV5YYkSpJwxJHw7J+XuZbBuM/x4aRSDr67CXq12KItpX5Xyig+Plk6mmdJ5O40wYPeiSSjIBvqUHAB6My2swlLy2dC52wRKqRr9dVpOlW1OHfr85B8zpxOmjb5I7nRajAUXUfeCwWDolknyDhtgvBi56Wa1FhPj8+by+tIq6JOjYSWBfGhZhEOsyiR9/3G3nSnNgIrK3RKsI3OJq5ieSTCbTxWmJitYNZOU/LKG989bw2wdSaAs1yfr4aoCSKP4w0OI9J+5jsiNxUlUjJ/TPuB4p3kzNFKRqp3R6wPAY1b/wcZD9LUA+YkYq73qTUzbJX5Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(19092799006)(10067099003)(6133799003)(261028144727099003)(261026121527099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(18002099003)(22082099003)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lVY2BbPpHSng0SW/w2ajtFRyjxqwF1FbrgZoHUH9Q4+izzYbTce2B2y4INjO?=
 =?us-ascii?Q?QGWWwTR7OmGc7iVfGgqgSbXUTsjjRKoNfOkG++iSFpbsoOPrkZQbkHfDYDBS?=
 =?us-ascii?Q?Z34hFbst+Iu8VLrzrlDgPQCmp7gxUH2dyRXPxzm9ftjHVterDb6e0JLpv55x?=
 =?us-ascii?Q?2pnGKf54ExrJkFLQGPIyJ3Xc3oOzuEVv3L2Iereyc4a7cI95AiRFfiaT6ekx?=
 =?us-ascii?Q?HTbIStpsHHc8iwWj2mnMtrPa274BZg08uJA0NUsP2+pi5f1VXL+qTzemmJvR?=
 =?us-ascii?Q?SEQLbcTK9hhRj3E3exEb+O0hXVENjp1AYutr18PaTZUTwrAh6rpNaDp8SxMd?=
 =?us-ascii?Q?efDA8BZv6B+IkYzrxEsLw6kpTfSc8cmntVd6sQKBGjwh/mDcFsdxo0rxCJD2?=
 =?us-ascii?Q?uS/3sIxti5FiQe7T2e22/sTLeD9kPJ1M9FtKn9g8JfTUqbKqP0jgOK5ctVXg?=
 =?us-ascii?Q?PB2cV64GKhkLsXg+8VLeSnYT5D7DN9gdDbdL41Qn5MHGunen8RP764Yla21g?=
 =?us-ascii?Q?tvEds8V4qGa5Xa3mCCy3v/4rUg0N/IcjQbSmjBWjKnx9a+FKXGIczYhiR42L?=
 =?us-ascii?Q?HzlC4AqK3BA2iOvEeWrWrFotTd7J4zYT0gc/RMrGBf5d75x1ljjuHw56S5LA?=
 =?us-ascii?Q?avl2xRj65WBhl28rrgIqLjquiDP2pPyenUul5CYdMyMMY0vz3weIzcixDu5p?=
 =?us-ascii?Q?nAWYaHyyzOJBGGbo01kgeMrZy/8InzRfYLrONuMujuHMcj7/nL+E1br/B4Q8?=
 =?us-ascii?Q?1kDRDYF/h8ORgH8bYzpKkP1NDJo9tAPlanVyhxioX0rD7LjX0HnlOiHSOWaV?=
 =?us-ascii?Q?O9/VsvSlTYQ3lx5W710k7jvFqz2ti+82TCbwzQpb4wl91lVoPWlWNzISsoiI?=
 =?us-ascii?Q?F7FQPltztrJmV+28WDX2wJCTML//ZqOcV/eS32cKux/TrEOZE/vhHl0ZkEWI?=
 =?us-ascii?Q?HdZN+ylb/Nipa2AEynQqhEArqIPe4m88P2LAF4+k8LeJ9z7VHge8gixmLe2f?=
 =?us-ascii?Q?7R4DYToG7xUCmmtnB4XHZjAclvMFArZoh8uKZGOK7hpCcrrmGFh3bjiyKxCN?=
 =?us-ascii?Q?0ah3CEIkLAUOKL+Zy74k6RzMbO+iaYFYdhoyMhpv7dglAZAlBtmt/OP3iQRH?=
 =?us-ascii?Q?Ei45y8PjrJumvVzL0e14LAY3coX0M6/dqv+Eo9tF9TaEF7SSiXIUAwFUkHxh?=
 =?us-ascii?Q?XBEqn2WwdlZsnRu0/mIp81QIzB56tJaBasUq5ALYY1Wup9151APzIsO3DT8M?=
 =?us-ascii?Q?88ZqPLb+3L+63FET9dZyDyRQk7h2wzg8qXuXoRY4K1xcp7OsW+GNTk8uR0YM?=
 =?us-ascii?Q?bfjCy/zVvmmb1TzGp6HJIwICHFRpUj+SVR60has/xEKVK2OM/sibJE44NsqV?=
 =?us-ascii?Q?g8Dt25P5UnrpSahxx65RhfWeSJcAWCMd/r1go4xKPAfFFHDTHX5970a3kP86?=
 =?us-ascii?Q?rBeng+ZX4g1RnHQzz8T+qZIWbnW8TWo+SCynJJoPGVbU7cH8PXPR1KEPASQ7?=
 =?us-ascii?Q?zGHisEfkqpCNjuj1pJLAO0GwKiJHGtxpXy/vOsor6XtwYjZeUNnJQ8s6Ld3p?=
 =?us-ascii?Q?fIUiTmWnjwyuuKlbvpZq6hSgzC3LgXJ+pGM9Hnu4InyBEzXUq+mPnppQcKun?=
 =?us-ascii?Q?OSV03sqVIHaYAAyMDUO3J8FCcDAxn+yIXnmUJk6StHnXpvoibCNJ2C7lPFdF?=
 =?us-ascii?Q?TbcLflApvqytsRSqTzDbe4xA1Uo/TEM52oGR8S3wI4M9nSpF188msf/6WpU5?=
 =?us-ascii?Q?HVeowdbKzeBNywYpJuDMGJnV8m8ewfGdvpx0rU6tXSLWylyXGES5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2734203-681f-4594-1cdb-08df60b2ef1e
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:09:34.5153 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g6DmwrklScpioqv/C5BDV4XkhtbQILG5EHdwgWNNi9yjQn1KPsPwn7oYeuxXZbzUOPD4VELTcdAvV1PUTQo+iNcgHZSlONtlvN5rSbipoAo3P2wVV7vTqLgu00c3qmMt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR04MB7584
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lukas,

On Sun, Dec 20, 2026 at 11:52:10PM +0100, Lukas Timmermann wrote:
>Implement the pmic and regulator parts of the smb347 charger ic in a
>very minimalistic way just to get VBUS out for usb-host mode on related
>devices. Further features in regards to charging are omitted.
>
>The pmic part of the driver is needed for basic register access.
>smb347_regulator uses this to implement just one regulator for the
>mentioned VBUS rail on exynos5250-manta.
>
>Signed-off-by: Lukas Timmermann <foss@timmermann.space>
>---
>This patch implements a very simplistic driver for the smb347 charger IC
>to switch on and off vbus for USB-OTG. This was tested and used on the
>exynos5250-manta board which I intend to upstream soon. USB-host mode is
>working with this IC providing its VBUS.
>
>I kept it quite simple and do not touch any other functions of the chip
>as this wasn't necessary for what I needed to do. I'm not sure if this
>is intended behaviour for U-Boot drivers.
>
>Currently still missing for the exynos5250-manta board are multiple
>patches which are partly already in the U-Boot mailing list. A USB phy
>driver is still living in my forked tree and needs more clean up before
>I can upstream it. Until that happens, this driver isn't used in
>upstream U-Boot.
>
>I had no usable documentation for the chip available. This is developed
>after its linux counterpart. To my knowledge the USB-OTG power
>functionality is the only power rail this chip controls.
>---
> MAINTAINERS                                |  7 +++
> drivers/power/pmic/Kconfig                 |  7 +++
> drivers/power/pmic/Makefile                |  1 +
> drivers/power/pmic/smb347.c                | 82 ++++++++++++++++++++++++++++++
> drivers/power/regulator/Kconfig            |  7 +++
> drivers/power/regulator/Makefile           |  1 +
> drivers/power/regulator/smb347_regulator.c | 70 +++++++++++++++++++++++++
> include/power/smb347.h                     | 18 +++++++
> 8 files changed, 193 insertions(+)
>

This is a charger IC, linux use drivers/power/supply to handle this.
Have you considered use add a power supply for this chip?

Thnaks
Peng
