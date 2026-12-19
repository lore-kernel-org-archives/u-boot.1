Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C494606A332
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 11:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UODwO9VH
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB18F60673;
	Sat, 19 Dec 2026 11:07:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YGI3LV-VtY6D; Sat, 19 Dec 2026 11:06:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF83C60661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797678418;
	b=CHBq0SMZsnQoWaPwV5IupueUZYz1YHNCqJ3jx4Rk22UF5YuADyWJpOUMii3osQMHopWA
	 sNmlfKY+frJb5eUSAxVW3gk6GjgHSoOSzG0mFV3YsLUMZOArjNvV1WA3PBimWJSDQvog7
	 IzoT4fbRQ9CFZnlAX5/2w1wVjw/jToTV4PKMkLYtzXNwTH+0OnLguTsNkpYQF/BHmvMkB
	 Jf2AGYtdmIOpW0Uywxqw4GtgVM1jB/ywaWcJ7ytcHeKdMnRBoY4OeC8JK8gwW7UBa4tqh
	 WCqMtafJPqRBi28rAzHvvLaIlvrLEDa8dYOWnUuMRaMM8cLRTkwRO5ryUXfjYJuaaGA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=7hiHZpWMnKu2orVqA3RnD/NbMNeLH+0aMShQ0t8t44A=;
	b=qf94ZKt3eCvMtGmN1EZiRnfla+O8khD3eDnJ7yu7jtsKtjp9AWYVLKBseFu/H5B01q/2
	 0dUTswoc1K0NXI141OuGjtQTmv5h4mg0AoMloTxKqw/eDJJf9EYHQ02Qj5RyMdR8wcYkz
	 phNhSS3yTgDS9X7kFjzLq1U9HLPuBruIWTbULf7fIUrcOiY2HTTAyFCW0m7yvOpudL9uf
	 xj0E0OnaD+eNJnqK+NdtZo/8vRXiK+MEbqWvJK6BrtCM4HIKk+loNwt4s8bE9QAW8ypQn
	 pNvPvZiwGPnseCIJkzF319a3kpV27Z4bReizF5AGqIPTeLrDXxJGQA4lnXc8V2gDRHA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797678418;
	bh=7hiHZpWMnKu2orVqA3RnD/NbMNeLH+0aMShQ0t8t44A=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UODwO9VHsmciK0I5g+ke/f9u4TkKFKVxfV45sW1vL/kf6PKJYrCuBSOD/COIH+/gp
	 1Yqc1gE5hyit3NLSsTnWm47orS6R/BQprR6Wrh9erGKUgRO1FJl7kfatWTBcaLTNKq
	 iW6YLUhey5i4Y/x4UQNDo8cacD9RzsArL9CpcnIP70nhLEpZ6Pg9PhdcuXLxc8Fr4+
	 xbLSF0vaGXqe9+11AYHUmZfsn7tYQ/YXujwJXF+Ma1SY6daUt7JhpHxf96I9d9Ney9
	 +AyE76DSL2ESnLIbVCDLmr4C0KkaDab1HrR+WY7dESsveESRNP3+hxI4wE797v+QTo
	 jB5dU1x7x1gZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF83C60661;
	Sat, 19 Dec 2026 11:06:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D47213499
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C631F40D46
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ujVXbcbZhBF for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 11:06:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B6F840D41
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
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3B6F840D41
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 11:06:47 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0549.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Sat, 19 Dec
 2026 11:06:30 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 11:06:30 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, neil.armstrong@linaro.org, bhupesh.linux@gmail.com,
 n-francis@ti.com, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH v2 0/3] ufs: Descriptor writes and logical unit configuration
Date: Sat, 19 Dec 2026 19:06:08 +0800
Message-ID: <20261219110611.384904-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0033.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::8) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0549:EE_
X-MS-Office365-Filtering-Correlation-Id: efe89985-3981-4384-59ac-08df5dc02278
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|52116014|376014|366016|261021123027099003|6133799003|261021121427099003|261009223027099003|3023799007|261022105027099003|18002099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: XM6sm/0cD0G1FOifPOPCqe6tFbCrUvevl7SaK/ieI+c3H/V91yO5LUBBx9VMSMxg5IEIBfn/h5bGmmleCmNfAb8Ue6STUeYmN9Pn7UzuecNQEW1LNgf8EolFUSHbu3fj85Bg51qv0YJSxQ4lWDzKlyaEqMfaJlkR0BvjaV9JHe6/76sEIE4dnXTHQgsWqay6oKyxCUnto/Xic168SJdaHEl6Zw7+hndK9th7pnjvhT8efCE/wXfxYtg9cLjtrr+EXldQZCcKbLr00WDck6Aeh7LAvVvc9xwBOq2EZ0TRf2wlpiEeATS+3UWvKUA7MYYD1CTv4vi0SvuIMZ2TjFLmxAhykyiUmkluBW9eIywQ+UNy4iFIg9VLVZCL3kO2JY70zJvg619tYDL8i+d1p4q0MUXziBL9d8bwlzs9Tkloycc0GBMv1WdHJO5tEJBZtD0gkDaqD/PUJY2T4KLOUur4TkrbRhvjhwQF+UMRnyiUFPZVvKwpvNldnFlgTb2wel63osySQB1ZhJUD4W9dMcNRW93rygQQhI8nW3k/XUAx7DXBoRWlT9nwn3QZ5ivg9CDC
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(52116014)(376014)(366016)(261021123027099003)(6133799003)(261021121427099003)(261009223027099003)(3023799007)(261022105027099003)(18002099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?RNwwJX9LtyVNjOWYm68wnu3YBz3G0HQk4MvVZtNffHD3vFNM4xEkzZ+8vTzp?=
 =?us-ascii?Q?2QSTJFaEDEUvsOJvuPuwb7nh6+uzy+eMdU3hwJqKGgMQHvu1RFh56s0wZT/r?=
 =?us-ascii?Q?aEP7qCOUoi2JZpAXnLHHPl4fesfJ/M8K7c0PxhJUQnITleKgiTGrQbwAQDBa?=
 =?us-ascii?Q?syoc1wZsokqyMXvGwh1MgQXaCfFPGSZq+DSrUUk9ZMqvKE24GuI/qbww9sOy?=
 =?us-ascii?Q?mxiSEAlqUneFc1smGlYrubOn9ZDLYWCMr/dyIJ0r+bbOtinSfW7wSQ9vQ6B/?=
 =?us-ascii?Q?4TpstP8ju4tmCT/b+gOIq3OlE440OdY/vqIKSzGbuhXm0/h097iJtlY9Bm/P?=
 =?us-ascii?Q?4sx862GEYt4LcisK0yZTVaLTMaPyyT+/O5i3V0SegHsHEomOgwAmIvAQC8iN?=
 =?us-ascii?Q?dhPDN2V0kUNxFF4yJEKmgEiSkoD8DSfmnT1FXWLBlIEm8j3mmTtmz2j+eV0c?=
 =?us-ascii?Q?r6iHPBpPeL9lXCaWg61vB1P5twgDvLTfiAa9REOAMfqN4J4AhGmoBZiWsMdt?=
 =?us-ascii?Q?jJxB2cyZBxqfagRpqghjpP5Cf5jO13zy0wbggf9+lgkRhU8XsowBuC1odj/t?=
 =?us-ascii?Q?bA5TyDq6/6Fi89rqKHNJp4YPY6KosVEpJMPClL3FYrZXidnQvDi9rhlhrEOJ?=
 =?us-ascii?Q?6JSLcRazMuQhYv0vsEntaRA1918CEdH4q08hspm/3j73LcjGDwUM/hHyVS6l?=
 =?us-ascii?Q?UROvW9aOepdtWEDMiJUbSvfV1hMatOEcfA5G7CHATTiFE5Wb3mXIK606Rmc8?=
 =?us-ascii?Q?RVw7s5kKIO1xRibHFR8Vccci5lQ4MtRtc0nvWGGs/b6ylYrvpWdQ8Atpgxxr?=
 =?us-ascii?Q?uUj9zADZ3W0BvrnC0robqV1YtMTfAxZU88d5aEf+b95rqzi4aoud/+OZJOHX?=
 =?us-ascii?Q?kTzHtLKvRV4os1J38xY6QMxFVsTGpwICD0UDAANaRNyFlRgPqjzkmtRm3feh?=
 =?us-ascii?Q?0DBAg2nT9XNjIxClAWAuJp1Pc/xFsAUBGJGk1R8X4h1wKC3W5yPySRIkv+NH?=
 =?us-ascii?Q?7p3lRorRrUcpho3H8LihrM+eeAUypuCjv2zGQk/k+GBvDN7diScpUqzg8oGO?=
 =?us-ascii?Q?kIDaYHajWUeDENCZvmcEpmycxlcIZRTi2A4ju4D/EGMEiMk1eJpYrWuX3kVc?=
 =?us-ascii?Q?7atAXNEOWqian/hGO3KgXmoAyBDBAKeG7nGdgWjnCbmPNKuDKxOKaqQlUP4s?=
 =?us-ascii?Q?STJx5We8oFZiimKHOmUK+NhMXE5TuCdYV7cdHq0seA5M7IzsqZnaIU11Nzti?=
 =?us-ascii?Q?ztFs7qG/L8n8mrS1zinDnlD5crRsM5/pvaBxykWgnnduQY8lt75dM6mWB4U7?=
 =?us-ascii?Q?Na4bqz3iMv0nXUL63mRH2/TFsZ1qBDPHfrZLpu6sphWp460O9E54UvIVfRY2?=
 =?us-ascii?Q?MW4Ri9RV83oe/V96XIe4YggRpGDh/FOcfpqU5O3R7yR9BqlQLnhbgdUx5TuC?=
 =?us-ascii?Q?BEZWhGjKZpNqoiCoN/HFjylUME8M1ggDJvQulO8ipK5LQx714ySyO+8dacDI?=
 =?us-ascii?Q?s5soOnqKjptWveSQPHNEhoQJybnIffB9pnWc5XWAorwTZ5TFSLTFZr/NcFKS?=
 =?us-ascii?Q?yEhqT06P2VOUAFlyltNH65M0RAyyZ2Lix/1FzU/2iMX3BbbaKiVWdUEaLq5f?=
 =?us-ascii?Q?fkAB9U0OVydzlTqAUYoIUWRrZumRVqpX+wuP6/SM9tst1RRyo4X4BCm9wUlG?=
 =?us-ascii?Q?wteuCikO5JNzm97IhNwmM4Ps9o4hgRXw9hQCArdZhbQWreJ8p+C8rEB2sGA5?=
 =?us-ascii?Q?yDippA4tMJV/v8uuVDd7uOjOR7yIgSk=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efe89985-3981-4384-59ac-08df5dc02278
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 11:06:30.5260 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ExS0hwI2Ob2PHylWR/uARkMwOtxZa9Nq6ebJ5GnWdSXKI7hm/uLPEvddnRpGgWRQJCAGN5u5VGxO03H37jn2YmTVjEP3Hd9o4gWnzkJueUc=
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add "ufs list", "ufs create" and "ufs remove", so that the logical
unit layout of a UFS device can be seen and changed from U-Boot.

Applies on u-boot-ufs-next. Tested on a UFS 3.1 device.

Changes in v2:
- Add the subcommands that use the new functions (Neil).
- Read the descriptors when a subcommand runs, not at probe.
- Fix the bugs listed in each patch.
- Document the ufs command.

v1: https://lore.kernel.org/u-boot/20261217185239.974023-1-joshua.yeong@starfivetech.com/

Joshua Yeong (3):
  ufs: Add logical unit listing
  ufs: Add logical unit creation and removal
  doc: usage: Document the ufs command

 MAINTAINERS              |   2 +
 cmd/ufs.c                | 113 +++++++++++++++++++-
 doc/usage/cmd/ufs.rst    | 121 +++++++++++++++++++++
 drivers/ufs/ufs-uclass.c | 225 +++++++++++++++++++++++++++++++++++++++
 drivers/ufs/ufs.h        |  76 +++++++++++++
 include/ufs.h            |  47 ++++++++
 6 files changed, 583 insertions(+), 1 deletion(-)
 create mode 100644 doc/usage/cmd/ufs.rst

-- 
2.43.0

