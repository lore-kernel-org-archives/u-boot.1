Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F896606A681
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 07:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fNR9kxgB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5259080DC0;
	Tue, 22 Dec 2026 07:50:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Js5FpqkBJ-P; Tue, 22 Dec 2026 07:50:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E67C580DAC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797925802;
	b=AC/ouMqJgxUHGIa1R1iWMBZdHOd0tWWWo7pL0k7zHAZYPX+nPan9l1j4iQppFSN8WD2V
	 fiAwdccyZtaTYtT600Zfh51TwKseIMUhe7w2fFXwgDUh0t+FJv3v9/i7ti7ESXvogdwM+
	 JY5EwBFD5jVh4aXa9MHTYszVmbJkz1041wlTdcIhYuCQohAD0PrNmgm0VTEUAVpN5xnIn
	 SFpCddAv/SmqezT+NbUB7bcVsFWMSJeROa6/73u/G9uHIx3WJ7cnOMDfbtusygFz/fn6C
	 B2MIBZYIZQ4KBs0GmCF3dvoItH0Dt1339ESTuSBzoWXKRjzHA4kxAg6H9gVa5IKnMZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797925802;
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
	bh=S/EMxzOcN0FsMmPNCaZ684OOtTzv8yIiVPM8Cx9bRUQ=;
	b=s7Xwin/Mc2SK6KR3WyhEVS6gg2EnUPXTe4gB/6SJIJHYQLdlIRCUtr7DwqC/Tx1w2FdQ
	 ehZj+azvNs/D/WYfgo02YlDhgCB3E27ETmHGw09ub/7RJsP/8FKaZjFV/AsccOyOeOgbW
	 WLMOu7arHQGjupikOXOHNBYxgPwy9jQK6JlV5gLNE/BmAoisBS/LxSrCQt1/0OmhhVRSw
	 x176JEK3ErPZqhTqXyLgfSPWgpyhDJr60R/2vXQHyb9qTJp0ZTiwxH4eRD+cH8M8zUm8+
	 zBYmKhci5B7J9dwUeaeZWOkxqCYtitEDB7bnwu/z+QwF5QPRKNR5UOwnytSxxKHmkgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797925802;
	bh=S/EMxzOcN0FsMmPNCaZ684OOtTzv8yIiVPM8Cx9bRUQ=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=fNR9kxgBd0frivSCtIqs3WwCDnEFN7UUAR2NQMEIG+JihiQOgO/NzQdym4MxEmAe8
	 56k+Voo/+98mnkDxli1QPk0i2dWu3pvKENQwnCTxaaHWKTHYhIoolRkcPW/x4w+xwh
	 0ZRDlL0oIwouOOZKi/5mxMBVnmJdrHIhlLUgBsQmTYofHL5DbledQH20sBjoK/9nAJ
	 D8tUSo+LLSZ1S6ir0MnWJXGxYwVJ/wEaQ3rsQEB+5OLU5Kjj//WR+tztJmINWazgJf
	 kAZWHuvrnrkOcqKFjQ8RT8i51Dp+0Iew7qai1aggc0IlulHzoNXZPAExhngoRpW+iJ
	 F0QK9nsoWAAzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E67C580DAC;
	Tue, 22 Dec 2026 07:50:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B7DB2F5
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:50:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 70B33401DB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:50:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m5j910nvdBXk for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 07:49:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3A89C40120
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4420:2::71f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4420:2::71f;
 helo=chn02-sh0-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn
 (mail-sh0chn02on2071f.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4420:2::71f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3A89C40120
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 07:49:55 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:7::15) by SH0PR01MB0890.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:7::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 07:49:44 +0000
Received: from SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 ([fe80::eac9:df05:28dc:7578]) by
 SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn ([fe80::eac9:df05:28dc:7578%7])
 with mapi id 15.21.0731.010; Tue, 22 Dec 2026 07:49:44 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, charles.perry@microchip.com, leo.liang@sifive.com,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/2] firmware: rpmi: Support RPMI in SPL
Date: Tue, 22 Dec 2026 15:49:26 +0800
Message-ID: <20261222074929.485294-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0010.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::19) To SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:7::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SH0PR01MB0540:EE_|SH0PR01MB0890:EE_
X-MS-Office365-Filtering-Correlation-Id: 52ac5d38-56f3-4149-4107-08df600024bb
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|52116014|23010399003|366016|1800799024|261102123227099003|261021123027099003|261021121427099003|10067099003|261009223027099003|56012099006|18002099003|38350700014;
X-Microsoft-Antispam-Message-Info: TsNhg/Nq2T8xfNRbmePkGgC7WVXaFRT0mp+5daYSFRLLCssv0I/DCLEevj45ENTbSuGoVVEP664S9RL983mrMETeN7xf03xHYHQYhiMvKgM0owfq7cVb28bcRJb/YSXwWqJJyu+cev3a5jLaKGNV0Ci6Fm2JVHBUgqftnyS/wMtIjiW/yAkfX7E9Ngp5C8Ul9M2IBXAh1Miumw+bzMzDIjOWQItdWxdHbZpB/61UfMOHVhQYAyMlGwrzGBSs8oF0TXnasYgE195dXsLCyEETeVCjugTzZfQnY8x1ReLoI9U2dqU2pUMF/mI9MQNhEuoMO5LxKToW3NrY8+Kvvsjna2iyS4xc3Lh62A6ZlsAlQ608rKPUF8mNvLfPGVyJEvedUbB1M7r8fmTqSyrs4N6PHhc5V2fD3U1Yk0X1qShK6O7Q13mwM/nrK0cyUz0Gd2cTGEYEbYx6YmDRKw33ucLvgZRZdxmoiGJq6cMhN9U0zIWPTLxsAX6obRpNFSXF6vR53vXgA7L3uVZTpat9Q8JSDZ3Qfdjlt/u4egoFIfUdF9dmGrpdlX1KqOE1wdYGVyMr
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(52116014)(23010399003)(366016)(1800799024)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003)(261009223027099003)(56012099006)(18002099003)(38350700014);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?23mY3AuqHbJOT9+LnJVOMZrkdI5ughnbqPIw9MUNQDk12HEbGlpgH4WTr6GL?=
 =?us-ascii?Q?wQquCi/NpLCNBxrPC+D/Xtlv4Aj29kzmCnTPR1a3cJp0Z73ORfRiuYUnuNXy?=
 =?us-ascii?Q?kvBftOLPBZZKnaz7frxtuNlgqHMCJCfeyFHn9b/UXkAPiXcSQgAOMr+IyXiD?=
 =?us-ascii?Q?LkdhbkY8bKSrwek+ZOmlQKd3Niqjnyblhdt3YUmZer7JviUvCjy86bFaUATn?=
 =?us-ascii?Q?Fxw8aptX7R9hMgjoPXZGrUEQanTienmiKDY8zTuT39HMWiCSi9hdSy9cY/MK?=
 =?us-ascii?Q?DbHIJw2qY9CmD5QaljoP4q8H+LXE2Q0xXLLWcx20ALnLVuVZn6qB2ykpFXBI?=
 =?us-ascii?Q?yqY0OPVq3s7hC9k48dZOB7S9/4gPsEJNWjbyLNBdCu/OacFwqhFTkBwtgHin?=
 =?us-ascii?Q?4RYqsmmDxkFTzpvtg1ikMZAbE1+3k753+Bk+V11sEpcnfKMrQk9nODkfLpm+?=
 =?us-ascii?Q?TQtqGqP5rPdTeYS/wLYsQxnMWGFhvOr0n/Vw+YEbXHiVVYUHrZUAMmwcyKnm?=
 =?us-ascii?Q?dl3M/oTadtkhlEfqgUFPenazwUo6LSWMVRns89l3L8Qx/e6VYO/vQWTwzc+u?=
 =?us-ascii?Q?+vNOwp8edY6bw8g66hU7Wi4Vnd+RrBNloXfDe5D+0BfWocLEAdOYggYPqxLi?=
 =?us-ascii?Q?HnmIKrnzgkuF3/fuNHLwwx90Y3jQbo8VtadCMcePZkAzRtfHdxDY6sv0nuxA?=
 =?us-ascii?Q?kYDJwhnP24Fwp2UQbSpwON1+z1DoaFeOhN7dwNOjONDvIU+VNFJtxiQfx6xQ?=
 =?us-ascii?Q?EgMbX4cOmOe0tQvj+A9kRBiG4L46L0k/fyF0GWDUN8xFW4hD1vkijDgAXO4q?=
 =?us-ascii?Q?hmOa6ywL5LLxjcsGl8d9N1cSIudjCNCTXbtQgLGq36+jZvbAxT9U3qRX+4ex?=
 =?us-ascii?Q?F92JfMt1mCSRwDAJEB6UYLlxpgKU/mK5EP3hPhiWeqkUa3DaXZ7TCffWsDnL?=
 =?us-ascii?Q?7gyKfyCPa1ZsXVqVRvB6ssA32PapMSUZNiqmwyfeWQwkSB/bgwJSiD9Z+jdZ?=
 =?us-ascii?Q?2TQKNff3S/AgiuPi2ASgyb/3r/ppWPV4zFZVt0knRq9nJcLdzLYXHK9wpHhd?=
 =?us-ascii?Q?Vl7Rp4wY2a8mPqtCzI+rXPpAf8xcaovmv5OSPZo9dBibzri2ObRylGTyr0+G?=
 =?us-ascii?Q?SXstaEZEYmsS0M8VTDT3OqwrWcEICGbcEiVCdCZ5lehi/+4luUrrVDZ7GiRQ?=
 =?us-ascii?Q?Nis6xC5MxNi3cVicPeSrGtddH9yzl3K7akXycjFvFF+vjwdJsTaYP7g2EY0g?=
 =?us-ascii?Q?yhSkTlKNYpdMp8JbAmgirChsAxpNoDj6tUydI41G6MmyjQl3HQEzspXFCnLv?=
 =?us-ascii?Q?XQSZxxIKpJ6IaFxrYuVr8q4t84xkbcKMGFQQ86Rj3VJK4yAhxLufAO4Tvtmy?=
 =?us-ascii?Q?5UCI75T7rrFTru66nGntjeImsIRCg/G/Legh2OvTkH8ztvYyELGjFy6aNtl0?=
 =?us-ascii?Q?2R2AtVnEXjxNbIzJGN9wozmnSB8pbXa6NYVqbs11RnEK0JP1w2r163RGtWZm?=
 =?us-ascii?Q?QnAVUAKeZyjjIJV4QT388IrtsYVad2m2s7GIljDHZiCTUlKG1NeZHGJyzT7y?=
 =?us-ascii?Q?9FjhbLdJQY/6zTGO6UtkX6Dj+QuM4ZrbM0vs8TixhdTbVZIftUvzG6vrIAwe?=
 =?us-ascii?Q?hjaeOWEP6/d7wCYb0qmsQgyYDj1prcHV90S5N26fIvOOH/pSLpf1DNTpfDSl?=
 =?us-ascii?Q?a5Zg4HaQyWBbeUUKmkTfMb50XGOjQCaTrLhJaWrnj6g+QrE/twgyFBfwGIaA?=
 =?us-ascii?Q?EnsoxsxlRci3T7jMBjUtDHQo/azl46U=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52ac5d38-56f3-4149-4107-08df600024bb
X-MS-Exchange-CrossTenant-AuthSource: SH0PR01MB0540.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 07:49:44.5144 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2XyHTVkIOpeYJFeKm9SwMTU3xbx6Zo4RkujLorMbgQlFB5nvcQUhNAGV9oGhQKKrUt+H/MYLSIoQ4cOmKi7uQz8ac85PTTuETnD8pf7BY2g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SH0PR01MB0890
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

SPL runs before the SBI implementation, so it can only reach the
platform microcontroller over shared memory. Today that transport is
enabled for all boot phases at once, and it gives up on a response after
20 ms.

Joshua Yeong (2):
  firmware: rpmi: Allow RPMI in SPL
  firmware: rpmi: Make the response timeout configurable

 drivers/firmware/Makefile          |  2 +-
 drivers/firmware/rpmi/Kconfig      | 26 ++++++++++++++++++++++++++
 drivers/firmware/rpmi/Makefile     |  2 +-
 drivers/firmware/rpmi/rpmi-shmem.c |  2 +-
 4 files changed, 29 insertions(+), 3 deletions(-)

-- 
2.43.0

