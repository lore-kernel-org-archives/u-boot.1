Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74897606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yI8f0rmt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hoQ+5Ple
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBC4680DF7;
	Mon, 14 Dec 2026 10:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3BANiwFVwB-4; Mon, 14 Dec 2026 10:10:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DCA0480DEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797243041;
	b=pPVoG7njMytnwVpv4VPSU43V0/lyZoHBHehXk0SrGR84/QbGORZuxJZbQRJ8KpTvUjuK
	 fhzYY8MJwmBSk1H36EBkFFCYj2twNN1oj8zrQm5TKW6/JGOwuq52uXkGD3eTPBNt4i04a
	 LgWHWIgsMuj6Bqeu2EOyEpDbxhLEZ7Xaz9Rplo9dk5KfDCRMEUA2P83XKYmuSMK9UL0Dj
	 wJ7QoZZd3c2gbRH0W3c0fVoCc3h9UnQBEQDXHaXgqTxaE71X1kXvlhNtxznKVwSVW4jbR
	 oPGhGIMOMfgcsVaRh5s6pQQKpg54dTcsVRAD6zuzLaOW9DTRK/Dnu2ekpwsmXqHKdWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797243041;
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
	bh=Yode+hSWshKiOpGnUXOUdx1nhNPv1wTzcMbnR/kG/HI=;
	b=s3RL+QbtZ9QLTGw0ZfJ2SmQOBzibOu2BQ0CODKX+BSGkkInXiKksoyu5AbTYaXBCVe1f
	 3439PM4K8Z3Kecza1Wy6cXxUcjntDmlB92gaAJd/UEoTcua23kgDuWcriCo1YOUA+9Dn2
	 SNP49jq4hUzM6oDzEbvDRui8WlVKk2ZxiUSdC8JCIlw7yPBIIQtksrtP6SBcMgN5oyJMx
	 1mZNKgFsNCt6PWCs+V+vJM2EiZkY1GhH/rHeoVFzL6V5C++WYaUVka1/9EXYtOFsOcSFJ
	 2jbG3v0RxLC5hlKv7EcjpaaJn7udJ9iYaciOpE4C3XL9bwSSSL8CYcs5gMU1R10BBcA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=fail header.from=nxp.com;
	dkim=fail reason="signature verification failed" header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=hoQ+5Ple;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797243041;
	bh=Yode+hSWshKiOpGnUXOUdx1nhNPv1wTzcMbnR/kG/HI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yI8f0rmtogQ1tTxtx3cMk5WbsZYQTwdj8nq+4etq2zI9WwkSnHwkmer/0rQ0OtuIG
	 aSEHPZFAWIq6bSWZAL8XS2Rkso2RcMOn0w05usKwELYo0KN+C3u9y6wCqFD932e6Zn
	 dQc+OQHpWrz+131FnJsxDqAGyi8s/iA604EV/22IT5IWkPhzSOFxl/6zDGj9rxyqIv
	 LXH8Ki+CFNhzMksk9zgyOQqKgctBXFtildbgw0s8bDWPwsUm3Y0U6gJmBCoa2BuLO6
	 jkVxobvOlmyqh9aAYY9HplgMiBE9eMS5u8ZYRXFDYE1voLjXQijMW1io6KpZ8AOY7v
	 fsnKKWQXVH4UQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCA0480DEE;
	Mon, 14 Dec 2026 10:10:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5EE4A2DF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:10:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 445D280DEE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:10:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GHFM484ewPE3 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10ADB80D84
Authentication-Results: smtp1.osuosl.org;
 arc=fail smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=vladimir.oltean@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp1.osuosl.org;
 dkim=fail reason="signature verification failed" (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=hoQ+5Ple
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 10ADB80D84
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7jmr6CKWTkypCxmfJgjU18Dmf3EkYlYFkukjX0u39hU=;
 b=hoQ+5PleTRfGt/m16zOkLEJ0yYIvtJlypnMFo6mB9GpUJMkGOOHE4fmg7sddjfORsgGqm1LixQa3YWrixpaImWfVpTBCNifBjoDFQ3IhFaVEdUHM8ygDzMCk2xp3zpWgAxWTUQW8MYz1m3FITjhPi2SfPKx8g01Y0ftJUkPrvoBHa71hxeFC74PUF1WgHjfqefthVmPNrnQOGXME62KTddRwfD2dwORz4r4+L6JOu69lQP5KpODbXYYklDq1ONIgsOKj/wQlUrzjVwp2vXw6Q5TukEu39VugWFkTrfN73AxqFl5sGnG1WuZ5840oy9g6QX/QveTiMSizF1zScU1rYw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by DU4PR04MB11364.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 10:10:32 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 10:10:32 +0000
Date: Mon, 14 Dec 2026 12:10:28 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: u-boot@lists.u-boot-project.org, Fabio Estevam <festevam@gmail.com>, 
 Tom Rini <trini@konsulko.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Subject: Re: [PATCH] pinctrl: nxp: add the Layerscape RCW pad-mux driver
Message-ID: <ax--CuE2f32nxmut@lxl00025.wbi.nxp.com>
References: <20261211095706.3622640-1-vjardin@free.fr>
 <20261211095706.3622640-1-vjardin@free.fr>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211095706.3622640-1-vjardin@free.fr>
 <20261211095706.3622640-1-vjardin@free.fr>
X-ClientProxiedBy: FR4P281CA0418.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d0::13) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|DU4PR04MB11364:EE_
X-MS-PublicTrafficType: Email
client-request-id: ac121121-1ab5-45c4-b243-a512a8b665ab
request-id: 911e970b-c4d5-40fb-e69e-08df59ca7cac
X-MS-Office365-Filtering-Correlation-Id: 911e970b-c4d5-40fb-e69e-08df59ca7cac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261022075727099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|261026140227099003|6133799003|11063799006|4143699003|56012099006|3023799007|41080700001;
X-Microsoft-Antispam-Message-Info: sKD9tJd0GXZckvsOf7abRTcUQvrfDyKiwvclzecY+YvZu9/7rWHnsC9gL92/arqXjcwUNgDL8GWEphuj3N13WAIn2tlQtebVOU1+2ft01JRQBhktuL4CFOnsbKJMH56GRvXVkK57VOMkT+syRje4GnpiBCOszATh3czZROBNhQKYb1V30jF3I/o0PQlhd8yVcQkPYdH4qgq7EwB7rr/r3SArcNJ5mwwDt7gycNG+Q/7VBt3x8pC0UXYcEY01lN5diYsgEU1ZtH0Bn3tAs0JDgfoK80iENiSe5iOv2fEriQZhuuVJGKjFJUqnBSnxcxILCvKPoGLERUV1X7UEq1VSuQfXAbQxO4OM2fp0JHGsZX6SVIXBME07tjPFNIxkHeu3FEg1t+IvU7r7abNMWWPSOqLFRjDyuStwesXsDdFNrKONSVHtWG5GiXvb4wPP18fg6xEgjLtWQDYgbdw1b5CR0Opm7KOvXFMRowLaBi4H5adUkdAMapf+xirhfgP6PaQ4HAlBtOWz3kbE+YX4c3tpyFIxO8f2nWlLn99xRnoOwKFy56LQu79VRBj37i76lFyqbF9103w8X+69gGFsve0dIRQbC8MvYfX28evw7NqtyYlwLH0RTS7qqUCU6E3o60l5zJMtb7M+MK9qRrsYI93kNxx/IyRug1jpEVbYmpiZ8L5o3QJDUUbTDATtcm14hm42cieKN9WF7pU1XyoVS/uPzBNXvX8bgQYDEOTSgLNWSfo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007)(41080700001);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?zkqDbYbJyGHgUI18domfBmvGqp0OT42wT+3oupwtb+klHjukp7qgCfozx0?=
 =?iso-8859-1?Q?5tsqDBBoUAsc0wW6xyBVeE2F2eUPT/H/JCIdMAo0ShtuyPVEcQaPUDBBx2?=
 =?iso-8859-1?Q?Ivu6BaQfn6UbwVc4AgoRzJbfGWDk21El/Nq8lpfpbjFZoxtXhXgwxu28GG?=
 =?iso-8859-1?Q?Zg8ZXWOr1seMwLhjVoHJSBaKcTxJWXxhVLhboIL+k9Mm2lC5LBbZOuka3D?=
 =?iso-8859-1?Q?K22Qt8RwwE/JeGcZNBw23BZH+mojYPxfpntuuAafrY5I5VghpVq8cSBzx1?=
 =?iso-8859-1?Q?G3MvRMdULDDpEJ7pprVnpUOh0Q2NRN/J/YDhGaAdfegsqZCq/UEUrXh4V3?=
 =?iso-8859-1?Q?ye9+crfStSUNI/3c8ioa1l3vAIjXMLZvuFABc7i1O/2Kl53kMaZV7G4P+s?=
 =?iso-8859-1?Q?ThyiRaq1McJl2MJ26GAJPHb2S+tKI/xvj8GF2A8PMohsWxdjZ/CvW+xDlw?=
 =?iso-8859-1?Q?a4oSDgy0RNiBjXG35MXWThpHlCcRMPypL2208ACR8dhowUUxu41RPReYvz?=
 =?iso-8859-1?Q?bZDx79LH9jGyaCS8Hx0kR5J/qtgh3DOI8G18Lab5CJ+eYE8XURK9D5kN+D?=
 =?iso-8859-1?Q?sVUsNDh9i1UQPCDvv8tgLLMrL4RP3eYCvmI9SM1SnozU1aTKomx86Bs8e9?=
 =?iso-8859-1?Q?LPbDbhxtUF0bAJvV8XlW/t2NMA4zI6+V0cGtkArnw9IqD/ygv6KrMSLkr0?=
 =?iso-8859-1?Q?sGFAFsqjlgqznWN5LJEsLcvUisISFz2vucPhYb9RNToJGCZSaAx5muejG9?=
 =?iso-8859-1?Q?+65gXdhGo0n4Z1L5HsDhtSFG+iinWqe63RQIm8ljrq0tGjB66uzzuT7y1H?=
 =?iso-8859-1?Q?nAKW4cFtq4oVyrR0TcjKkmX5aBSt1PwEujZ53vhfslqfCq/DRmmiEeuqMA?=
 =?iso-8859-1?Q?oHRTBXTT52hDkWsGovCUe8xQd+nS3hdatENTabT2uwPJLXztVHgqbVmZJr?=
 =?iso-8859-1?Q?9by5jCSsa1jni+8MBwXzqeOZ57TsoVpMIJXvffvTR4HE0MHZ7YRhk2lsVV?=
 =?iso-8859-1?Q?ekKa5A/ubYkA+WYos53lzW/7XmI8aksYhBCRWkqQmUjedp+0UQLJLcc2bV?=
 =?iso-8859-1?Q?D0JSTJFIBjvhc3NZN1WbJhJb4IWU/9R+GK8PCC7KFnzJdWHZ563+NhNPSK?=
 =?iso-8859-1?Q?+s8AP1xUudwnkLTHO9wEPGtDB72KdouKMG7I+CdzVqHcGgIhRoQYwKPwgr?=
 =?iso-8859-1?Q?X5YHW6qdiiJasU6st2vl3n1yPYXnDs5H34/uhhNFrECYV3wpS4lbz/At3U?=
 =?iso-8859-1?Q?l93dwRl/Dk3OIk02lUgOw1I/RPtaj+h5Pfu1kSQ1WSzVC/EI3GIqCVAkwa?=
 =?iso-8859-1?Q?MDpvZZSK3Wd69A0WepiZm8MWL+OWP8JCz+jMTiefpY6tWyMPzm/ptyi3jM?=
 =?iso-8859-1?Q?9aZRNEuFpSpZlTTF1D5M/mQTrIPvPo47LJ3lC9KEO/Dto+2bX8j95mArND?=
 =?iso-8859-1?Q?Z9+d0qaXz4buJjHv7mafuuf41eFOnKvifaZKIyBMYuO7A2DjbziZw9vbRH?=
 =?iso-8859-1?Q?0+PrsKTBT3yoxC65NwP7moLUUGNp6buE2ffwJnoSbF/MVuC0d+0dvN5cxF?=
 =?iso-8859-1?Q?nruyZG+nN4TQfXqzS8FVS9XcOOai6dSuKjhomnch+8kqAg4HpIAGTy5+Ns?=
 =?iso-8859-1?Q?+QGep0STOx6gj+5ci2vTp1tMLKOlj4b9jOWGuWWzW8U1G+2IF+QBwKogOc?=
 =?iso-8859-1?Q?wX9AfD54xNApSxYuiEwQljarNP404Q1BiXtPDUTxLlq1GYegjZ5SsB7IWQ?=
 =?iso-8859-1?Q?Y4fEuv5SDjTRPrjoiKgn8E0IDaxhh2M3XBfm7C4AD+BKliJdmn0qPXEqpX?=
 =?iso-8859-1?Q?Uq6e5j+0kA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 911e970b-c4d5-40fb-e69e-08df59ca7cac
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:10:32.3547 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gaJLe8Zmt2TXC2SJMV+7tbqrlIv0VmpwG71hfxJSNjcLskFWci0GzH46Tgs9kRxhe3TGteehsurHfkReIBIzsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11364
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

On Fri, Dec 11, 2026 at 10:57:06AM +0100, Vincent Jardin wrote:
> +/* Pad-mux fields of the one-based RCWSRn, the ones that may be overridden */
> +struct rcw_pmux_mask {
> +	u8 rcwsr;
> +	u32 mask;
> +};
> +
> +/*
> + * The pad-mux groups of a SoC, one per field of its RCW, and the pad-mux
> + * fields of each of its RCWSR, which fsl-guts holds in Linux
> + */
> +struct rcw_pmux_soc {
> +	const struct rcw_pmux_group *groups;
> +	unsigned int ngroups;
> +	const struct rcw_pmux_mask *masks;
> +	unsigned int nmasks;
> +};
> +
> +static const struct rcw_pmux_mask lx2160a_masks[] = {
> +	/* IIC2..SDHC1_DIR */
> +	{ .rcwsr = 12, .mask = GENMASK(29, 0) },
> +	/* SDHC2_DAT74..EVT43 */
> +	{ .rcwsr = 13, .mask = GENMASK(29, 0) },
> +	/* EVT20..IIC1 */
> +	{ .rcwsr = 14, .mask = GENMASK(10, 0) },
> +	/* EC1, EC2, USB_EXT, GTX_CLK, SDHC1_DS */
> +	{ .rcwsr = 27, .mask = GENMASK(7, 0) },
> +};
> +/* The pad-mux fields of RCWSRn, 0 when it holds none on this SoC */
> +static u32 rcw_pmux_fields(const struct rcw_pmux_soc *soc, unsigned int rcwsr)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < soc->nmasks; i++) {
> +		if (soc->masks[i].rcwsr == rcwsr)
> +			return soc->masks[i].mask;
> +	}
> +
> +	return 0;
> +}
> +
> +/* The pad-mux fields of a RCW status register, as fsl_guts_pmux_read() */
> +static u32 rcw_pmux_read(struct rcw_pmux *pmux, unsigned int rcwsr)
> +{
> +	return readl(pmux->rcwsr + rcw_pmux_offset(rcwsr)) &
> +	       rcw_pmux_fields(pmux->soc, rcwsr);
> +}
> +
> +/*
> + * Override pad-mux fields of the RCW, as fsl_guts_pmux_override() does in
> + * Linux. Only the pad-mux fields that the SoC lists can be changed. The
> + * fields outside @mask keep the value the status register shows: the
> + * override register reads 0 until written. It is written and the status
> + * register polled until it shows the result.
> + */
> +static int rcw_pmux_override(struct udevice *dev, unsigned int rcwsr, u32 val,
> +			     u32 mask)
> +{
> +	struct rcw_pmux *pmux = dev_get_priv(dev);
> +	u32 off = rcw_pmux_offset(rcwsr);
> +	u32 rcwcr, cur;
> +	int ret;
> +
> +	if (!mask || (mask & ~rcw_pmux_fields(pmux->soc, rcwsr))) {
> +		dev_err(dev, "RCWSR%u: 0x%08x is not made of pad-mux fields\n",
> +			rcwsr, mask);
> +		return -EINVAL;
> +	}
> +
> +	rcwcr = readl(pmux->rcwsr + off) & ~mask;
> +	rcwcr |= val & mask;
> +	writel(rcwcr, pmux->rcwcr + off);
> +
> +	ret = readl_poll_timeout(pmux->rcwsr + off, cur, cur == rcwcr,
> +				 RCW_PMUX_TIMEOUT_US);
> +	if (ret)
> +		dev_err(dev, "RCWSR%u reads 0x%08x after the override 0x%08x\n",
> +			rcwsr, cur, rcwcr);
> +
> +	return ret;
> +}

The rcw_pmux_fields() and struct rcw_pmux_mask lose their raison d'être
and I think you should drop them.

In Linux, the guts driver exposes API to the rest of the kernel for
SerDes protocol overrides and pinmux overrides, and the pinmux masks
exist so that the pinmux override API cannot be abused to override other
stuff.

Here, rcw_pmux_override() is in the same C file as the caller (pinctrl
and guts driver are merged into one), so in this case I consider it
overly defensive programming to go through an extra validation layer.
It is dead weight we could lose.

Separately, when testing I noticed that some pin names are truncated.
I think you should consider increasing PINNAME_SIZE. This is problematic
because, say, xspi1-data74 and xspi1-data30 are not queryable individually,
but are squashed together in the same truncated "xspi1-dat".

=> pinmux status xspi1-data74
xspi1-data74 not found
=> pinmux status xspi1-dat
xspi1-dat : flexspi
xspi1-dat : flexspi
