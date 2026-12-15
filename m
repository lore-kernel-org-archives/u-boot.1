Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EBF606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zUnEbVoW;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fGtjLbJo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8302C8104B;
	Tue, 15 Dec 2026 13:19:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qudfy6H0yQg5; Tue, 15 Dec 2026 13:19:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2390C80FBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340774;
	b=FhvplHNe8zf1KVQQCO0ZtnINgbHpgLptUMM4u/TfUFPnSVsH4qT4qw8qGQ8/Znu30z+g
	 lprRNtlSJoFC0m/ed4ux8TOtSHz/L3PNjNQ9I5De0v2Pc0p9SJmuLKt86MWI978qd1QIY
	 Em7nCd9lTEsle50Y1eAxr79cy3dYnQc0BL/DPBBor4IqkOudQUS4m67ETa7d4v2h+0oV5
	 gzdGX0olmtyFK9jUhHuGPugvHhFjABu7UU8i64kBbNj2QuHoWfuIbTRhAAABgRpQ1naaI
	 +9RLfhpJHXVC0WGkJuGfaqVNxz0MNuU21BeiZbfxK1/ncwB3Pxy26bIkCCy1r2n7t1A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340774;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=B1ihxqU6k7gnE3go2qJgdiCegMS99M6WND5qwTMI4jY=;
	b=Z8FpwgAKm2kmXnxPWcSFhNRam90LidemJ2TaIe3g5qlUIp/pNkyGaJ1XxpFwgOAxfnww
	 /yOuysHGLNuJX8RAuiQDDeNyL51IAiWVRntb4R9x6cQrXWoevYlDRxUeaHuNnL4AIdwpL
	 Hrc/RrSyS90vi998+/aH1AeAgZwtjZ6CjL6iXzdlLkLdLeUpuqwWSiDYEUgju347AUN2I
	 RmDtVDninkvs8z8WSK7lrRg7nEaAuup0jjKRmobP26HVTQ2DpqQiYVHTcvtiT0RjJqzMl
	 XAdaGpb7hoTV5aXoMiDo84u9jvdmpm8E9bjIIgviGlJJU3A6yIAk8L6oRKW2ooZk2dw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340774;
	bh=B1ihxqU6k7gnE3go2qJgdiCegMS99M6WND5qwTMI4jY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zUnEbVoWahMSkjRbzb15lJ93reY8PNsXvb46pM3WcKf4DfBPHjKKuspNIwPz6jEHi
	 yFrBRMHj24wUN98PE2PuoyetaAxVEdflAUSTx9+29m85qGjRSQgdkrbJvMU/Nwk+z2
	 6G/r16gK5+8kgDXosdMrJuQgGpauqGdaYZ5uZnKlHxD/Xt/+UiEL14321dP6Vbt7QR
	 sgJYxeQzP+toSpqKvOxLSPmRO7a+ulepAdf1MB4IG/uHSXtZJOWzBQqrI9ucu1qqZF
	 ODldoxaRXj86R/g/UhFPXYoZrS/Q2zNk/yY0ukdcnTb4ITGNonq6sC6Aitw1Z4cUqE
	 IFyjAZMSAY/AA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2390C80FBA;
	Tue, 15 Dec 2026 13:19:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 45EBC25C
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:56:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 42C254005F
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1CeGyoiKvmon for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 08:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 169B640042
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=xu.yang_2@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fGtjLbJo
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 169B640042
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 08:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=B1ihxqU6k7gnE3go2qJgdiCegMS99M6WND5qwTMI4jY=;
 b=fGtjLbJoAgWRPDpuJLgKuYNYrla/rk8RYIGrajIc7+9dGxoMpXS4hXzLhAekCLFpTt04SLypIjzsHRKit+KPtzxIuq9e102f3R3fQPIp2t2PMu/zzkr3fVLphXcxPCPozjhVWGRRjQsxEEf/kC2yv9HEkOEy8eYZ0upq/Bjmy6afH84+wK8fQ7kON9S8+Cm+7rjLuTMh3eAmxTvYS77IxmsTRfrOjwzaeADni860fBa7IgwclVmkXxo0/+o+Cc7fxZyT6PKYcoqHdAAh/eSIMcfl+xVt2RYRekaUu35vVUBs7oE3zH8vWyUFaVLimbrR+VGjxqcahYj43KHcv44AnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by DUZPR04MB9781.eurprd04.prod.outlook.com with HTTP via P2P;
 Tue, 15 Dec 2026 08:56:34 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 08:56:34 +0000
Date: Tue, 15 Dec 2026 16:53:17 +0800
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Advait Dhamorikar <advaitd@mechasystems.com>
Cc: Francesco Dolcini <francesco@dolcini.it>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, u-boot@lists.u-boot-project.org, 
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Xu Yang <xu.yang_2@nxp.com>, Fabio Estevam <festevam@gmail.com>, 
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] usb: dwc3-generic: support i.MX flattened DT
Message-ID: <jb5j5ao2exbyerjoa6ul5epgvndiuiemlizxd4jk5eu4vlm7uu@zjwutnnfc6rf>
References: <20261204151537.333228-1-advaitd@mechasystems.com>
 <20261204190844.GA330505@francesco-nb>
 <CAAPs2HRQvyXHgs1_GdkHHkA+_ecEqk2aNC50QQ7HjLBD7gqJjw@mail.gmail.com>
 <udutappwgcetj46ceyugohsgp2532oe7s5woqrbulaqdmzavdq@cflt3twkgch2>
 <CAAPs2HT0RSu_EcbNKmfrNnu2iBySQ3QoEeRr2a+r8M2qcM2uMA@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAPs2HT0RSu_EcbNKmfrNnu2iBySQ3QoEeRr2a+r8M2qcM2uMA@mail.gmail.com>
X-ClientProxiedBy: AM8P190CA0025.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:219::30) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|DUZPR04MB9781:EE_
X-MS-PublicTrafficType: Email
client-request-id: f6d5fb12-63ef-4692-9d43-ed6124d6d465
request-id: 27790101-2bc6-4948-7e59-08df5a8951c2
X-MS-Office365-Filtering-Correlation-Id: 27790101-2bc6-4948-7e59-08df5a8951c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|23010399003|366016|1800799024|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261022105027099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: Yqac1B6DChRD49spoR5mnEZNSGvbQ5CNUiFIw5hvC2YfYzMO7X0pf+czC2CyDIuM8gD9y/uIksw9F/EcS/bEVmWZreI9t0DEH84TZzsk1DY/UVaivdjWeoutPo8fM5mecj3NNunnkDJUvQmlwIyphFOCgahxciahr/UZUr6wZ3FlV2MnbCg0SHyjkSZ8ichEdZIZPlJ4kzLhVcyPa6gJZVL97PEPyhcpBKgbwunXPa/14C9Lbd6+yS+7zqAujd+1Y06F1gnVdG2pBiIyhg+vw/2uLCSOhyRFgOTZgmCnSK5vZMxUUWS34CZx+vdJUr/b77uNzAypNiQDggMnx8gfsMKQ3c7JzctwEY12j8GpibRt7qTmLIRfzwgllKH+j3Gm4Py2s70qLWOXn4+8P007i+DpzT6aeorII4rAfDwA9LUfaKTDu7ViUxGcmIsnSMp3OzjUSiwXIsaDfMmfr/E9OXl8Gfs3B15+oS6gb13NTPRTjoadQJAoYR4I9zVkKVpb4mbs4WEpaO9ISnyrK5xE7dvcQQWWP3RbJMzuqJJNUgSr42kkSeIetioOPt60Srf9jGs1HHIuXYLZsKNyz1j11AdGGiB3Gq/8abZcn4h84Q1PO7Z/3UPLh285GVA2W1zRfACst1Ejf9Iju/N/0sVkG/CLhdarUa43eO8h/J6grGw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TQedNCumBwcIY2lfBLJsenuMvzITBJr+FAga54WGutnv4JHrXOljvPY8jF9e?=
 =?us-ascii?Q?lA4HycL92E4OzTh+8v4/L+esH3W1J/URUT3M6Rzpb3+tMc+EOD8X7P8YFvRe?=
 =?us-ascii?Q?fYG5c7y0RacBeERVNRz0rR3hCLfNakb59vqHgkgbHS0QXRcNtXfx8ePx15KJ?=
 =?us-ascii?Q?ATxbF7UDWT+OJpRBX3Tb18fHadsyZMRGKwO7UQag5Hb5mOkqLPkhDSrPdVaj?=
 =?us-ascii?Q?CAXdXwn40syRcx8bkQiHR0S8e3C/wIr2F4lwHHxxESMSoImH8FnwOUW62yft?=
 =?us-ascii?Q?4kabxpNkJwhufV/bZT1sKSODn25uq1V/T6BFabfZ/z+rRZYwU/Jc05bfcynh?=
 =?us-ascii?Q?1wFFdP6Pw3GAQd9n7nC7DShZ3w6aAVc1eDLIP2Y+U0J+DnFTR/uKCJWIs6fp?=
 =?us-ascii?Q?ReXWoixqXcPrC2ysyMqYoYZxHxg9zVFqvQxQCkdClXjWXYgdX0MYPvGyxvSu?=
 =?us-ascii?Q?RjYh7adXLmjyDDzAZNWp1WpdxZb8QP/78+4zl80cr6bwzi33CgxYV2BkrnlL?=
 =?us-ascii?Q?sYKqNTM43uHLKyuAhFVdFMHk1cdwLIRwAhgDxcM3DZuaAOdCh104q+20Urmi?=
 =?us-ascii?Q?mJGFN1r5OJrs0bJXt8pZImJj7W/0Gw1oBiyjW/O2imbIWxAIjfsMhqRiP7lN?=
 =?us-ascii?Q?r59m9e5TVY4opvZVxsN9zTCDkKsF0+Ezd0pbXlVPkl9pESoNQk70r9GbKntL?=
 =?us-ascii?Q?WhjellgKXiwqmQa22iT67FXvN5IW6wMTnBpr3rY4SwQOVfxEjbawYU7VjBHT?=
 =?us-ascii?Q?1FLDb5l7qzydaxF9bgOCMt9AuxvgvssY4l88H+b18HTphcRXP0UqmpOb2u1+?=
 =?us-ascii?Q?2L2LP15nGh0mgY7faPkDamie6arccpwhmAWwFKvUgFev2qK7I0HEVm/mGzY8?=
 =?us-ascii?Q?kA557p69kixihLt80qqM/Ca/aAGB6EiKcD3EFQu+Re4FEx33UsMM0Xp9TdeG?=
 =?us-ascii?Q?iGFbD4Z1sxrDx0keeXyD0SSYlTHykQ9kvTD8p06tb0v14R3wBPRM6EKD5222?=
 =?us-ascii?Q?MtIg/IkA6tLveCfJBikg8/8QB7ueDdiwQZOwEpvFoaLPUCCU2JvIWctqemln?=
 =?us-ascii?Q?bTeGgi1/h1fmyFXRyHVl2H6Y4YhBpf+jwZA6F8oXPNWDYVcgwki19F5+ViXY?=
 =?us-ascii?Q?fE/eDhmeKrLq5r4kpxdss9rjN8GjxLDhD/e2CyQxNVSa6PAiuqgABIBWcY5Q?=
 =?us-ascii?Q?bx/NfiJL8t7UEg5pDasRA30LySAspR0e4HoT+tdkxpUtQexH+Ra8f27kWt9i?=
 =?us-ascii?Q?XrUpOR6lhQfTxhRvma4OuLDXd5jZkyOCocTfmQX+/i6fReqs4qgOKu2YMq5X?=
 =?us-ascii?Q?3ZYRkTn9s5cS681/CAIO2b19yvAaxflrsiILE1fa0djcgb1RrSA3GWsmz/Zr?=
 =?us-ascii?Q?aLBCe2AMfWifoqYmJrlEcqSCHPaaHlstSSUnryoxi+1btIiarLYxiYdwTY4D?=
 =?us-ascii?Q?67E5GY818C+1vtTn5YMLW3mDQg0s4hqABwTyECbU1GtxXaqmqxwQNKmDw0K9?=
 =?us-ascii?Q?Sn+aw86XaFrBBIRlVt+TM7rPIbeOQDxNCRySFeksbypYK3yILDlw9fCqQnNe?=
 =?us-ascii?Q?Qf0hDW2FrVEBf2Jh1deq8csZQTiIZgv1eU0vfb3/CxkGVuvzMvHAGmCWoBk4?=
 =?us-ascii?Q?zs6qW+cgSYm7RsNb2jahvI7KIi+bk672M9+2gUt8VhAa9+MlT5YJq7c67v+9?=
 =?us-ascii?Q?rY6GX1G8f9SVnyjFvJW1gIO9mEnby5+o8xQ9PWALNBR1fGbMlQTrR/q9waM/?=
 =?us-ascii?Q?v3z8SfWdn3pv0dLwkD5ppUKA6ceTz/gL70vAU28wTtISQNda1oU8?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27790101-2bc6-4948-7e59-08df5a8951c2
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:56:34.1656 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jgpeCAQ5sgGE/f1xt7iZKs4iY/R4PHGOMMZyORhg58qPqHGHdc/k+AjIH9LLfXjVJxJP7ugKT8Mk3RnDfoReh8nJkdJUkmH5vSYK9dYFmE/Tpp7WM/gfDJf0Ytk4rwfY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9781
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Advait,

On Mon, Dec 14, 2026 at 08:45:34PM +0530, Advait Dhamorikar wrote:
> Hi Xu,
> 
> With this patch, the U-Boot dwc3-generic driver supports both the
> existing fsl,imx8mp-dwc3 glue + dwc3 child layout and the flattened
> nxp,imx8mp-dwc3 node, so U-Boot USB keeps working on i.MX8MP whether or
> not the DTS is converted. The same flattened path is used for i.MX95.

Great!

> 
> Is there anything else you'd like changed on the U-Boot side before the
> i.MX8MP DTS can switch? I can include it in v2, together with testing on
> both platforms.

No other change is needed from my side.

Thanks,
Xu Yang
