Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75977606A684
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 12:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sLXFssOr;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=ElpimEDh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3981E822DB;
	Fri, 18 Dec 2026 12:53:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gilLdNS1A_lr; Fri, 18 Dec 2026 12:53:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B86E4822CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797598414;
	b=YoXSG+XOm2b4hIFjpC7ahSRvt1E78ZWM0DcKarYISMoVHWSpjG3S8RmXsHH5cka1h6cP
	 Q3KpCbauoNJeafheWqzkOgwK2xejdTVKXf9vk3HOwNmxChfbqvdA4z9dsq0fbY2NFMejm
	 3YgRUZEYIw3TdRAEtpDxKGUmUfmxi881iXSr/hXsNBxNo0+SX7lzHks4i1TJsP1Qr2ktK
	 cHcgZ7KdHydAUu2f2AzXUjB86WW8+BsizX0RwsMRF0vlMjlpvaZT9uwc8U4aaeJveqCKE
	 qy/l4TE3/U6eD1UiBINdNaB6mXbrScWMEoZUdzu/4s5S0RfNxb8aGb2YH6MkcYSXOkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797598414;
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
	bh=/SPSWOKWeX2NqgnkhmeaYfNJU4czZeKt6cdQ1X570sE=;
	b=NMlp264PHqYCdRDNpukeUsdnJv8/EWPtl5CrxvFlt7mDS5jGcI+MDd3Xa61SgzryjofF
	 z1mIC1Fq90SHSlc+aLR5aVeVdBei0qLUOErUYYiAnD4TWmFW7YzmsZbjIcYsOh7gJTKCx
	 5+LxHSBts2ipX4Ez3FzV5VWlRmbmW7GMHq49f98eCLvFIeKgHZ/wm1Iz+JCSziFWDcmY/
	 hdN4Ev6uphGH5lmVxbd/xFA7RihHdPpEltPCMomMAcwgMOPJFCfk7LN5+2G7lWjLhNVvD
	 4GPObvAh5NNVe+aXHZAGH1WLZNOy4867LjqXUXCSoD9DlMfgRzqPk1J2gqaNJkh07JQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797598414;
	bh=/SPSWOKWeX2NqgnkhmeaYfNJU4czZeKt6cdQ1X570sE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sLXFssOr82H5SoE5B3o5OGch4Ry3a7uw4lWalXwTGqRq5m0Ti949P/o23wdBg/PSm
	 RdfyVnAjHKP2l25fyUK2iIskYcg1Lt9nPHGWvBQEVgHl/3DZYk+ZOPGtRQ3cAwKSSs
	 X4g6LTfVqwsVGCVik15ZJRESFcJesM67sFh5FT6FYMzWBOqPhaMKpK2H6O4zzjQLFN
	 5usIaASKgigFT6g55/5hW/ofxG63RznwhfLHzyv8GPkxiYKQv4y4b2AlZs78q2K+YZ
	 JFEi3sCxN4/5TZwR7gOtNrFwQFDLMaReOpdwegLcm3Z5l5zdTkvU1abl6ni4u0wRzu
	 2paN1Pod1oRGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B86E4822CF;
	Fri, 18 Dec 2026 12:53:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0ACA12B1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:53:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E5595606FA
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZXmLyYKBGJl9 for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 12:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9764C606ED
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=vladimir.oltean@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=ElpimEDh
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9764C606ED
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 12:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/SPSWOKWeX2NqgnkhmeaYfNJU4czZeKt6cdQ1X570sE=;
 b=ElpimEDhPKL+clwU1tETQgf6L1eW/fSGGW34/cAfz0+lZjB9G+BJQDh/fc8Ck1f5qnqe3WHHsyI34u1e/spGD2l3Yn0lDubeZ/x6wdeLHXbI3aAwOYymfUm+OL25EVi0+dj47xf85SsF4jyCGD0ldCeoujoZVV8ZrPG4buRurGRJ/SEMVF5fxnGTMv6eMmuYC5mP+g3XLZgnhyZiaOtaZIxO6oXunUVsEirFk3Y9VsdYdBP/irOlDBpOSbQAq6y81AKCGq5dwKZWyBmU1tiWwEzppMb4E/u+Oxs8arNTkea5Ji411YTTksRx0cPkub8KLpXgXgjvBSrJJtFX7MMqwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by VI3PR04MB119722.eurprd04.prod.outlook.com with HTTP via P2P;
 Fri, 18 Dec 2026 12:53:27 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 12:53:27 +0000
Date: Fri, 18 Dec 2026 14:53:23 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Patrice CHOTARD <patrice.chotard@foss.st.com>
Cc: Vincent Jardin <vjardin@free.fr>, u-boot@lists.u-boot-project.org, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, 
 Tom Rini <trini@konsulko.com>, Fabio Estevam <festevam@gmail.com>, 
 David Lechner <dlechner@baylibre.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
Subject: Re: [PATCH v2 1/2] pinctrl: Increase length of pin name buffer
Message-ID: <ayT4Y9TEp9EvnHcb@lxl00025.wbi.nxp.com>
References: <20261214231819.4099429-1-vjardin@free.fr>
 <20261214231819.4099429-2-vjardin@free.fr>
 <463f161f-674f-464d-9f81-09ae504eec6b@foss.st.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <463f161f-674f-464d-9f81-09ae504eec6b@foss.st.com>
X-ClientProxiedBy: VI1PR09CA0127.eurprd09.prod.outlook.com
 (2603:10a6:803:12c::11) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|VI3PR04MB119722:EE_
X-MS-PublicTrafficType: Email
client-request-id: bf9f453e-a416-4baa-9777-aeb340c12da1
request-id: ae9f8597-c868-4775-a559-08df5d05e8ed
X-MS-Office365-Filtering-Correlation-Id: ae9f8597-c868-4775-a559-08df5d05e8ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|376014|366016|23010399003|1800799024|10070799003|4143699003|11063799006|22082099003|18002099003|56012099006|261009223027099003|10067099003|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info: HV8SKcYRvWaLM4IoAcO0ytDJAHo5uRRa9ZPDjmdl5wVUquCNtFOmiV8n4eCftdclI4B15vAO7rEr5j27T7WZIsWbvum3tpy0SniWilwnQFa5dC3NwDm2hcD83O2pHKMzwpRACllaZEsJJ+zeNtlle4KdHCrjBLH2xe5Xwpgx1M9dtcmcSZso6aXyofMKw0a59ajki1XUQg9ezS3P/FhngCKHQldPH6m6B/pSHLaasqbT6Ksu6k8xWwONmWr0roHAFsPRRo6rXsU+MKmqLV01nagWAx93Kw5a1zlnukxGxoVMVrpqKFrPiAt+D5itxeMz63ifVCsKOeHTfEp6lzzbRKM/IbxqreAnRUKfY08u6RIM7CdSDf9I3R727vJvKACC6G+yNXTvV84Xn1ZIXzuXZQ7yoCpKQbn+ENayz7cwRyH/a6OHRSKVKOvE2Gak0wO2h5g+eAMzdcdxHZ2jLQkaHuug8906VQu5AKb7l63sltRFfipyGxRy2ppsEudP8Zm6En6PhXLKZhKR0SNQ2L965jMYQxNc7dwisEv6M45FNpkM5f3hQIPsUt0XRZ9ofvr1CRObrylSiWdiEsNYR3K7wZ2jzds7c0xQFUCRYWipwRunIQuio8w3NLhttTFIZLyScuHjE1+60x+UpZMTjVcBpeoWoYcpXcHAaMvWqx1MX1aVwOZE310qVDuItHV+Pqkv71sdBWuBG50VRl3KyrEtgA==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(376014)(366016)(23010399003)(1800799024)(10070799003)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261009223027099003)(10067099003)(15866825006)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oMAAMvumEQJKf56tP2hTz3e0wpz9o9GuxbNTLDHj4AeyylJHMkVxnm8JToUc?=
 =?us-ascii?Q?Hsy61v9e0wq+r3T1Mr79lRQrTnGHs2bsPURW9/xE1FSoyfKrehUqY/qOgEN9?=
 =?us-ascii?Q?Fg0p8uKPoZk1Ha/6DOt/UUxOjP/E1Hj1n9Jvck/Mb3s4LUS2PaXPkhaM80FO?=
 =?us-ascii?Q?Qk1THJvR2C1gHV7IXcr4op5FlWX48vQIwnDprwop5/8LLQUJ9N0dcyITZrEc?=
 =?us-ascii?Q?lOPdkuffrGEy6Uce5izzOJvfW17BDoq4W26Vh2kYmK5YpDOsUrIVhiurC1+0?=
 =?us-ascii?Q?tuneXVRwRFKMcOTE0zAy+tUoPezOOPWS3ZrB6+j3C7TFgr4mHJaBJ45pSpPb?=
 =?us-ascii?Q?urb5d0s0a79ljPai7/8Y2nDTxkfzsT++5yzrl2ueF/Coq/8RZ5QAkWc5cU99?=
 =?us-ascii?Q?oXX+aC3jBryvMrD00qlBOZsbgZw8PBvO45nd6ICZKwhcHz6vryF9oYpnZZo9?=
 =?us-ascii?Q?Q30T2anO51+L/SptBdBjXjBKYjNkv971HAYgkpUScatWo9L09g9QVro+VGR4?=
 =?us-ascii?Q?fJOXRKeXDyeTg3kiBc/HbE5DBdBPq9N8prfnI7JQICcQoPKrC9vWBbXyblmk?=
 =?us-ascii?Q?ePZzCymrVeQtNQKmvuQct+xuOFkpzw6lOo/LxiEqIa1oEas/RvGnWG8pMUpG?=
 =?us-ascii?Q?rCWjA3od9RY+NyXiPhhOzY2ZNMUhGk8v7B1PblNu7xg+nlS2e2ioiWuWDIRc?=
 =?us-ascii?Q?p76xEL1Enhs8+1Kz+dvd3oVOSK6ZuLpyXz6jxYiGmnON6FiI+IcuF3V+nQsn?=
 =?us-ascii?Q?6HoVveRcX9TsrsBTphEm3MUiCCAXvQW0Ed5tJUVsDn2ztuM4QcymDumR3jnX?=
 =?us-ascii?Q?8PqNVvfesUY02vR5XJejqPwdo7rJRvU/DDWLyYGRl9B4K+MzmWIh9GJQRLmL?=
 =?us-ascii?Q?Zn5U0Ib+pr1r174x9gYrTTX52rcEeAckm1L6sHZD96SnWnTPN9wLgvTrNgCR?=
 =?us-ascii?Q?fRa3xLwziPS1Nno1Gz1/KwIgHjX+5FZqU9y23c3FcLYf34gegJkhGOBPX9pW?=
 =?us-ascii?Q?fpVjApEGQsyYQog1R4l+K2vYO4tpEwzuNYUAsSK6gsai/cQ7mN5Cez8vmg2q?=
 =?us-ascii?Q?ShW0dnwm92yLU4I96T+OMjYuPxbrlbFzOuajF/LA31yFz5iOocLosQI1AGNH?=
 =?us-ascii?Q?cYHVem0Etamejen/m883YgsFc1D+QQtkW+kMj9JIBAP3UvTeJbUCi4c4fLop?=
 =?us-ascii?Q?xAekkhC2u5ezINNsH+bQ/96ycq9BveypbgmRgJGIXU+zKh4BXjh41FuvcEs2?=
 =?us-ascii?Q?kukHA7whONAg3TV8lAN1NOiG94YzYH82tirZ2EKkcNWv7dnV/6g41d3YhxGC?=
 =?us-ascii?Q?Qpirb6U4uFq037O2pHJfpfg5o+mAJZCsrFmKmejJxB7X34Jsl7QHZmlovpcs?=
 =?us-ascii?Q?xvMnWgsS+Opcbd17NW19i/tI87s/FnNAaEO4hMQjzXRMESdwLVzHSyx5W3GJ?=
 =?us-ascii?Q?zfYIjgcBffUpApe4JEVVZiAObfUPBNeRHSzfG/FkM8flXaotGIQsayMAkYCp?=
 =?us-ascii?Q?Gp0kXrTXDGmXWiUGO6ZzIPbL/bdrMw//X2DgUEBpBCRGgjwDgzC5bHZf8nkw?=
 =?us-ascii?Q?SLp7JeGedg2arTDRwqouHnWjFEjMLjIX7S7rXz0eOLho08XiH5lRvkgmnmA9?=
 =?us-ascii?Q?NEoXBnmhTJxuO2l0Y9LNPsrcQv0aQuRKIZeHnofjgNjJTkClJEfrW/c2qG7y?=
 =?us-ascii?Q?3u/w1bmKzCzyH/+19vmMkLvMzVOPHtB1BoHiI9NcCOE63RHhUSjxxK11llvn?=
 =?us-ascii?Q?vF3mGWEME1Zrxock/y3I79AhgiVjWV7kS3bKZFdZc054INVhKhruBHgqrF/C?=
X-MS-Exchange-AntiSpam-MessageData-1: pSt6FQ8SyyXB8GSX5jxSyCCOn6IA3ooyFHc=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae9f8597-c868-4775-a559-08df5d05e8ed
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:53:27.6456 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g+TAlvSugYEcUnVkcSOjq8O/1gkuX2PKExkzcoDhkYzIrn1SFs1zq15rTzXWqTypAdzjhwIETVpagLh+o34QmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR04MB119722
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_SPF_HELO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,T_SPF_PERMERROR autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 08:38:18AM +0100, Patrice CHOTARD wrote:
> 
> 
> On 12/15/26 00:18, Vincent Jardin wrote:
> > pinmux status copies each pin name into a buffer of PINNAME_SIZE bytes
> > which is too short for some platforms.
> > 
> > On the LX2160A, xspi1-data74 and xspi1-data30 both become xspi1-dat:
> > 
> >   => pinmux status xspi1-data74
> >   xspi1-data74 not found
> > 
> >   => pinmux status xspi1-dat
> >   xspi1-dat : flexspi
> >   xspi1-dat : flexspi
> > 
> > Suggested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
> > Signed-off-by: Vincent Jardin <vjardin@free.fr>
> > Link: https://lore.kernel.org/all/ax--CuE2f32nxmut@lxl00025.wbi.nxp.com/
> > ---
> > 
> > Changes in v2:
> > - New patch: the pad-mux names are cut for pinmux status (Vladimir)

Tested-by: Vladimir Oltean <vladimir.oltean@nxp.com>
