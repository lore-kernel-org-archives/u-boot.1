Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC0D606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oSEjGXCy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AABE7826EF;
	Fri, 18 Dec 2026 21:29:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hcM2RLYZWruY; Fri, 18 Dec 2026 21:29:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DD792826C0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797629339;
	b=a7xXYWYDuNtnFM6/HRT7ev51Ewu1jhcXn25pI3A9HOupDzaXqf1kuyqC65siW9J9P85+
	 nCYo93acOjojf7k6xKbc4NivDWJTVo+j6c5HCoUlnXKpFUScO1SS5v8GMbu3KwS0dEUoW
	 q05gYgvqNhIuefOR2zVDj0/jSQNh/36BhqeqrgQBz06mXYXo01LbBm8Bk9CsccBeq6MHG
	 lcgZIaklFf5SOvKNnQlDogWfWWzqd9/e3ANTW99uw08XtFVWpztwZZSEbe0RhmgoE54R+
	 gARTOur6dyK14DFo/HflOHf1R5hNeOGubjsmhnKoZI+fDwl3lMVZUMWmhjBNAoGaYjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797629339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=44tfqM5uW6JE1uCH4qf+vUxVt7KoImPhT87Yip2Qrrs=;
	b=PmAqWpP1s3Owb53KDCjadn0udyDjk2oJv2oMYKtH2Eg2jepENWhPfYmj+Xg3jn/4okMR
	 Kij2755efUlkcs6k5NHifXKWEEnB9NbMOs0KSRkbGUBhXUmlf7L8NTBGZWWkRSsin9j5d
	 s+yXAEb70toeAXq/T22rlbR3HqnuNPSZ6l9GRnFJ5Xldyu3lMaitt8LLfvY2m6uEOuvtD
	 l6R43HI3qKAka3JPPXIX8ZZZS8QX+h5DpvI73q/Kzzc/6RV36450vAAy96WLQ6CKKeigO
	 b8EqqLIcIOGBG1og2jU/U7eBSA00Fj6gchrkJ6tlsl+n9tYpuIggtCryMDR2/X57n7A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797629339;
	bh=44tfqM5uW6JE1uCH4qf+vUxVt7KoImPhT87Yip2Qrrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oSEjGXCyH0YFtRFXmzT/E81IDMdQWsWa8bJTs/1em5uBO/nigl0tb+LcMtlTWRfPy
	 Yj5+j5QxmntxIGPA1IxuQb17HX0kglAR4micylXt6ewTGnZedwjBU2o4ruTfo8is0+
	 4qv7rrZFHYbzwA7GEsl+9cDGWnSFkMy2KSyUCphuf0m+8GXXEyKFKDqIjfImDWfKDL
	 fhnr4KswmR9CJhYUCKaIDWMgKzZbwSxMkjgyHC6U0vrNTmzoXorfEzFWvPmzTnFTTP
	 zQ28va1XOkDdC1+xR846Kx9NFxKUTm5InDgMYvqla61JbY71ZQlZbpeQL2IRULkHzM
	 v2MnojqS0d+jw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DD792826C0;
	Fri, 18 Dec 2026 21:28:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AEE9FF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A0D59606F1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oNacGJqKr03E for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 911D361007
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::71d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::71d;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2071d.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::71d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 911D361007
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:28:50 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0838.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 21:28:45 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Fri, 18 Dec 2026 21:28:45 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, tim609@andestech.com, leo.liang@sifive.com,
 me@ziyao.cc, minda.chen@starfivetech.com, hal.feng@starfivetech.com,
 lukma@nabladev.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 4/4] clk: starfive: Add the JHB100 USB,
 CPU and VOUT CRG drivers
Date: Sat, 19 Dec 2026 05:28:25 +0800
Message-ID: <20261218212825.3992350-5-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218212825.3992350-1-joshua.yeong@starfivetech.com>
References: <20261218212825.3992350-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::30) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0838:EE_
X-MS-Office365-Filtering-Correlation-Id: 3abd917d-f1d1-4dd3-2483-08df5d4de52f
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|52116014|376014|18002099003|22082099003|261026121527099003|38350700014|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|261009221227099003|3023799007;
X-Microsoft-Antispam-Message-Info: vDutAPGym3lsFQgW15UMwBKLr/Vp0P9pTz9m6oyMcaAjHhbGsFH0iRVl9cBU95VV6Anbk2LLkywsPJMTB8MISUKbwl3/uJb3r9TNjewyHUMSFjpHgqEp0FlHrpPqAFMbOD5NdKupn3dT1zla14Dc5mVKINZVR33NPGFkdX+E6yyQ+nXYFrRtKdKBhFLHpxl0/nIOwz/0BODNxPJmHSeWYqoyz0kYz+nXBg4rVrA6BcWJOLe791BPKVkfic2voAhFeTcxILn1xze2Stp4Nd6/sn34HXLgXJVbFy75NwbRB1RXIMohLfWjq/C4hIrcPU1/tCmfc8JldAE/54j8fJWouz9+JQDxzzAS9v32qpURUYZEOc6wR0jcEC8VlEhJQVAvUu2HOag/iZyNKH8jt6gWb7paHshvzBKz++VIygR43Jm/Ovu1mPCYSAf5vfGajVrLg/P9DTTQSICtiayPGN+Wk1iZ8yYmo+ai+UDjCJnbIO5qv7jDl/jpMtOy2tyWvv8uJpyDiZoQHqIzfRNU7ShZhnjKRGBYZxOwgn9KFGiFKLODdc62KOReFTeHEN2d9Dvm
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(52116014)(376014)(18002099003)(22082099003)(261026121527099003)(38350700014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261009221227099003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KxnGw65pldfjjByDC+1Rvk4zXp6E4zhBisCVBQlmjgxQRfO9F04XGET9jidF?=
 =?us-ascii?Q?G0qJXp289O2m6qW3DRMfJxmsiEHJYNPdQ3Hkfh/o+nrJKdvPstzNkltxaifh?=
 =?us-ascii?Q?f33idjipXkc0dynufCGBaqIwvOfEAHqf/q1l7sFs9mx86XgZDB0Cic9j8mZs?=
 =?us-ascii?Q?AXGRm13SfKJqw6mpeBWONoF7HPq6Gs3eZcwMBmmmUoVCecSZJwmxj2pIfDto?=
 =?us-ascii?Q?icvkdi94SQO9thRFp7TInhqYYLQCaJnVgxnWExUqF1xCmi04fE3Wv8ZREIIL?=
 =?us-ascii?Q?NAMM8+Q4PaFVFar6iClyW1f4kHRcHN/wWGeDewtUuhjx/sFslDhbzTzitXJx?=
 =?us-ascii?Q?2mZ1oDEm9TjjcGk57xDJu3NgshRP3YTK8ZbK+ZL3qFAs0lyv5lhNUkdQZ76S?=
 =?us-ascii?Q?BxcArhOkwojBW1osivD4PlDi1qcJJR0ejwEF3l62Wc9jXvI2hbnDLTE2+GC1?=
 =?us-ascii?Q?hm43e93CBX55tcWHgpv6nNWVjUyXhVHwvDAsyhC/33/AvViZOtIAGqR1utJn?=
 =?us-ascii?Q?nNkZolkrx2HLzuhthFpWx2qp+c27h+RE3rh5zuntV3BssUTb6S1JbxSsFsrx?=
 =?us-ascii?Q?UbAU+1bxKVNt6FEd3C/bvOZkxRXp1FmrirPrDMZ40mr8oHsp2WTdKLiDM/rD?=
 =?us-ascii?Q?1XUWkY77CGGeDfbNVWpiJc9im3KpevwVwF9DZXQGWZAwMNn5YJWOZw2YyBnw?=
 =?us-ascii?Q?S/h2ovr5MglaAtDxXAr5SQACFaPlpxD0qO4ko/Ov1+Mz+kgFvvVwV56w9NUz?=
 =?us-ascii?Q?6RX9DDLZhqY6uhwtgWKgIpRh6kihkqVrkUtlXf5UISCOYh7xO5XZHVijX0b5?=
 =?us-ascii?Q?qTkT53EsZCgg+sKcy96szKgeK/fyTmKIw/D3W2YVxYVIIKszyWFGFwyXaTnZ?=
 =?us-ascii?Q?X8JLKFCIQ4NvLI++ZMVcfvAl++PvvZgRC/yTWl/UuRZn2pSenFFVVhVt/OP+?=
 =?us-ascii?Q?410UydzyWQdGnPB3yQMW2GMDnDSEJjFaPzEPH+g89MHRjyBb82wo+sfURJjk?=
 =?us-ascii?Q?6RSiUECDrbHJzQiqfZHBW9ATMgyi5pUAhx/8KzagP8SVE73cRAEkLMd9ANNs?=
 =?us-ascii?Q?JHDz9u9tOWf7LNQwlyVq1QYtWDWWJXCEWrRYtLtcV44Tp8UyPnehAXHSzH6u?=
 =?us-ascii?Q?ZxRyuY5wC1211TS3A6WilsBNP6KWiRaL+QKlbsAjOZ0aWOBi1JECNWEj1NLU?=
 =?us-ascii?Q?LaBQtkptaAAvMzP9h+/eRhaXJRYsvH2+mS9uTxA44iBXNowHBFxN4DyYEM8Z?=
 =?us-ascii?Q?tnZ+ZYKFE/nAqBTa8zH+IKjKs2FyKeL5G7qJFTY2BGH0wbxHyUJL3HAa8iVC?=
 =?us-ascii?Q?VCD105ZWtvKEpvEooEBAmGGkL3k/tGJrqJFpi6ete5PQOZhOzgpiM7ve5bUJ?=
 =?us-ascii?Q?fxtpra43qnvc6J3hxn8iBVgYBAzhUQPye48oPHmCk9XjqgTYTF1LuMwwzmJA?=
 =?us-ascii?Q?8nj82IkkdABKPyA5wt82IzDWrXkC2yDMBwKr8tQ7HtDqTuTnXns9DH9/HS2/?=
 =?us-ascii?Q?4uXdd2qDz1zpJILaoOMnBYL/p3mIXldIzYJqyBNrGvB5sG19KmMYJD+jb2dO?=
 =?us-ascii?Q?DmEnGs2Mztgfm0cZMoz51eeyF30/rEm4tqgq3QZQj9knnPBTnmrEABV/DVks?=
 =?us-ascii?Q?UnWlcTJXrrD9GHtEUP5WciiyN8H7YNd4NM/M6tHaBHF3bLqEykK2/8T4tDuw?=
 =?us-ascii?Q?lIKgSM7ZKOJvDuJHVtP/9UpqTBEro4C2pwQsuDkFy4jcoz6+m8t1Otzj4veN?=
 =?us-ascii?Q?Uj7NDa9jc75JK+AnN4HLZJJdRMNvW/E=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3abd917d-f1d1-4dd3-2483-08df5d4de52f
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:28:45.0333 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xpEb2Ey3Zv4p6qmKK5XRgCiozCfE9AhSz1sU48N9jLL0tZkSgp9T92dM2BaY/OpilQCBW3XFC4w0+zvne2ITXKTYEjbaf0pacVA6lTUlBYY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0838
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the drivers of the JHB100 USB, CPU and video output CRG domains.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 drivers/clk/starfive/Kconfig           | 21 +++++++
 drivers/clk/starfive/Makefile          |  3 +
 drivers/clk/starfive/clk-jhb100-cpu.c  | 53 ++++++++++++++++
 drivers/clk/starfive/clk-jhb100-usb.c  | 67 ++++++++++++++++++++
 drivers/clk/starfive/clk-jhb100-vout.c | 85 ++++++++++++++++++++++++++
 5 files changed, 229 insertions(+)
 create mode 100644 drivers/clk/starfive/clk-jhb100-cpu.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-usb.c
 create mode 100644 drivers/clk/starfive/clk-jhb100-vout.c

diff --git a/drivers/clk/starfive/Kconfig b/drivers/clk/starfive/Kconfig
index 21949a406b8..d3c63d7a7db 100644
--- a/drivers/clk/starfive/Kconfig
+++ b/drivers/clk/starfive/Kconfig
@@ -68,3 +68,24 @@ config CLK_STARFIVE_JHB100_PER3
 	help
 	  Say yes here to support Peripheral-3 Clock Driver
 	  on the StarFive JHB100 SoC.
+
+config CLK_STARFIVE_JHB100_USB
+	bool "StarFive JHB100 Universal-Serial-Bus clock support"
+	depends on CLK_STARFIVE_JHB100_SYS
+	help
+	  Say yes here to support the Universal-Serial-Bus clock controller
+	  on the StarFive JHB100 SoC.
+
+config CLK_STARFIVE_JHB100_CPU
+	bool "StarFive JHB100 CPU clock support"
+	depends on CLK_STARFIVE_JHB100_SYS
+	help
+	  Say yes here to support the CPU clock controller
+	  on the StarFive JHB100 SoC.
+
+config CLK_STARFIVE_JHB100_VOUT
+	bool "StarFive JHB100 VOUT clock support"
+	depends on CLK_STARFIVE_JHB100_SYS
+	help
+	  Say yes here to support the VOUT (Video Output)
+	  clock controller on the StarFive JHB100 SoC.
diff --git a/drivers/clk/starfive/Makefile b/drivers/clk/starfive/Makefile
index 2d5f84a72e7..7f975f4a2cb 100644
--- a/drivers/clk/starfive/Makefile
+++ b/drivers/clk/starfive/Makefile
@@ -14,3 +14,6 @@ ifndef CONFIG_SPL_BUILD
 obj-$(CONFIG_CLK_STARFIVE_JHB100_PER2)		+= clk-jhb100-per2.o
 obj-$(CONFIG_CLK_STARFIVE_JHB100_PER3)		+= clk-jhb100-per3.o
 endif
+obj-$(CONFIG_CLK_STARFIVE_JHB100_USB)		+= clk-jhb100-usb.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_CPU)		+= clk-jhb100-cpu.o
+obj-$(CONFIG_CLK_STARFIVE_JHB100_VOUT)		+= clk-jhb100-vout.o
diff --git a/drivers/clk/starfive/clk-jhb100-cpu.c b/drivers/clk/starfive/clk-jhb100-cpu.c
new file mode 100644
index 00000000000..3b9f9cc3d06
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-cpu.c
@@ -0,0 +1,53 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#include <dm.h>
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <linux/clk-provider.h>
+#include "clk-jhb100.h"
+
+static struct clk_info cpucrg_clk_info[] = {
+	{ JHB100_CPUCLK_CPU_SENSOR0,	"cpu_sensor0",
+		"pvt-aon",	NULL,	CLK_GATE,	0 },
+	{ JHB100_CPUCLK_CPU_SENSOR1,	"cpu_sensor1",
+		"pvt-aon",	NULL,	CLK_GATE,	0 },
+	{ JHB100_CPUCLK_CPU_SENSOR2,	"cpu_sensor2",
+		"pvt-aon",	NULL,	CLK_GATE,	0 },
+	{ JHB100_CPUCLK_CPU_SENSOR3,	"cpu_sensor3",
+		"pvt-aon",	NULL,	CLK_GATE,	0 },
+	{ JHB100_CPUCLK_MAIN_ICG_EN_CPUSS_SENSORS,	"main_icg_en_cpuss_sensors",
+		"pvt-aon",	NULL,	CLK_GATE,	0 },
+	{ JHB100_CPUCLK_MAIN_ICG_EN_CPUSS_HEARTBEAT,	"main_icg_en_cpuss_heartbeat",
+		"osc",		NULL,	CLK_GATE,	0 },
+};
+
+static int jhb100_cpucrg_probe(struct udevice *dev)
+{
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	return starfive_clk_init(reg, cpu, cpucrg_clk_info, ARRAY_SIZE(cpucrg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(cpu);
+
+JHB100_CLK_OPS(cpu);
+
+static const struct udevice_id jhb100_cpucrg_match[] = {
+	{ .compatible = "starfive,jhb100-cpucrg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(cpucrg) = {
+	.name = "clk-starfive-jhb100-cpu",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_cpucrg_match,
+	.probe = jhb100_cpucrg_probe,
+	.ops = &jhb100_cpu_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
diff --git a/drivers/clk/starfive/clk-jhb100-usb.c b/drivers/clk/starfive/clk-jhb100-usb.c
new file mode 100644
index 00000000000..5363f298419
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-usb.c
@@ -0,0 +1,67 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#include <dm.h>
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <linux/clk-provider.h>
+#include "clk-jhb100.h"
+
+static struct clk_info usbcrg_clk_info[] = {
+	{ JHB100_USBCLK_APB_PCLK, "apb_pclk",
+		"usb_200",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_USBCLK_PHY_24M_REFCLK, "phy_24m_refclk",
+		"usb_600",		NULL,	CLK_DIVIDER,	5 },
+	{ JHB100_USBCLK_USB_REF_CLK, "usb_ref_clk",
+		"usb_200",		NULL,	CLK_DIVIDER,	4 },
+	{ JHB100_USBCLK_USB_DRD_USB3_BUS_CLK_EARLY,	"usb_drd_usb3_bus_clk_early",
+		"usb_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_USBCLK_USB_DRD_USB3_REF_CLK,	"usb_drd_usb3_ref_clk",
+		"usb_ref_clk",	NULL,	CLK_GATE,	0 },
+	{ JHB100_USBCLK_USB_HOST_USB3_BUS_CLK_EARLY,	"usb_host_usb3_bus_clk_early",
+		"usb_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_USBCLK_USB_HOST_USB3_REF_CLK,	"usb_host_usb3_ref_clk",
+		"usb_ref_clk",	NULL,	CLK_GATE,	0 },
+	{ JHB100_USBCLK_MAIN_ICG_EN_BMCUSB_DRD,	"main_icg_en_bmcusb_drd",
+		"usb_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_USBCLK_MAIN_ICG_EN_BMCUSB_HOST,	"main_icg_en_bmcusb_host",
+		"usb_200",	NULL,	CLK_GATE,	0 },
+	{ JHB100_USBCLK_MAIN_ICG_EN_BMCUSB_SENSORS,	"main_icg_en_bmcusb_sensors",
+		"apb_pclk",	NULL,	CLK_GATE,	0 },
+};
+
+static int jhb100_usbcrg_probe(struct udevice *dev)
+{
+	int ret;
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	/* Make sure sys0crg drivers are instantiated first. */
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys0crg));
+	if (ret)
+		return ret;
+
+	return starfive_clk_init(reg, usb, usbcrg_clk_info, ARRAY_SIZE(usbcrg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(usb);
+
+JHB100_CLK_OPS(usb);
+
+static const struct udevice_id jhb100_usbcrg_match[] = {
+	{ .compatible = "starfive,jhb100-usbcrg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(usbcrg) = {
+	.name = "clk-starfive-jhb100-usb",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_usbcrg_match,
+	.probe = jhb100_usbcrg_probe,
+	.ops = &jhb100_usb_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
diff --git a/drivers/clk/starfive/clk-jhb100-vout.c b/drivers/clk/starfive/clk-jhb100-vout.c
new file mode 100644
index 00000000000..9867994f48e
--- /dev/null
+++ b/drivers/clk/starfive/clk-jhb100-vout.c
@@ -0,0 +1,85 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 StarFive Technology Co., Ltd.
+ * Author: ZhiWei Lim <zhiwei.lim@starfivetech.com>
+ * Author: Joshua Yeong <joshua.yeong@starfivetech.com>
+ *
+ */
+
+#include <dm.h>
+#include <dt-bindings/clock/starfive,jhb100-crg.h>
+#include <linux/clk-provider.h>
+#include "clk-jhb100.h"
+
+static struct clk_info voutcrg_clk_info[] = {
+	{ JHB100_VOUTCLK_U0_DC8000_ACLK_DIV, "u0_dc8000_aclk_div",
+		"vout_600",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_VOUTCLK_U1_DC8000_ACLK_DIV, "u1_dc8000_aclk_div",
+		"vout_600",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_VOUTCLK_U0_DC8000_CLK_DIV, "u0_dc8000_clk_div",
+		"vout_600",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_VOUTCLK_U1_DC8000_CLK_DIV, "u1_dc8000_clk_div",
+		"vout_600",		NULL,	CLK_DIVIDER,	2 },
+	{ JHB100_VOUTCLK_U0_DC8000_ACLK, "u0_dc8000_aclk",
+		"u0_dc8000_aclk_div",	NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_U0_DC8000_CLK, "u0_dc8000_clk",
+		"u0_dc8000_clk_div",	NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_U0_DC8000_PIXELCLK0, "u0_dc8000_pixelclk0",
+		"vout_pix0",		NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_U1_DC8000_ACLK, "u1_dc8000_aclk",
+		"u1_dc8000_aclk_div",	NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_U1_DC8000_CLK, "u1_dc8000_clk",
+		"u1_dc8000_clk_div",	NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_U1_DC8000_PIXELCLK0, "u1_dc8000_pixelclk0",
+		"vout_pix1",		NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_MAIN_ICG_EN_SENSORS_VOUT, "main_icg_en_sensors_vout",
+		"vout_600",		NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_MAIN_ICG_EN_U0_DC8000, "main_icg_en_u0_dc8000",
+		"vout_600",		NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_MAIN_ICG_EN_U0_DC8000_SENSOR, "main_icg_en_u0_dc8000_sensor",
+		"vout_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_MAIN_ICG_EN_U1_DC8000, "main_icg_en_u1_dc8000",
+		"vout_600",		NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_MAIN_ICG_EN_U1_DC8000_SENSOR, "main_icg_en_u1_dc8000_sensor",
+		"vout_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_MAIN_ICG_EN_DP_PHY_PCLK, "main_icg_en_dp_phy_pclk",
+		"vout_100",		NULL,	CLK_GATE,	0 },
+	{ JHB100_VOUTCLK_MAIN_ICG_EN_DP_PHY_SCAN, "main_icg_en_dp_phy_scan",
+		"vout_600",		NULL,	CLK_GATE,	0 },
+};
+
+static int jhb100_voutcrg_probe(struct udevice *dev)
+{
+	int ret;
+	void __iomem *reg = (void __iomem *)dev_read_addr_ptr(dev);
+
+	/* Make sure sys0crg and sys1crg drivers are instantiated first. */
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys0crg));
+	if (ret)
+		return ret;
+
+	ret = jhb100_clk_check_parent(DM_DRIVER_GET(sys1crg));
+	if (ret)
+		return ret;
+
+	return starfive_clk_init(reg, vout, voutcrg_clk_info, ARRAY_SIZE(voutcrg_clk_info));
+}
+
+JHB100_CLK_OF_XLATE(vout);
+
+JHB100_CLK_OPS(vout);
+
+static const struct udevice_id jhb100_voutcrg_match[] = {
+	{ .compatible = "starfive,jhb100-voutcrg" },
+	{ /* sentinel */ }
+};
+
+U_BOOT_DRIVER(voutcrg) = {
+	.name = "clk-starfive-jhb100-vout",
+	.id = UCLASS_CLK,
+	.of_match = jhb100_voutcrg_match,
+	.probe = jhb100_voutcrg_probe,
+	.ops = &jhb100_vout_clk_ops,
+	.bind = jhb100_clk_bind,
+	.flags = DM_FLAG_PRE_RELOC,
+};
-- 
2.43.0

