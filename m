Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6655C606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 07:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r0tuiX+e;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fWp8Kf++
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9828640AB8;
	Wed, 23 Dec 2026 07:20:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JXEeENZDEaph; Wed, 23 Dec 2026 07:20:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DAC2C40AA9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798010457;
	b=VJmv21k5SS4S8SIQxZgq8iAG4gSA7VOgI5koXTaKo7KGbx9zpzFfN+RbtzOKJrY0ORi5
	 inHlcX79MooUZ6RgE1TQG5ELU0M82jB8a0fMFRdNgYkgn4ZQzhYg0RZiZU3PMcakrRqOw
	 MFwHtYhRKlIB2lT2JpL4cPVizsANigWmsiTvVePkylyZwzq0b2sRbm7mWU76/vWFTmX4+
	 fx+nCyyjmknYmCdU3UBW+VsmGU0awxF2e+MQmZ4QooEMOM/PEbgUmRn50oce7DcIF0DUM
	 9MSJGgzVp0J/dFRqU1nNtQmhuJyoSU+zGSLFesxGgL4K2AxJLRK9ExKTfMpo/fyKN8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798010457;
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
	bh=KlduQNoV+WL5bTWkqX7yn+8vdEvlyODHmvh3hljUlLI=;
	b=VJP95RzTWs00VElbh08/3+/Y7Sz29tRfS4f0O4qFbd23LHJNzkczZkBYksAQB+AzGozg
	 70Ji/jSdANjLkatlBmQ3rsHqXPENzyuEBLuEzLRdYUh0LXgEBL9Qjr/NL77XQA6Dx5IA6
	 xtwPeCwK1Dzzsbqe9VYGRTViId8kdrYW3UJRr42fPZdL9TZxM7zA492acqfod87eoVfOe
	 Kpl0HyawG9MonjwAX0a10SNlVAl2lAwoe7aGxS8rE9f1K3Y1mAWFvyFa5YCCtfUIMS1b/
	 cfVtNLkf/JtnXDSYA7egwi3Ks7dFHHQ5A4WiQlMyoiz6osO9X34dRiss8uTPwBLcYBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798010457;
	bh=KlduQNoV+WL5bTWkqX7yn+8vdEvlyODHmvh3hljUlLI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r0tuiX+eaTxS0TOwyiWAxAi+Nx4az3wV3oykg74plsZm54NbV7/GyQ34IOxCFAAmr
	 kKhKx9PkctKRTFKt2wRMIDcAylBiUQcyj+slgFHsooJ45Oxd3aIrq1BVEE9anbKOnT
	 RoMX4Q0H9QT/th8s3N2sUY4xbm0yB/fMtBtQkcNpBLmftJ9t8dtYsRyiFdjoc85dfr
	 q/oadT558LzNMhQ3droyfrfHn0R5RWu8xvx+UNjHNt473MHBKpC7ZTB1DfePm0qBPe
	 38MzNRZJmElfMShoF63z7nocSyXxm66GuGb5BhNv7WDz2lH7Fkz/rlxqItWi2oDDoP
	 SIdorCLwJsGAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DAC2C40AA9;
	Wed, 23 Dec 2026 07:20:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 082ED6C
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:20:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EDC1A6070D
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:20:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v7NcDPOEigsf for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 07:20:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 330856063E
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::3;
 helo=as8pr04cu009.outbound.protection.outlook.com;
 envelope-from=peng.fan@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=fWp8Kf++
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 330856063E
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 07:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KlduQNoV+WL5bTWkqX7yn+8vdEvlyODHmvh3hljUlLI=;
 b=fWp8Kf++XYHPYMmF+VpL2lyesh7Xbeei4QYjVS2W+p1ewqzz4Ew3Tn2PL3euJFU073xmWBBUVLiyQJnHkwMbX/mDgFLW4KTnPPsYqP1spVEMQbEMbarvRjQg3jRQw/zzAPudMD/oI2ZAKuN9sgQ7oy6gck/bg67YSpGYEvL5D3I8pS6il7Updy+Kta4FBide9DO/oMthJf7EbsNYyL6WbAcPbgXH/zSVnPjnODmd2P+SWy0foFWTYGi0cP2XNY9xOf5B0cR9/25KzurjbIgVW+a3IYI5ItyI2xV951C6vYw4bWwl9HWUIrOUVk0+UaJjcSfVdABsjkJPKg3cjS0Uhg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AS4PR04MB9549.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 07:20:48 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 07:20:47 +0000
Date: Wed, 23 Dec 2026 15:16:48 +0800
From: Peng Fan <peng.fan@oss.nxp.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, michael@amarulasolutions.com,
 simon.holesch@bshg.com, linux-amarula@amarulasolutions.com,
 Ye Li <ye.li@nxp.com>, David Lechner <dlechner@baylibre.com>,
 Fabio Estevam <festevam@gmail.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Julien Stephan <jstephan@baylibre.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Peng Fan <peng.fan@nxp.com>, Stefano Babic <sbabic@nabladev.com>,
 Tom Rini <trini@konsulko.com>
Subject: Re: [PATCH v4] power: domain: add i.MX8MM/i.MX8MN display block
 control driver
Message-ID: <ayt1YNQLImo0fReF@nxa18884-linux-1.ap.freescale.net>
References: <20261207165418.1402287-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207165418.1402287-1-dario.binacchi@amarulasolutions.com>
X-ClientProxiedBy: SG2PR02CA0173.apcprd02.prod.outlook.com
 (2603:1096:4:181::11) To AM8PR04MB7874.eurprd04.prod.outlook.com
 (2603:10a6:20b:24d::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AS4PR04MB9549:EE_
X-MS-PublicTrafficType: Email
client-request-id: e1f4e35e-2c9f-4afa-a295-6fbf6bc78f64
request-id: 7cc7dc59-f5bf-4657-bd49-08df60c54421
X-MS-Office365-Filtering-Correlation-Id: 7cc7dc59-f5bf-4657-bd49-08df60c54421
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|1800799024|23010399003|19092799006|366016|18002099003|22082099003|10067099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: WNxbOJ35vlnG68bZpEtgjFvrF2qMKTqb0JGz/99rGhRFMD682NeZr7eL9FkdH68rZBfnWq2ijPKq8VyX2ZHj8XGh7ZgocNNUnT1IL7HV5IVTuG69joBeq2PUVN/mkRzA7GIF1xKoOwGgDwc+WFrMFOr1fh0vLAoA0S6d/PrwCYIGEFZzfNZLYGOzvizrivgF+g0WJuILBwf/emYVk/uYHvCymLDYpwr5UbyQFqun2YpukC0UkgWGtpP2JG5T6dLg2pENLERtgn8d8b8lyyRXhOg2u1Ks5sDGK48WtekA48H13o1WSjrazpJKn744PEVomHduIhFOCA9INg2vV2B1vAFTqlXTPRfv1uHrT1jnar4h8QgdphiPqT8Z98ahnE5F1FI7XNi9tbhVhli6lYcAS+b9uK/3mOJhDfOFiWLI5MH3a2olPEBBsssbmrZPLaYbi1+3vA33wBDk73/xXpoMlGca6jWQDfDrrYVGyVNOjX73nLBfmfPcUtmhbN+Lmd9uyLbBxWC1STPbm6+DthD2l5JG6s49sIuhfOb8Ggla1VcvVWqkndG1R6slmV4qZiwj2wi563v9JRy5qcl01CYCUMvR6dFSplQyBoDKMOHBFlkJ7O6JVpTi9iSJEYxke1yDvAQRtshdINPWeaNPLHVfNfXojuTr9MNTY6l+oqte2lU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(19092799006)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5R/QgIhjTi3+DCqLAh9EnBzQlu/MxfqPfTQy9bSxEQCT74uFcUEQMk2+tMlk?=
 =?us-ascii?Q?FjuM9TpEN6zinJrhX33s6aTsZxXzQz/pFvPkxsV9C4NNqA6t1PYn7dRGa+Wd?=
 =?us-ascii?Q?Lq8Ftd4bpqdUYPrT9+3Xl6X9/3BnrgK/QElfZ4hpc0rY7xseztGCbBUIymp7?=
 =?us-ascii?Q?mXpGhXYAM6sDT4p3P78GcznkF8w1PVGSbhJdYS95RMPCq5yFv7k+X2tub/Pd?=
 =?us-ascii?Q?vu4Mbhzn32sfY8GYlCakBZ25WlNyFe9CWLah2yquZJ5QN/dIVwv5zTg6zBrG?=
 =?us-ascii?Q?o8jJeJRtn40v2CKum+uOAZD16QoqIXahLXZaX2vJHXqmEmjmlhyNIm/X+lpb?=
 =?us-ascii?Q?gBmnwAoH7O4vjjwW2KCdisyf/0LWloPxsaOTC39JrjB0vrosVpwL3ErJlVux?=
 =?us-ascii?Q?t2sXRXPBDlqTdh2XxLIX4O3yCAbrua3Yi2Dl05XrebrCf306sJNaiPnDexiA?=
 =?us-ascii?Q?cN70D64Y77qNTDHzdkd3pKiFknIGP37Jc4xM0J0KXD+JEJmQugc+j2h0s0pB?=
 =?us-ascii?Q?yvb1T9bouCs7tDNwvci7a41+W27oDl6mDfhu6HnN+dY1I8dQxdJfpEsZTwDF?=
 =?us-ascii?Q?BZGro9B81jSsyEE0+WVQ7rMhCFSj+uLJylgNTo1SPqn2atXbDsUXQmY3xa1q?=
 =?us-ascii?Q?B5Fzug74x0Q02hsmJLJoH9zB71mes/vd31p2rLcMmS0IKJ4UMjNo6Rp7OE7o?=
 =?us-ascii?Q?y1M0GcyrmGg7JoeyB4cOmy31wk1Uiy3Ac49Wz5h+3E6lfAoxKvbNh5GeHkTR?=
 =?us-ascii?Q?qqiB5Orp1bpEKcOzMM+m9mNwS6+BB/o3bE9i5qRy4Me6jH2sy6PdrzpvooUC?=
 =?us-ascii?Q?zf5nsmJ6opv00G/RvMIT6FASM5DZZU2ZGfmx+XJ5Etr8xtRo0nPANo1/FiO3?=
 =?us-ascii?Q?k5Km8sXGBSSIHEoHEuuqmW++GtD6KeiGLGgrtEgtW6vJMxOgAvLCP/0w6/h6?=
 =?us-ascii?Q?UiChDTRYcgkEAjw8BPWW4tdq4kL0x958wlziaWxoeT7Cns28mno3DY6P72s4?=
 =?us-ascii?Q?GhPyuhhsZayVHIph1np25cdo5eVbbsxFXMzMJvhcyBPSDHcr5n/2Z4Na3Tjc?=
 =?us-ascii?Q?y1C1NGeLW/oEVCzI9u9sKGGqoRLHEYDlmT4nX59LMc9rn/gg1VF26PcXepYA?=
 =?us-ascii?Q?KfMUboYwUEO4vDrgD67o7fLfRs4XlC1MLB7DQ1gUzPnC66jBu5APGizt9lKM?=
 =?us-ascii?Q?u+4EoQg45BvZXd5tEcS5nPAUMl6jLtSw7miALxyXhl+LIHpnr6jPRocQE5t7?=
 =?us-ascii?Q?wCoU5eJ8wchJbQUxFAZ2Fk7+F1NHtfWM1YFSbPO1u+Xgpz7eyXR0E18RiB1P?=
 =?us-ascii?Q?omRAy9fEIIJLvpgCbARpmBksMiDDZmJP7ISrY2HrjrhuzOQitV5LzuNq1qhK?=
 =?us-ascii?Q?1UWCLEp9M1/+Osi9Ie4HCSbFJZMYkgxDjhOfx1HFNUvlNpr9KmyVZvwkJP0Y?=
 =?us-ascii?Q?5m0eunQIGIy/MQjQJPJv6AO/MZmNHUtXPqyXDjQECzmB4OxNDT/as4qaCs+s?=
 =?us-ascii?Q?BxIrB5rpGfuExX7wu3GLJxsh/yhMdbCMXldz2LCs7fyjY0hioofDQ2ApfKc5?=
 =?us-ascii?Q?LTdQgAYXEjaWvDr1q6xB/cR7FDogbPbSSlOLeMjoeN3067gCy6e3tZDcW19S?=
 =?us-ascii?Q?AOEkRb5nVB9LZ4q6Kes2YQdLDddh6UsKNmwh4AEs/daKcL1fUYL8Tvi0kc8f?=
 =?us-ascii?Q?hMaeubiUK1OClhaFe6f8C8pPITU7/Cib6Zs3rDuJTCxzqVGMr9bu5uFDye+q?=
 =?us-ascii?Q?uEkhvbP1W31ya+h70qP8TQf9O112hyUisHvrEmmO2nm3sTEDu4QZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cc7dc59-f5bf-4657-bd49-08df60c54421
X-MS-Exchange-CrossTenant-AuthSource: AM8PR04MB7874.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:20:47.9197 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h6vSgO2yT1pbJ/dJfO88RmdQTRQHzN7WFTUq/9jdeLW3duheNSBcf8zLyVPUThUJujvix72Jz0LL0UcF5D8XcrRXHcAdbs/FhrZknOp8/l7uVBpTd7D5hFzeDFwqR6r0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9549
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FORGED_SPF_HELO,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,T_SPF_PERMERROR
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 05:54:12PM +0100, Dario Binacchi wrote:
>From: Michael Trimarchi <michael@amarulasolutions.com>
>
>Add a driver for the display block control (DISPLAY_BLK_CTRL) of the
>i.MX8MM and i.MX8MN, which provides the power domains of the LCDIF, the
>MIPI DSI/CSI and the CSI bridge/ISI, as the Linux imx8m-blk-ctrl driver
>does. The i.MX8MP media block control is already handled by the
>imx8mp-mediamix driver.
>
>The block control domains sit on top of the GPC DISPMIX and MIPI
>domains, so add them, together with the GPUMIX, VPUMIX and related
>domains, to the i.MX8MM/i.MX8MN PGC domain tables.
>
>Signed-off-by: Ye Li <ye.li@nxp.com>

Please explain a bit what is changed compared with NXP tree if this
is derived from NXP tree. And a single Signed-off does not make sense.

>Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
>Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>---

The code looks good to me.

Thanks
Peng
