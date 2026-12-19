Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC40606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SMP2Dhis
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69DB140D41;
	Sat, 19 Dec 2026 11:06:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZeGozm1d4xsh; Sat, 19 Dec 2026 11:06:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99BA840D46
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797678414;
	b=bHGgXr1A/a9QVauZOdlZbuhg0Qwj0D9WZthJNxye4ikthKjOds3mnetQjKNEbj25Y3NG
	 Kc1tjhC94COGr5h+L7msn6asQyjVjSC9E3cFrI4L9uPC5/UVpRX9zuGHhnQBrECy5wf6J
	 ABgzRDhZjWdX8DgMorH7o3EsU7vey3QF8OxDjiNwQl1m9Ti6w/lwnaKwl6iv4PsmBS3GH
	 1thJ9PZdVycu/RFDnv3MxS5rt1Z3WANkZKKcdsNdNhCAw4FCOnE/hVQIp5l+gDUy+JxtA
	 iV6S138ucLRN/m1vMqdcXoXRVJOv1OQ3n57EwMnYgNwD1UlBDNWbT14kMiWV3Yc+ISQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678414;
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
	bh=oOczXiHM71fIxtE0RkWGNOki8IODXsuxOOiajhu0EnM=;
	b=R76yIAPFYm3snvgfyX8qQnjxBvcsNvcdWUFOwgM7nERwhWxPOBBPxhDGDo2ndZMc0EuF
	 CZZrAZOwxr3yiL7xInH/WQTLrhIVqzVRlf5U3VIow8XoKddL6nus+5IrdfpXkEwAP1/CZ
	 C9H9kas6tOHIJzCOLm561RBYreKuQxIGC/PD03DZIFw2PLnObegkssIthDnXiWZYiNaVJ
	 Qo2HPWy0YR3OMobQNvPfjfEW8Qwlvuvn3Ad4V6vyyPe3S+1dbDx4fdsE0Y/sqklr66cWo
	 S8fpHXwAHP8i84Vm1ajQchEPPwY9lkav7YCBj/RXIBMGJDI6/HUf6UVtaJjbtRzZv0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797678414;
	bh=oOczXiHM71fIxtE0RkWGNOki8IODXsuxOOiajhu0EnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SMP2Dhis0InhJAyyWh0PJXvsr1d/K7/Pt3gNOv1SPdpbUAmIkxVc5vkDpU1W9gscC
	 nEMH5W01oPBKm47GjmUiBY0AJdItn0CEVN3TCFszwHPpCw54qitXDiiNIYNP1JtmAO
	 TEDrireGkKNZvwkLmmO2ln0aXVkaAd3qLigtH03TBk5jnBrigdjVTnVZqzvyxtcbph
	 QPbjrjdT75MDIJjdYDC+TwPon2bKf9vNvO14gPGa4VdO0AeCA0kHtL8ENlmNCdT70R
	 VUw1sYJbJp7yuK6BVelkFWUH727Ssn8TQ5w/kR7KlpEubs7gQTSoCQsgSD57zCcW8Q
	 zz1ijx07IM0Nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99BA840D46;
	Sat, 19 Dec 2026 11:06:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C44DDE4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A9FD240D4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZKjSxkhbZzkn for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:06:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7B7A240D54
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::729"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::729;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20729.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::729])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7B7A240D54
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:52 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0549.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sat, 19 Dec
 2026 11:06:36 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:06:36 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 3/3] doc: usage: Document the ufs command
Date: Sat, 19 Dec 2026 19:06:11 +0800
Message-ID: <20261219110611.384904-4-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219110611.384904-1-joshua.yeong@starfivetech.com>
References: <20261219110611.384904-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0033.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::8) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0549:EE_
X-MS-Office365-Filtering-Correlation-Id: d3721317-fbe9-4e4d-fe6b-08df5dc025b2
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|52116014|376014|366016|6133799003|261021121427099003|261009223027099003|3023799007|261022105027099003|18002099003|261028144727099003|261022075727099003|22082099003|56012099006|261026121527099003|261102123227099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: nHX/dmka/bzbDSaz6HOrPpbpiptcB5VGCHwwPG3vJX0qMh7EDht+6CkCAInKOX7Yf4iCFgypIpQh6GbH4IWB6iJptnsmEHp65LUNDX39/JpKdnqxFtxhMrhL2nYf7RnlyyrXG89hqZ2g6KBa5JwPTYkKuyMo4qIuIHsxjBRCPfAEOLULbIHs68bkQYmTLAz8nmUPms12gVdQPOUCqADZf5BjwRWjY1kwOFeIzTSgA2B7IglvRp9WtoplxnEFBCLA3I5zFVvQBuTgGCAE6e+c9eGWNX8Ytri/AsoUG1ETYmOJPW5DzjlDcfSCAXU5hzXXYUMHJT7HRnma2ttC7iDXPGtrSBK5F/tH9R7AykX62vZFbkgzfsPcPhUM4iqooRcmywKAeuG9KL1SvzTrPb73ZF6qrsD5+mF8PnvHZZsD0IA00PUSmsvP0AdWGIgZd5F0kBEzjliaGd56/emrzF2+F0J8aPte2yr9Hpy1iz60ZgOlZi9ykNZf6w8z9i6i+viBTw9DtQpNNrPKOgAAskwsMIvhU22KUnv0xzzs6WPSH8FZjx+yKObP55k50TlaRkFv
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(52116014)(376014)(366016)(6133799003)(261021121427099003)(261009223027099003)(3023799007)(261022105027099003)(18002099003)(261028144727099003)(261022075727099003)(22082099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8/IApIGLAXZcnauAp5KbVuM0UNX9HqeG9TjSagcXVrw75YteU9YHZgqvZtiZ?=
 =?us-ascii?Q?T2D4VZbr2kAh13fGlihaCyewcJlf3JFUY7NIZZH6z8mpG8jCxaF5BFN0LudO?=
 =?us-ascii?Q?wzjPNpJxCcZBS9vpfTXV3FtbOH8gnByugEceGDVgoC96uJbTMJL8tKfz9gl5?=
 =?us-ascii?Q?s9y/ronMBUeRSz8+yvjVCZZCFRSWMI+aDlp/igdP6EHyEQdqAwN1bwlssmVi?=
 =?us-ascii?Q?dx8YhagF42O3K8z8VLmBULqTGHEziCf6QhGI+VDssAKQSvae9dgAVdQFxU8s?=
 =?us-ascii?Q?airT0Pz0Gea5ayvFjyMH8k05YQvQQbuXkcu6dNd2wEVruh6zR/m1KLc4navB?=
 =?us-ascii?Q?L4QGYVE0aFlNFe2ktPiz7hdrg8Om6g3yfx8oXFM8NebuPz0fvrvBhkjBoxKR?=
 =?us-ascii?Q?ZpGTmSMoQ0SPPp6eK/nEVnww/mMfoCH7rEimMQkbQNsw/ZbkpvOCwKj8Aslx?=
 =?us-ascii?Q?WGSMsc0EQMlw3tB9qSJxVr0AwAbf03vj+BNW2Sc9JhP2MHYxTsfPUuQ2hgKn?=
 =?us-ascii?Q?OFe83Mbhs2KzIqAezK0556C8lVoF0fkqFTR+e1MJr84HoOiMFU+OcjmpwxLm?=
 =?us-ascii?Q?oUYVsGd7AP+AjIMuDu38jn/U5/Ryze05HayouNy8ASKWF+U1aHfUqbl0U3m0?=
 =?us-ascii?Q?JlmEy2jbVMMz41ZOpKvs9CXfJONM+I0yz2fzxJN96h9/zyXCEDFPyk0KRyZy?=
 =?us-ascii?Q?Unpb8wzAJ2n+JOiB81HawrHjLUEc7e/Oq4MDEWTsEdi8r8u1AmT7K7yjkyLm?=
 =?us-ascii?Q?G8yMgrA688CnnM0mYoRHUKaHhTTczT+yyRor+ok65l4lZ8uMEJZDmtTWJOP4?=
 =?us-ascii?Q?17A1aFJaUY6a70uQ2wf5bzrPwjLhWsiQi6Z2nq2xk8JN1iJn6LY3Criegqja?=
 =?us-ascii?Q?Qj5pw5fC0/m4GiHt+2pgfYcx5N5QljXbiSY7ToYNPtysKDqL4YsuRFoBTAYI?=
 =?us-ascii?Q?EDaOMRD3CHsi9NWr0ODCk6YxN8Stj1mnXLsfJfR1quWAGFsn5RMUNZYofJoE?=
 =?us-ascii?Q?4iRWXH6/xWcTdtVIKzVr7GcXJgC1tJKo+FV5r0Vebo/b6xFbCFsFZ4aO3uC0?=
 =?us-ascii?Q?UhaK4a9AQXmUjO1BxdqR68JtH9RtNRY8e6Lx+ahQPofClHnvIk7cR3vNjFR5?=
 =?us-ascii?Q?FX1ZCSQPPZ1ttbW3XbfbE23uhFtO3yWxkPZJcK8p6t67B/hxbgWgRN7+VZxD?=
 =?us-ascii?Q?zNEXAZwgkhb+p2eI4WA8941cNavHee2m74bX1vC6Skfofn04gH+OdGUXKU/b?=
 =?us-ascii?Q?xLYYZpB/Vs5+OAMpC5elfLi++bxmzLl7Al8OgDJ68FvuZZ2FX8wRAG9lLJPs?=
 =?us-ascii?Q?rZ1voOC5u2l83LN3bLIUXLsNbQct3AF+bvoObPay6zTFk/glCRCrD++cEWyO?=
 =?us-ascii?Q?hw/YlaS5L6mMpPAdml9+CY4fW2ABOvP5BPoFsQlzu2T3F2/tSOdAOlL31Nf/?=
 =?us-ascii?Q?tOeBES/Rugw8SNljmUZ2X31Szi6Gc/n0y4VN8P6iIwHVWJPDoXSM67PrTVFl?=
 =?us-ascii?Q?bZY778E6f+KJmoRoOcvS/uz8/19tZyLnMBkn9isnqaESJ2+0xfQ0+8cPSa1J?=
 =?us-ascii?Q?epa777wZsZpHnBAcJj8l17CrZGwv4W7gFa+sSa1ED0j65pyWpFAm74TdTpzd?=
 =?us-ascii?Q?iuUew9Wjyk1G5TWivjUnQ11QpTqZ3u4YArVvL+5LlCVyzvlMS9MftamlqSEc?=
 =?us-ascii?Q?LG/2KcivZYMRwH/afj9TwQf7H3BC9Um4uRuVPPPUIa7LIVV6uSzig7wFmJaJ?=
 =?us-ascii?Q?7wmVdqO/k+j8zgheNiYBs6IMMLNWPJ0=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3721317-fbe9-4e4d-fe6b-08df5dc025b2
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:06:35.9346 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LYzXVq5SbJhAlijPNbfNQY6sbVVS1fnoXDlkufe5sAYcpdZEQZW/E32+mifMxZ5/H1jxaqMexW0jwvEb5dhZR1ERLGa3FJkNImhIfG7jtOU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0549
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

The ufs command has no page in doc/usage/cmd. Add one, and list it and
cmd/ufs.c in the UFS entry of MAINTAINERS.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
New in v2.

 MAINTAINERS           |   2 +
 doc/usage/cmd/ufs.rst | 121 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 123 insertions(+)
 create mode 100644 doc/usage/cmd/ufs.rst

diff --git a/MAINTAINERS b/MAINTAINERS
index 55c394536ca..62462f28a33 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1858,7 +1858,9 @@ M:	Neil Armstrong <neil.armstrong@linaro.org>
 M:	Bhupesh Sharma <bhupesh.linux@gmail.com>
 M:	Neha Malcom Francis <n-francis@ti.com>
 S:	Maintained
+F:	cmd/ufs.c
 F:	common/spl/spl_ufs.c
+F:	doc/usage/cmd/ufs.rst
 F:	drivers/ufs/
 
 UPL
diff --git a/doc/usage/cmd/ufs.rst b/doc/usage/cmd/ufs.rst
new file mode 100644
index 00000000000..741a1fcef0e
--- /dev/null
+++ b/doc/usage/cmd/ufs.rst
@@ -0,0 +1,121 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+.. index::
+   single: ufs (command)
+
+ufs command
+===========
+
+Synopsis
+--------
+
+::
+
+    ufs init [dev]
+    ufs list
+    ufs create <lun> <size> <boot>
+    ufs remove <lun>
+
+Description
+-----------
+
+The ufs command initializes UFS host controllers and configures the logical
+units of a UFS device.
+
+The list, create and remove subcommands act on the first UFS device, which
+they initialize if that has not been done yet.
+
+ufs init
+~~~~~~~~
+
+Initialize the UFS host controller with sequence number *dev* and the device
+attached to it, or all UFS host controllers if *dev* is not given. Run
+``scsi scan`` afterwards to use the logical units.
+
+ufs list
+~~~~~~~~
+
+Print each enabled logical unit with its size and whether it is boot logical
+unit A or B. Then print the capacity that no logical unit uses, and the size
+of an allocation unit.
+
+ufs create
+~~~~~~~~~~
+
+Enable a logical unit as normal memory.
+
+lun
+    logical unit number. Only the logical units that the first configuration
+    descriptor holds can be configured: 0 to 7.
+
+size
+    size of the logical unit in allocation units, decimal. ``ufs list``
+    prints the size of an allocation unit.
+
+boot
+    0 for a logical unit that is not bootable, 1 for boot logical unit A,
+    2 for boot logical unit B
+
+ufs remove
+~~~~~~~~~~
+
+Disable a logical unit and clear its size, boot LUN ID and write protection.
+
+lun
+    logical unit number, as for ufs create
+
+ufs create and ufs remove rewrite the configuration descriptor of the device.
+They fail once the device has locked that descriptor.
+
+.. warning::
+
+   The device can reset the data of every logical unit when it takes the new
+   layout, not only that of the logical unit which is created or removed.
+
+The SCSI devices are not updated: run ``scsi scan`` after either subcommand.
+
+Example
+-------
+
+List the logical units, create logical unit 1 with 16 allocation units as
+boot logical unit A, and remove it again:
+
+.. code-block::
+
+    => ufs list
+    LUN  | Size (MB) | Attributes
+    -----------------------------
+    00   |      256  |
+    -----------------------------
+    UFS unused size (exclude RPMB): 60792 MB
+    Allocation unit: 4 MiB
+    => ufs create 1 16 1
+    LUN 1 created successfully (64 MB) (Boot LU A)
+    => scsi scan
+    scanning bus for devices...
+      Device 0: (0:0) Vendor: KINGSTON Prod.: CY14-64G Rev: 0002
+                Type: Hard Disk
+                Capacity: 256.0 MB = 0.2 GB (65536 x 4096)
+      Device 1: (0:1) Vendor: KINGSTON Prod.: CY14-64G Rev: 0002
+                Type: Hard Disk
+                Capacity: 64.0 MB = 0.0 GB (16384 x 4096)
+    => ufs list
+    LUN  | Size (MB) | Attributes
+    -----------------------------
+    00   |      256  |
+    01   |       64  | Boot LU A
+    -----------------------------
+    UFS unused size (exclude RPMB): 60728 MB
+    Allocation unit: 4 MiB
+    => ufs remove 1
+    => scsi scan
+
+Configuration
+-------------
+
+The ufs command is only available if CONFIG_CMD_UFS=y.
+
+Return value
+------------
+
+The return value $? is 0 (true) on success and 1 (false) on failure.
-- 
2.43.0

