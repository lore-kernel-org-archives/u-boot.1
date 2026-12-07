Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD54B606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NqCGcdHG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8693F40753;
	Mon,  7 Dec 2026 13:15:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IOSUMzi4T-dv; Mon,  7 Dec 2026 13:15:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C0BB8405D8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649331;
	b=AMOIKmrKd8pMHo3U8SKubpr5l0G0TCKO+gDf5aVOza8gyT2CeaMuuL4BYheI2tqNIpg6
	 J2yrCyYRtYBVXw6716H9mPPxz4/+IrqOEa3Um0oh0ACHu1n7Ra1SXZ/CLsT7hCSMCgKNu
	 JQtsMj6UlvH6N/VAKt5x1rlt+vg/7Ns9nBlygM8hmD4PoHR3ekoZhOVtpFNvjKeSYWKVR
	 fWmrYwa4jbU7FJ/cOYkJcN1QnBZFTbuOYYie2ksqEJaB+MrgRKwdgKvyZhjywsFs87h+f
	 DkP8iJTPQPLbaBNKHMi2tDVwOj6nFUrucukkCui+mZt/qpMCEWX0GMY4YHBcFbxIrlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PCA9NZ4dYVc70RBaex76BJXA9J4oIbDB+1NF4dUlTV0=;
	b=TugEVl0Opqg+Qqmq90LWvLml/KwRV25U2rDYe9kfKxZDh0nu+MMVKqhqkAsx6MGeydDQ
	 SK7QPB+r/8bmARJSp7I7pqqg/GwJcy0ASYk+zU+q9VnR1fIYcTxN1m4nfc6AtVHaBYQ8g
	 7/s+5xpod/p51cWymTNlrQ3SiKzgNZQFQzJlyGALVJ6jN1RhsSIgrm9pG72/8kAXX+Y3Z
	 LgtofJTsIg44aewdYX8j20NmgwpBPxcegQqTYWyCtb8qOyjT43a0j6K+N2AREm6RVrSHq
	 jVJe7w0CNA/5urO1mKp94lu2OC3Wc6UzCJKPaj6G5lfhmxERuUcl0Q+ugvq7MLZZJ9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649330;
	bh=PCA9NZ4dYVc70RBaex76BJXA9J4oIbDB+1NF4dUlTV0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NqCGcdHGl18rzbMfQmUoLpGsTZdJ/5LhmWRWVHdMcb+PeRX/MwBwoBonGXVCeftvo
	 j3EGXqg90esS8s3wt794tcIc1rczt0yN3Y3z9jDHVOlDjeFV82TDLzcB7yB2rwsmdm
	 TpdCjXEh9yMOd7TSRdvahwWmbyl0p0rML/xE1s2ToIOywjdMoiQYhUbxvao3I5e7BQ
	 R6CqLltZb3HnipLZqynshhCMD/+AXFm+JvRvvYGsLi/CrllsGvWEIcx0MQ653McBxo
	 AX2ozO11LMBKxmJIHuP6cF4rEwvrxPL3Tp43t06HO7uJzTHWFnWHZxuOCM2XbCxsAu
	 U699x/ULZSZuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C0BB8405D8;
	Mon,  7 Dec 2026 13:15:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 56110B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:09:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2CD75404F2
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:09:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FoaDtsdAevGi for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 08:09:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EB103404C8
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::701"
X-Greylist: delayed 851 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 07 Dec 2026 08:09:27 UTC
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::701;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20701.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::701])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EB103404C8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:09:27 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0728.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Mon, 7 Dec
 2026 07:55:04 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%7])
 with mapi id 15.21.0639.017; Mon, 7 Dec 2026 07:55:03 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, gsmecher@t0.technology,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 0/2] xyz-modem: Remove two waits from the YMODEM handshake
Date: Mon,  7 Dec 2026 15:54:43 +0800
Message-ID: <20261207075445.2033253-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::9) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0728:EE_
X-MS-Office365-Filtering-Correlation-Id: f1461d4d-16ee-48e6-0806-08df543766e1
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|52116014|18002099003|38350700014|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: mik1d/WmQUheSVNIoftT9EQr7Jyy7S1DxUkaIv/ez8akkWMw3VqwA+sYTWclThZyGngGu/sh/DQS0/cN35kWCzrqiP+EvXWvnxnNHUqS7KaDMg0Es3scguu8iL+fm3PkMJDVpOrvvDP9q0Dh22RcQnt1nUOpKuiJ8ihrIRim3LOfLivcJFx4/oJt58wFbctlopXkhDD6597vrJWFdraQtzH3mdabNdt31F9ZDZh5r+JsVLy/0el0302w/fkaCRsNwmmCH68l27qqLr6Mfp9lSOZOcmUnvlj7mJB6r3+xkHSU6s7lFjZCqZ4rfpQV5N94EFtX+iOP9/USf8ztNAWx3TkAogxzDLbC4TNXNWWaDUcswsaDnlL+5C9YFqiQ+W37noyR5nkLUqJckUIJ4tpAm6dOoQGFOuyauwTHcUev+6OelR+6QdvbtNjGNBb28c4SgjEPZfWIv5Vt3U3tiRHR+QxwYDqd94amiY2OgNMj6zwyV34B90npDcNab9TvCgr1+SaiHahOQfp27LUCDpDEZ+JTm3+D/aJhCt108Ml/k/QLjgCcfSibO1HNQ0xwlOSH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(18002099003)(38350700014)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(56012099006)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yWYwACBDKHc6iqNy26y4p9xHXrZRyXnH4U8Ig94Bevq2ug8/XhxfeAU2HFcd?=
 =?us-ascii?Q?m/vALCYWBPMYns8BcLX57/7fVw1BP2q1ixjg7rSayv85QBydgRo63xnnwp+n?=
 =?us-ascii?Q?c28yo3zvLnkk+BHOXuZfzZCR+u+Payb65NGcd/WxUsUEuAxI8G1lsawzHF05?=
 =?us-ascii?Q?AdgKCAlNgs94TBMJQ3rLn38hjjhyrkGsIgLjKGMozwZwKzIUcUoWZFmjDJoq?=
 =?us-ascii?Q?j80+n2TQ5RtzHF3JLCy5zNosJbCNjZh2+22kPn3ApKfRlpS29OQOPmNyxKtB?=
 =?us-ascii?Q?KmkLc7taCEyTXaxMVwI4aIcXNYqELTAb3CUMippBmN2uyP8bOkyIXUxo05J2?=
 =?us-ascii?Q?389iGVYmAih4PW0SA7R3S1/VhtgvMuikoWre0Tjp/b0GDde8tbNCSrXQnR+9?=
 =?us-ascii?Q?WoROZOMoIQnpeNekbqEdvADsEJembZJQcccHO1atF2orx3r13GMiejHz0LEa?=
 =?us-ascii?Q?69h4Fn3XLYuVbn9+t4BbZWI45G7E4aBFkrFxOGA6MMZByLlmBvd5EpcAadEF?=
 =?us-ascii?Q?05kORTbZEpJt50na6XLs+HZcre6VsC9xQ0ne7dzpnVWK+5ExKFJeYJgvVq89?=
 =?us-ascii?Q?rqAmYuJGIcG94QGB20V4KRUd+hPKgpIrn/StH8b3QE4JnzEsw8iF0SQPW4UJ?=
 =?us-ascii?Q?YWg/WNiN5KnDAQ0Tp7pqfrqoCJC8cK8FVi8plN3z+UovMIE6Vz23kruWsuXC?=
 =?us-ascii?Q?HX9jh9dJg19lEMWfK1B8i62EmasJYe8RLsdt/CCAbiARSDjyk+5h6RAVw+s9?=
 =?us-ascii?Q?ERg11sCbpCLPu8nIz1MfBu0it36c+89zmyHQmhk4VfWGD5P3EhHAaUUVKoeY?=
 =?us-ascii?Q?w+bE+4ZUgBSKYIczRUTNQFog9NPphkldN/9+k3I4E7OaJ2FipiRWJONbTes/?=
 =?us-ascii?Q?NcyiqmuwC8fxvyfSii6my5iJhdJ265q1Lp44Pjpte+pZkGxtxFcSSDp++Bb9?=
 =?us-ascii?Q?Vy4pWyAzLU1IRg4QZG3xtCvdKvByevNbj0RFn54MYhfu5O5sFBW1JVRDScEs?=
 =?us-ascii?Q?FtT/OxYWpoJ5PMCfz7r02XBhTWtBLxgG4DfXVR6CCEHURn2DsBTXk6VMvvaH?=
 =?us-ascii?Q?FV9G2pUqaMTAJj0XdyDhhwcwga4L2CGGLLJNA2tDRJzjBuYyQEhhnPicA7RL?=
 =?us-ascii?Q?3gtbaHEsTEPP9Er7QaypaoDLPx0Q0TUCiOhLIa3lhDqE7OxcOX1oYaEFbaIO?=
 =?us-ascii?Q?KYhzn6TfFiz6ziM/mJv2cZK108KTEiUK+yuhHTT3tpRgq1dZ1HbaWV7JZEXK?=
 =?us-ascii?Q?MfE6a6AaYBQqpaMYAPBiN8XbLLFG+eRHUs33F4Ke8nVEMP33OtAoUAkuboB1?=
 =?us-ascii?Q?fpxdyFo20ZCI2n40vunxBzqfVBBFTKFIK7xCHidI+OF8QBuaH4EFO7n5sWcl?=
 =?us-ascii?Q?07H79D2AjFvnhXPBVBqrRy1UsRFd9KjGrZHg/MV4R/MzqPtKzguhIlhgGEZQ?=
 =?us-ascii?Q?1jJacCx5RNdKnQvEV2/VMLT3xvfnYi3TQ7Y94LuJ8VgOvYqsVrHWr6E2Z0C0?=
 =?us-ascii?Q?gwbk+92CWjgIPmZFleUsiBytmVkoNINfqMhrlPMZKOmRrvGHCKwfcIh/Z5g8?=
 =?us-ascii?Q?pN36+ZLw0mwobM9TdOtWzbEo95r44IPDeVOWfs5Ogw4EpfL3qUieq4T2AdRq?=
 =?us-ascii?Q?Zg2BlM1f5CIIpx+d6L8CowF3x+KBIeYywixXDuXcDxkJrOMfn+0gdI8g5eY8?=
 =?us-ascii?Q?DlrQSr0f/CoLf2R/rAqfcytsPIKlhm1EYNUvp5HOqw0SByWHOrmvQXUWS9iI?=
 =?us-ascii?Q?XO6lIG47ZEhXRNaSn7TDb9LPTs/qq4w=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1461d4d-16ee-48e6-0806-08df543766e1
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:55:03.7665 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i4BGpfGuOrIsAxwBcbsiGiO9v5CFLYQDX/rvdmOsQ8NpqUpoT0dXWti2f5PcGw5I1kmzXFulFecjKhQKYVLBa0smfS3Dz0DAu3/PiAWf3JE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0728
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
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

A YMODEM transfer into U-Boot spends several seconds of its handshake
with neither end sending anything, each wait lasting one
xyzModem_CHAR_TIMEOUT (2 s by default):

- After acknowledging the header block, the receiver never sends the
  second 'C' that asks for the data. Senders wait for it, so both ends
  sit until the receiver times out and polls from its retry path.
  Patch 1 sends the poll right after the header ACK, as the YMODEM
  reference and lrzsz's rb do.

- Every header timeout is followed by xyzModem_flush(), which waits for
  another full timeout on a line that has just been idle. Patch 2 drops
  that flush, so each poll retry is one timeout shorter.

No timeout or delay value changes, and X-modem is unaffected.

Loading U-Boot proper through SPL YMODEM at 115200 baud, the handshake
goes from 9.4 s to 4.1 s; the rest is down to our sender, which waits
for the receiver's second poll before it starts. Also tested with loady
in U-Boot proper.

Joshua Yeong (2):
  xyz-modem: Ask for the data blocks after the YMODEM header
  xyz-modem: Do not wait for an idle line after a header timeout

 common/xyzModem.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

--
2.43.0
