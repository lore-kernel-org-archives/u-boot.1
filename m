Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF2A606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 01:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JX97NPXC;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Oj+nyLxs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6369B60611;
	Sun, 29 Nov 2026 01:34:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V4HRKqEzOM8A; Sun, 29 Nov 2026 01:34:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5D69D60614
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795916078;
	b=JEBWBsYDws9C2Z91WwEFpIViYq6QF5ZwnKBUbzTXKbvPjRHlFnr05UYz6AOiErQbm5f+
	 grk0QNZIStx0s4YeteYFe0MQhLWkXlxx8G4mshLhrombc/PlJRa3I6TsoYmuxot1jeIIj
	 /MloX0vP7Vcix18PU3OucEHqdSR3lvdU6MLumyTR59GgRDyWFouMxQml/dW2zUz2xz9AS
	 kn5XcF4JU+K93IetC8msjEEThK78kTuw9SSk8vAm7GHq6z29Alfmn2SBkas/EiVUiXzTf
	 EEbc9h0kPfhJtjEN3wAzRZ962y0EbW6ptETwzxZbI2DOwYeH9WXUyNygDNeA0S7RKFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795916078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=BlqbXQN/wJq/tQHFcFXCwGFQ2vMYMSkW1JhSk0vNg4Y=;
	b=QUcjtkoDBgFhl4wd33/1mZ4im99zf0umkKLNrmDJBFXb60671KoKg0YNRQI9zOX/lbBh
	 NrSd/w94wCH32E1YhWQyMIAsAwFRP4MeipHWVsDZK5CVoEuvMR8z237lmVkq8mhbvpo/K
	 euXdtZ05HQ3QlCkLgdvXcYIu5EKJOEULgtrFkiJjdtoNDptzCJGmnbocTYd325IGRSLII
	 Q/FRlnk2PZaMuOfoF9polZwNnXKxLcXaBaf/OFs+nWVdiYSuRy28TtDn1+gCJEfnBkf1I
	 JhQpmLSZiM4ug4B8Dwz6+IIjJGP6iAY4l4mxJlIisprG1WwK5KPiokn/tqJ5wSkeVdQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795916078;
	bh=BlqbXQN/wJq/tQHFcFXCwGFQ2vMYMSkW1JhSk0vNg4Y=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JX97NPXCMWEfBFf26+Suq3Y5JefGMLT3IU1bh5xbt6jVy67yWK4FMBJyuoE+V0Brj
	 CSWb3bB0isPvPC6GGxrnnU0OPn5YtdwTy2+xIyjtQCmtWCrf58EHhDke6Id5ro5Pem
	 jKKEp2TKs8Gfa0Vpg/FNmiGZxkTN9DWloNhnL/GIpy8XLHeXvWSC31gCnsqRkqIiaV
	 vCKUC1L43LHy2snyjLdg//K5V92XhIrRLZ3bHxxahw0cNIZMPPO354lVKgDMeDJnrQ
	 hIUZy0meVCcLZJgxCK73UicyBJ1jUqULuaymifH0eG/8yw5jmKQwRq9FC2mNnpC6bf
	 dUldO4MgnVszA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D69D60614;
	Sun, 29 Nov 2026 01:34:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E4283BF4
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:34:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CA51180A4C
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:34:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vVvM14MfEpAC for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 01:34:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 96B4480AB2
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=marouene.boubakri@oss.nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com
 header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-NXP1-onmicrosoft-com header.b=Oj+nyLxs
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 96B4480AB2
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 01:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com; 
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BlqbXQN/wJq/tQHFcFXCwGFQ2vMYMSkW1JhSk0vNg4Y=;
 b=Oj+nyLxsi3sbGlBt632xwiaoYLviUBEh0lhtPXOKWhwrowW2CSNG0F023tsBwr32yRv8X4xNya9J4QvtUQGDfjef3iZZQ4an/eq2+pJRQCEBKk+FPJyvnQKrB7C8I1XuNJ4vLqwKL0CPt3Vq6V0zsRpEmDF6uhOfzixvnIl2cwrjE7JfQ/w1BPJLU/kJSV3hHc6M6ePB873NZ1jB+5/Eag69JVfEfU3CFVg3B0BZJXVskxv+UHkI5CrzTeVTqGDz1olG4ukycjWvLQxuW87sGr/SpbUfYFD76balnMNlgHBWoRkTYKjEBkzsJX4jGHomo8xSmXOHlG2XViY7V1oAwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13) by VI0PR04MB10590.eurprd04.prod.outlook.com
 (2603:10a6:800:264::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 01:34:24 +0000
Received: from PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930]) by PA3PR04MB11203.eurprd04.prod.outlook.com
 ([fe80::80e9:ab1c:dbc4:6930%3]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 01:34:24 +0000
From: marouene.boubakri@oss.nxp.com
To: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>,
	Marouene Boubakri <marouene.boubakri@oss.nxp.com>
Subject: [PATCH v3 0/2] riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2
Date: Sun, 29 Nov 2026 02:48:15 +0100
Message-Id: <20261129014817.986989-1-marouene.boubakri@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AM8P191CA0027.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:20b:21a::32) To PA3PR04MB11203.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11203:EE_|VI0PR04MB10590:EE_
X-MS-Office365-Filtering-Correlation-Id: 16d08265-708e-4a7e-ad8a-08df4db8e5fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|19092799006|366016|376014|23010399003|1800799024|6133799003|261009223027099003|18002099003|3023799007|10067099003|56012099006|11063799006|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 1IbumdEc1VrBlJ1r6rSFCvp32aWuGOUTxmjqflb+RGY8CHXZAP4pKeS5XNp5oMHF4C0IyDCcxmqq7C5Sv3pf5YTNNbLS5rDhsPliEqlQLBs1kgwpSdvilmrLQZSfYzuioNQyIXOXuz4WlWMrtzTaXNymJeGLPMz1eZIJhP8S/cHmGzfm9DXMrpCt0jPKJXykpwgAAsBPQRgdI7RpNJncuC/twafUJ+dmV09gbkmxGVnelnn7/DHjO0F2LZMWfKv2TXyXq2Lmc9uKt1i9zwGRY6nxliial2/vfyNArADEfrO+UtK/YzYtmIQqzW8DZJUZ9rMr5dt0cyi7BM9vZTdTS1QpOCHlbrlS+kMKwNTnOHnNrokmOUs7T2b1ANboXrA+Y8mJy4iYCiX4KpLy9jecA7YkqLS4eSTWlQllAd8rBjEw/Z7Tb6Ysl812Tq4+HPbGUWRN/SxV3hiiLRgJ0zMBdMLQi4/yoiknKt9GmJrrX+9w0AkVumqxavrqIOq2o4xNZfw2gbqEx4hHfYBYXML+QMjLCyC3HOl1eiL5GhT5eQQ69tV+HSLV06Vz6ZorsSTB8RL6ageDYrTrsreAi1NV9wB3oPF42ZKraDPYQJLxnBi63x5CHqX8ylqcBzoDexwN
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11203.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(6133799003)(261009223027099003)(18002099003)(3023799007)(10067099003)(56012099006)(11063799006)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tUrLrsIMH89P/OGpXCDAxkBJesp+ilVi9KSxd94Jr7FT3NwPVvQxSMJ3Ytg5?=
 =?us-ascii?Q?ZBkIB2gb3K0lY5hhd5FCQodF+UvmArPB1oBl1yr9NKr0UJqmXmPocBKoSkBM?=
 =?us-ascii?Q?Ie4KOoSYfQpKKDo4kaeHm1STnPle1sJ1bP7B4wfYTqh6RtneBX6quV+dRty+?=
 =?us-ascii?Q?c4An2A6aQ6K/DqtQ3mJt+Dt6sQyDeBIOcpmLfBR3fDH2O09Hzv2Sgm1IxjuR?=
 =?us-ascii?Q?VTzY2yb68QZCMvnPpaBTfSRbfCBUavcWwu3V+36QkYLu0xx1m1ZP8L6wQuno?=
 =?us-ascii?Q?F6BCUZ5XmbAm+P1QMm2VCQPeBV6bzmCwgyGB9M24rEYd0KTYCjh+QpdYeFH4?=
 =?us-ascii?Q?zrjcN3YzY8ocx0//qJ06VSUYSFjp96SHFMKpcvf4afgyNrlWujBMIJNIlnQc?=
 =?us-ascii?Q?qIBRd0Fd4RX+7/gr++74CckYGwmoB6WE7ngwnXahwpvQ4+KgQhWj2XoUfVSJ?=
 =?us-ascii?Q?7+lVF5h63kum6DQ5q1oCoZXQrP13qcFiV1yPnpAIkkIeSzLdLOFlkzwNcUNL?=
 =?us-ascii?Q?4bLBfDKgje8Ylr6rViuaCVod0bJDLxeVbJbfcCQFYolPwr1vdToxNZepWV5V?=
 =?us-ascii?Q?EH1xHHNtmy+YOPVs73y5gvJW5eGAQplTTlG+l5LnJhXc9Zm/NF0nYppceX7m?=
 =?us-ascii?Q?flQF1qeNcyTpVxx1aR3SjexTvQ3fjHUcw3aitB5Uqg4v2xpBDoEmzK0Vhn5H?=
 =?us-ascii?Q?RdtYkht/uGzlRzXRGeHgyZGZOEEH7AJt8dfelZ+VQGhXYSeWDHz01hwBUI9C?=
 =?us-ascii?Q?S/XFIzOh2xx/E9/3YS5Wa/5KxUZf1kEjX1iVtCDVB4BQ/ZLHui9U8rHXUNn3?=
 =?us-ascii?Q?y1fWE4QawM4KPfUH+a1+HQtB7HP0QPh3r52aWL2d8G9AF6aROC1O3TiJuu+D?=
 =?us-ascii?Q?3jmvmu/uWBvhGhIcbhxUgwy7405Hhgoeb2w/IRVDYRVmTozEqhro+Out8Ep8?=
 =?us-ascii?Q?tOiZrPcYM0kyag/AY6qYawcWyj6NVTPHLpleWfYIdcnaS/WeeN2+HStuznHu?=
 =?us-ascii?Q?94xM2M+35FIzP4vST8fO0rnkwshyGewcUtXW+9Tv/xVIBaz2E7OCaeJDrCA6?=
 =?us-ascii?Q?EkdgovB/k0Fgn0Md6TgVTq0FiS1UdgutQQyH/B5X2PYTgDe6mtXydeL6twwx?=
 =?us-ascii?Q?/jPmzpzo0ZupHW4iRiDAQ/TduzAuNnj2wtpqLDBPkcjnMYEyGV5Gi8OA/FF8?=
 =?us-ascii?Q?tpBjbUNjhq0ToKU7IixO5Dc3pFIvz0AUq5DI+nGmyUuyCLdBRGXSH86YsaSk?=
 =?us-ascii?Q?zQKm+JkzGRahCeryZKtuHesDVnF+iTNCHG4LP4j5sQSQUSobk0Ghy7kjE/Mv?=
 =?us-ascii?Q?fxfxEk5dmv4ftF0kydD1volK0ARpTGS9FfHWjJLtb+5N2fTSiAAY47hTe88l?=
 =?us-ascii?Q?94HIaRJtiMEL2tabu/7MkszaOpUtewxoRE7MWubVaGeoU/pnRlBtbNSn7fza?=
 =?us-ascii?Q?y25jz6YQI6Gz1mR/tAJTBQd+TjrsJ3dTcc/UeWSD8IC4L82LNvR3ef94nySS?=
 =?us-ascii?Q?z+8dpQKfazRBii7yzVYntFbX4UKjuz3zuIWiQySVL4hG1c4GWoZVfgs4s0FU?=
 =?us-ascii?Q?ZL1JOJd9k10iAjd3iFURUJ+9HBki48eRqBdPupdOhMXugkLmDL1LVgElQJEL?=
 =?us-ascii?Q?4KyAcesYgXSZhD4wKIEk2zxy/9//SqhsOzS/PRW12kQiB7myGNLTwsZ+TpLu?=
 =?us-ascii?Q?4QkE2Vqzw8dPghLQJAei6++4FOB+5aOYZfVw3lhttD14pxXJaN59eGRpFakR?=
 =?us-ascii?Q?SUDzI1plZf8Sjua1cE7L4uRTfxQYfQw64GOOcJ2q5ODfWvpQw+rTYZR8V48S?=
X-MS-Exchange-AntiSpam-MessageData-1: P0bMvawjJtuDEQ==
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16d08265-708e-4a7e-ad8a-08df4db8e5fe
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11203.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 01:34:24.0835 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rFEQfsIpeJ/MeTeO/BBvu+Z8WccTB4mYdfXSuV6dRF5OpU8EdWTSe5XrDgsa+NAouwMdhT7GKx7n/iIyYl7pC0wlUvtX+7yKgrxig4yoDS+gfIXBVvwQwtJraWqt9vGTB2tjcmQ1Ar+aXeWebZQKkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10590
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Marouene Boubakri <marouene.boubakri@oss.nxp.com>

This series adds support for the OpenHW Group CVA6 APU, the FPGA SoC
built around the CVA6 core (https://github.com/openhwgroup/cva6,
corev_apu/fpga, release v5.3.0), running on the Digilent Genesys 2.

Both configurations of the core built for this board are covered: the
64-bit cv64a6 (rv64imafdc, Sv39, 1 GiB) and the 32-bit cv32a6 (rv32ima,
Sv32, 128 MiB). The SoC description is shared in a dtsi and the two
board .dts files only carry the core specific properties.

As for the QEMU and OpenPiton boards, each core gets two defconfigs. The
*_spl_defconfig variants use the standard RISC-V boot flow: the CVA6
boot ROM copies the first SD card partition to DRAM and jumps to the
U-Boot SPL, which runs in M-mode, loads u-boot.itb from a FAT partition
and hands over to OpenSBI fw_dynamic carried in the FIT, which starts
U-Boot proper in S-mode. The plain *_defconfig variants build U-Boot
proper alone, to be embedded in OpenSBI fw_payload placed in the first
partition, which is how the OpenHW Group CVA6 SDK boots the board today.
No change to the generic RISC-V code is needed.

Patch 1 adds the device trees, the board support and the defconfigs,
patch 2 the documentation.

The device trees follow the ones under review for Linux [1], where the
vendor prefix and the CPU, CLINT and PLIC compatibles have been acked by
Conor Dooley. Once they are merged there, the board can switch to
dts/upstream.

The series is based on u-boot/next, where the two cv64a6 configurations
are build tested. The cv64a6 SPL configuration was tested on the
Genesys 2 with v2 of the series applied to U-Boot 2026.10, with
BOOTSTD_DEFAULTS and USE_BOOTCOMMAND enabled: the SPL loads u-boot.itb
from the SD card, OpenSBI v1.9 starts U-Boot proper, and U-Boot boots
Linux 7.3 through extlinux without user intervention, up to a shell on
an ext4 root file system. OpenSBI v1.9 built with GCC 13.3 needed a fix
for a stack corruption in ariane_early_init(), which is not upstream
yet. The cv32a6 configurations were build tested with v1 only.

[1] https://lore.kernel.org/r/20261102141727.640769-1-marouene.boubakri@oss.nxp.com

Changes in v3:
- Rebase on u-boot/next
- Patch 1: enable BOOTSTD_DEFAULTS in the four defconfigs. v2 defined no
  default boot command, so U-Boot proper stopped at its prompt; it now
  runs "bootflow scan" and boots through extlinux by itself
- Patch 2: replace the example log of the Booting section by one
  captured on the board and document that OpenSBI does not print its
  banner by default
- Link to v2: https://lore.kernel.org/u-boot/20261126173454.978816-1-marouene.boubakri@oss.nxp.com/

Changes in v2:
- Rebase on u-boot/next
- Patch 1: sync the device trees with v2 of the Linux series: version
  the board compatibles after the CVA6 release the bitstream is built
  from (openhwgroup,cv{32,64}a6-genesys2-v5.3.0,
  openhwgroup,cva6-apu-v5.3.0), replace clock-frequency in the cpu node
  by a clocks property and document that the 50 MHz clock is the output
  of an MMCM without a register interface
- Link to v1: https://lore.kernel.org/u-boot/20261102135820.640652-1-marouene.boubakri@oss.nxp.com/

Marouene Boubakri (2):
  riscv: add OpenHW Group CVA6 APU on Digilent Genesys 2 board support
  doc: board: add OpenHW Group CVA6 APU on Digilent Genesys 2

 arch/riscv/Kconfig                            |   5 +
 arch/riscv/cpu/cva6/Kconfig                   |  21 ++
 arch/riscv/cpu/cva6/Makefile                  |   5 +
 arch/riscv/cpu/cva6/dram.c                    |  20 ++
 arch/riscv/dts/Makefile                       |   1 +
 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv32a6-genesys2.dts            |  30 +++
 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi    |   6 +
 arch/riscv/dts/cv64a6-genesys2.dts            |  32 ++++
 arch/riscv/dts/cva6-genesys2-u-boot.dtsi      |  47 +++++
 arch/riscv/dts/cva6-genesys2.dtsi             | 169 +++++++++++++++++
 board/openhwgroup/cva6_genesys2/Kconfig       |  60 ++++++
 board/openhwgroup/cva6_genesys2/MAINTAINERS   |  12 ++
 board/openhwgroup/cva6_genesys2/Makefile      |   5 +
 .../openhwgroup/cva6_genesys2/cva6_genesys2.c |  24 +++
 configs/openhwgroup_cv32a6_genesys2_defconfig |  19 ++
 .../openhwgroup_cv32a6_genesys2_spl_defconfig |  25 +++
 configs/openhwgroup_cv64a6_genesys2_defconfig |  17 ++
 .../openhwgroup_cv64a6_genesys2_spl_defconfig |  23 +++
 doc/board/index.rst                           |   1 +
 doc/board/openhwgroup/cva6_genesys2.rst       | 179 ++++++++++++++++++
 doc/board/openhwgroup/index.rst               |   9 +
 include/configs/openhwgroup_cva6_genesys2.h   |  25 +++
 23 files changed, 741 insertions(+)
 create mode 100644 arch/riscv/cpu/cva6/Kconfig
 create mode 100644 arch/riscv/cpu/cva6/Makefile
 create mode 100644 arch/riscv/cpu/cva6/dram.c
 create mode 100644 arch/riscv/dts/cv32a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv32a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cv64a6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cv64a6-genesys2.dts
 create mode 100644 arch/riscv/dts/cva6-genesys2-u-boot.dtsi
 create mode 100644 arch/riscv/dts/cva6-genesys2.dtsi
 create mode 100644 board/openhwgroup/cva6_genesys2/Kconfig
 create mode 100644 board/openhwgroup/cva6_genesys2/MAINTAINERS
 create mode 100644 board/openhwgroup/cva6_genesys2/Makefile
 create mode 100644 board/openhwgroup/cva6_genesys2/cva6_genesys2.c
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv32a6_genesys2_spl_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_defconfig
 create mode 100644 configs/openhwgroup_cv64a6_genesys2_spl_defconfig
 create mode 100644 doc/board/openhwgroup/cva6_genesys2.rst
 create mode 100644 doc/board/openhwgroup/index.rst
 create mode 100644 include/configs/openhwgroup_cva6_genesys2.h

-- 
2.43.0

