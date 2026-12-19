Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA8B606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 19:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wg3nzMAC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC46C40C11;
	Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uDXFl6v6zuSh; Sat, 19 Dec 2026 19:12:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BD52D40BC6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797707550;
	b=EyePcswmpxMVsR4o2eb2I9NVYQfYlP46/Uz4RPyXveqUFdheR2DGLfy4iSqCxrrgTrBX
	 Hp0L+kc8UOo89FeDE38n5sjUZ8ktjC/b/nsT5clhu1fW6CqbRT1XhIn9/Exp4PigPxz21
	 LJJHC89xYe7BucBRpGZkkC2GkNAN85vMTd1Iy/3ep308qgSwv3myfGEHQE7ULePS+5lry
	 0B/ltx3piWjeAZ3cEnR0hTVbsNJFmV0We1G7qcdo7DCh4swDOY8MayVCnqNeOC3xhnkVo
	 +gpaZObWERDcYZ++D6yzTAE+o4fWb6PdKvhib9sRSW2FvJpRL/kBxVwySgKTTd1xDRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797707550;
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
	bh=510wYX84YT3HD8tbVQgUYMN83BjrlONvC4xPwtMEkqg=;
	b=YLEMPJGrCKPsCNAYKYtxQqskgrB/r9kEHXCLv0JhpFjJN4ehwqYsjxmMYgKBUjnUPxEU
	 zvCHSQETuud4Mhqk7axk+h8h/s+P+ZTXW8w8KMe19ydm5CxmVjpG91XEaQizQ2RFIoUjF
	 DsbSBPbE5ezSR1lj+9UdaDVUS2mMDpvbJvPoj1/XwCDsszmmgaXz63Qap74zW8SFbb/bE
	 7dVEg5FAVlhUOEK+wwanF35Jfz8KT6UOTg6PxEd0KqBM6+U0FgXIOyGlIMoGY0swROcZU
	 vJUO1Xb5qvzm9IH1VVjjyNlTJ7uUGW0d4PgqwTJwVbHTNmJcuaZ9laPzJPlS30oVl6w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797707550;
	bh=510wYX84YT3HD8tbVQgUYMN83BjrlONvC4xPwtMEkqg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Wg3nzMACY/3lxbf9SYZoFLqqzHhDdfoFD0iaXJUmnL+RN95/Nd0yUN/2OUT/Tm34B
	 B8UfFwBQ39mtNA0IcncdC51/UAaIRljb7TMJh3aZISPb58eqBTX6VWywJt3hrIUExs
	 QfOxUr4HGiMsB9x32QWG8B4r+rXZVwRR0zFDH7pcqalt72W87aFNIT09GZKGde7RnY
	 8F8pP7Q2xHLNdnHIfWs8HpGjHCIfp3xxRZJ9i2AfMfxHzMVFtnBDMy+/YOXwg6hWxK
	 TtAFj77sx3/hyuzzTyZSxSEpNzXS7mm8pzJPP/MFWRIlVFXEy/CNMgeHHgw6PV/ZA2
	 4sh6lCQ6sUzCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD52D40BC6;
	Sat, 19 Dec 2026 19:12:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5EC2CD3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 348D040BCE
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id phcnbtGIuVsO for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 19:12:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6151D40BB1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::708"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::708;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20708.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::708])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6151D40BB1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 19:12:22 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0520.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sat, 19 Dec
 2026 19:12:13 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 19:12:13 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, leo.liang@sifive.com, tim609@andestech.com,
 me@ziyao.cc, Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 00/11] riscv: Add the StarFive JHB100 EVB1 board with UART boot
Date: Sun, 20 Dec 2026 03:11:47 +0800
Message-ID: <20261219191158.2358549-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0019.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::22) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0520:EE_
X-MS-Office365-Filtering-Correlation-Id: 6245e14f-1d84-4a12-49e5-08df5e03fcf1
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|52116014|376014|1800799024|56012099006|261009223027099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|38350700014|10067099003;
X-Microsoft-Antispam-Message-Info: Yxlh1I6fnl35K17WMEdkZQqBp0Yqw9b4gsv05gKKtUgZoZD2XqSix7Jin2GZhGvvONK5woA25uLrXymKREOT5BIxEeJQiuGlTmRmG3zIt81c/9fkIvaS50ynzfX4wtfLvVnmnZ1+Xgdmb1nt6V25cKnGMaa2CR1m74385xwkxw06ds+jwjuVHWgVeTTSJPLQvtWRMhu4RNL22OvYBMc3kj7UJLWOs/AlvfI9ywnk3/itZx3daNAyXhesIYEbh1zcV7ZXEcgK4Xg3NRhy1Sh3friAodHE0oOsa9gltKNcl0F5WzPTUwjFHtF+CUNtJ57+A7xWuoZDdH8X6upyGSFE5pAqfuN+97X6NdGLdrie4yDIhrCS6XX0iGIQm3VqezMeVnHunA3UNL0aMaOKyZ6pUqEewGyXwzpGr8JiD+HhGYUdPFlWkRjdyPE4PybC+Kk1g/w7YjLL4spbcTd6gB1RFGeqq95QKjq4A9PPB8pxrwt9IVo7z2NtIf7IFpf57C3T04vsT0lGxQxEIZx7lO9ONgM1gEzBwmf3KrXK7wH3Awf/TuNDYJO/J52YZrmLrNo2
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(52116014)(376014)(1800799024)(56012099006)(261009223027099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(38350700014)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?7fAnDa3aO8LFprBHtuoSVK5ICQTuFNZCj1xlTPMTKNtbUX3yCo1s42F6nqPZ?=
 =?us-ascii?Q?AbHX+M+kugkmCgZRqKrGocM4VjRJmpVZEtPfTJRTrNLOuhlPZQTdsOw0reA0?=
 =?us-ascii?Q?1sOBOWpLdQcifSQPXZcUzUQa83xzRsuS9XJC6HY3t9o0pXyY3e5DL2J5JnQy?=
 =?us-ascii?Q?dZq7TuNg3fIKifzZq5mKhIK2r+jhtSf7LrmYdv9EyyywR3El1wg3K9cnbD+i?=
 =?us-ascii?Q?/ZZhrgSYoEf5AVqCgJUGyJ65Q+QgBHYwCSOOj9rjklr7GpXddx2xJLaK3u+x?=
 =?us-ascii?Q?dky68kUxPXxzScsN/7jGWGv+YKCHBRB1KTpu1bb0v/oKRcAEWQB1ugD/I6VX?=
 =?us-ascii?Q?5ywr096RBbf91wqKclAw+N1GluJCS8YQIo2W3Yiesjsu+lATAfg8Tcg53HjE?=
 =?us-ascii?Q?JbUEsle0eXVRjdWOCypBbmDZC+beqVeSyXwFYMiZMu3/V+6RI9ZGEgZvfk/W?=
 =?us-ascii?Q?sX+/QLiYmz7fZYI0PyKqWb6m6FDU1H1yPGfoTmd71LrLfEGuU9EAgNVW0gzc?=
 =?us-ascii?Q?dlU5h0SbMURo0GhaMBntetnRtdl0tXV2uVjidvs9pudjkz9kMtoQEnF5NucZ?=
 =?us-ascii?Q?JZ3xKvHwCj4hWWpyaJePWNO8q1g6pLEgMV86ilp46sMjbYj7D5+v7s0MgzlJ?=
 =?us-ascii?Q?j5pxpazabK2AsY9oeFA9rQUKqPEBZ91+xeiIWq3mltf7nONKG36QGvuqKeZ3?=
 =?us-ascii?Q?eHuJp1bkXICZ+IKgMWEDcyui//YbDO2fMw8v2Y8pCfWAM6J+chJVWs7INjKW?=
 =?us-ascii?Q?bFfJhyuiyX3UamqZAWEViwfkebqJXCfovk87g5x19zP/5x8hmdPgnRf6lLIb?=
 =?us-ascii?Q?pMsST9bLM5t3JyEbZWe3QWDUEWtYFz4f4hRd+JAVVfvaQQ5aJ1L8GYcCY8L+?=
 =?us-ascii?Q?sTz/gv7fGwoFT/6zZPIaSy7X5thj9tyILA3ph+Jo+j7l+piOnNFqOfLdJ171?=
 =?us-ascii?Q?+I4Lfn39O3lhyXBj7TCIb6C9uwhvofzcNFh3mb4HY79ozBXl6gh9tLO5NWSh?=
 =?us-ascii?Q?jo6wZkH/kk5DXX2xJoh81cDSumRr0LYtbRc7X/2jpvnN/o9uPOoX+FuuTzXg?=
 =?us-ascii?Q?Oc2JYCaHlwlCeE4dnd5x7nEHRETB7SaWU7BH0rUlgmXCMxb9KCW32+icGTKC?=
 =?us-ascii?Q?vysOpzJ8je1uHowr+1N0/a7VV0GNSFPc5Nj66krig9gmQ8rcIIV6oeZroGWS?=
 =?us-ascii?Q?b7PyLyLL0DG1Vb2sS21CmUv99GhVMsf7q9/o5e6b/Mgb/wwGuHDBXg2UJrYo?=
 =?us-ascii?Q?byDIWXi/FZRExhaPzanDMGO648fRAeEBqjnKooYngopfB2/RY/HCpApB3mxK?=
 =?us-ascii?Q?mwMmRD6Q8aKwHZ30MVSUJTe2AzSQ0xQwIarXf6y6yERnUN40VrsnWF03eQiL?=
 =?us-ascii?Q?4uYXZJHQLVaaPs3IMLt38NZLbnablbH7izK6A18S/diU5ChyGggPJF74IOPr?=
 =?us-ascii?Q?PQiZpq/O8trrEa6msGcoRzYVldg51LGbhrAf/OLk6beOd3nsjR7tRU/hexur?=
 =?us-ascii?Q?uKhOk1ExQ3gfbNwU0gME/IJz2/mAJIjAIHsra9saaDYKrrbV5sMGB98NzLRU?=
 =?us-ascii?Q?K5HoApk9n12WIycCaPYpaw1Zd4t3gp/RYPo+FlsbTENH/DYK4qIWks46d+5z?=
 =?us-ascii?Q?WgavFPKFFxnjmMb1ImQD4xdxjfikT6X0HPtyPE6g9j94qolCCLol2o2ndBBE?=
 =?us-ascii?Q?dRToFooH0YFyIJ6pYNFkwHchfrA9TFaJu7KeL124QXy9d5aB5W1wCq4diVFW?=
 =?us-ascii?Q?4WG855T6Wquq4g6GYMRdAjTtnfQDnfs=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6245e14f-1d84-4a12-49e5-08df5e03fcf1
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 19:12:13.3445 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UZWodUdn0EG7tWpQDNhpo2Yj7hvE9v+va0OsnbhgwYHTCbw18vC0E0ExzoesdKrPvTgLjPnz1c3U89KHapvcnsVtgXcCHmviRfxaUlt6/zA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0520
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the device trees and board support for the StarFive JHB100 EVB1
evaluation board, ending with starfive_jhb100_ab_defconfig. SPL loads
U-Boot proper over YMODEM, and U-Boot runs to its prompt on the UART
console. SPI flash, eMMC, Ethernet and UFS follow in their own series.

SPL needs the StarFive boot image header to boot, and this series does
not add it. The board documentation in the last patch describes the
step.

This series needs the following, which are on the list and not merged
yet. Apply them first, in this order:

  - "starfive: Prepare the JH7110 clock, reset and pinctrl drivers for
    JHB100"
    https://lore.kernel.org/u-boot/20261218110333.2106662-1-joshua.yeong@starfivetech.com/
  - "riscv: Add the StarFive JHB100 SoC"
    https://lore.kernel.org/u-boot/20261218211918.3991130-1-joshua.yeong@starfivetech.com/
  - "reset: starfive: Add the JHB100 reset driver"
    https://lore.kernel.org/u-boot/20261218212421.3991471-1-joshua.yeong@starfivetech.com/
  - "clk: starfive: Add the JHB100 clock drivers"
    https://lore.kernel.org/u-boot/20261218212825.3992350-1-joshua.yeong@starfivetech.com/
  - "pinctrl: starfive: Add the JHB100 pinctrl and IO-domain drivers"
    https://lore.kernel.org/u-boot/20261218213034.3992554-1-joshua.yeong@starfivetech.com/
  - "serial: ns16550: Support the DesignWare fractional baud divisor"
    (v2)
    https://lore.kernel.org/u-boot/20261219115913.704062-1-joshua.yeong@starfivetech.com/

Joshua Yeong (11):
  riscv: dts: Add the StarFive JHB100 SoC core
  riscv: dts: Add the StarFive JHB100 EVB1 board
  riscv: dts: jhb100: Add the U-Boot overlays and binman image
  riscv: jhb100: Add the power control unit (PCU) driver
  riscv: jhb100: Add the reset event decoder
  riscv: jhb100: Add the boot source definitions
  riscv: jhb100: Add the affixbootargs command
  board: starfive: jhb100: Add the config header and default environment
  board: starfive: Add the StarFive JHB100 board
  configs: Add the StarFive JHB100 A/B defconfig
  doc: board: starfive: Add the JHB100 EVB1

 MAINTAINERS                                   |   4 +
 arch/riscv/cpu/jhb100/Kconfig                 |   1 +
 arch/riscv/cpu/jhb100/Makefile                |   3 +
 arch/riscv/cpu/jhb100/boot_env.c              | 188 ++++
 arch/riscv/cpu/jhb100/starfive_pcu.c          | 100 ++
 arch/riscv/cpu/jhb100/starfive_reset.c        |  48 +
 arch/riscv/dts/Makefile                       |   1 +
 arch/riscv/dts/jhb100-crg-u-boot.dtsi         | 132 +++
 arch/riscv/dts/jhb100-evb1-eth.dts            | 136 +++
 arch/riscv/dts/jhb100-evb1-peripheral.dtsi    |  32 +
 arch/riscv/dts/jhb100-evb1.dtsi               |  93 ++
 arch/riscv/dts/jhb100-pinctrl.dtsi            | 137 +++
 arch/riscv/dts/jhb100-pinfunc.h               | 757 +++++++++++++++
 arch/riscv/dts/jhb100-reserved-mem.dtsi       | 210 +++++
 arch/riscv/dts/jhb100-u-boot.dtsi             | 234 +++++
 arch/riscv/dts/jhb100.dtsi                    | 867 ++++++++++++++++++
 arch/riscv/include/asm/arch-jhb100/ap_core.h  |  13 +
 arch/riscv/include/asm/arch-jhb100/boot_env.h |  13 +
 arch/riscv/include/asm/arch-jhb100/boot_src.h |  31 +
 .../include/asm/arch-jhb100/starfive_pcu.h    |  27 +
 .../include/asm/arch-jhb100/starfive_reset.h  |  38 +
 board/starfive/jhb100/Makefile                |   9 +
 board/starfive/jhb100/board.c                 |  31 +
 board/starfive/jhb100/jhb100.env              |  31 +
 board/starfive/jhb100/spl.c                   |  65 ++
 board/starfive/jhb100/starfive-jhb100.c       |  49 +
 configs/starfive_jhb100_ab_defconfig          |  76 ++
 doc/board/starfive/index.rst                  |   1 +
 doc/board/starfive/jhb100.rst                 |  61 ++
 include/configs/starfive-jhb100.h             |  28 +
 30 files changed, 3416 insertions(+)
 create mode 100644 arch/riscv/cpu/jhb100/boot_env.c
 create mode 100644 arch/riscv/cpu/jhb100/starfive_pcu.c
 create mode 100644 arch/riscv/cpu/jhb100/starfive_reset.c
 create mode 100644 arch/riscv/dts/jhb100-crg-u-boot.dtsi
 create mode 100644 arch/riscv/dts/jhb100-evb1-eth.dts
 create mode 100644 arch/riscv/dts/jhb100-evb1-peripheral.dtsi
 create mode 100644 arch/riscv/dts/jhb100-evb1.dtsi
 create mode 100644 arch/riscv/dts/jhb100-pinctrl.dtsi
 create mode 100644 arch/riscv/dts/jhb100-pinfunc.h
 create mode 100644 arch/riscv/dts/jhb100-reserved-mem.dtsi
 create mode 100644 arch/riscv/dts/jhb100-u-boot.dtsi
 create mode 100644 arch/riscv/dts/jhb100.dtsi
 create mode 100644 arch/riscv/include/asm/arch-jhb100/ap_core.h
 create mode 100644 arch/riscv/include/asm/arch-jhb100/boot_env.h
 create mode 100644 arch/riscv/include/asm/arch-jhb100/boot_src.h
 create mode 100644 arch/riscv/include/asm/arch-jhb100/starfive_pcu.h
 create mode 100644 arch/riscv/include/asm/arch-jhb100/starfive_reset.h
 create mode 100644 board/starfive/jhb100/Makefile
 create mode 100644 board/starfive/jhb100/board.c
 create mode 100644 board/starfive/jhb100/jhb100.env
 create mode 100644 board/starfive/jhb100/spl.c
 create mode 100644 board/starfive/jhb100/starfive-jhb100.c
 create mode 100644 configs/starfive_jhb100_ab_defconfig
 create mode 100644 doc/board/starfive/jhb100.rst
 create mode 100644 include/configs/starfive-jhb100.h

-- 
2.43.0

