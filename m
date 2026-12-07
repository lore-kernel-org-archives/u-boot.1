Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78250606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aSsbmLJQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1E9AD40756;
	Mon,  7 Dec 2026 13:15:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FHPNc0h-zVrj; Mon,  7 Dec 2026 13:15:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E60A40707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649332;
	b=VcjuCWdjTcN4YHtyzvR0vNAz+qmtPl2xndP5pAHrDXc562WgFn6xHR++vZ7JjvPRNi/n
	 l1kZy4c+j/z/8/4qHw8Pl9Y1Geir4cbNoKeaK6ZMnbC9Qgv7Luga13mxy9gL4rGcHuvYd
	 ijRR1D6vMzmHLIgf8xvwN+zPMw/5n1J3D2gEuwan9+NkrZs3cxZjSG84sGDpv/qkncvF5
	 gIaUDi0A1cjJoKonM9q6mHjATFsHTg1jf0LQ11rLjrqSNMFY67Eki2OD3pIsPGL5Z8mEa
	 SsjeZiuj9EhwG8djKVdPQozja5OzQzVR/nL70YM5xKsp3m1yETTxd5/8MtYjqm7/opg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649332;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qk5Ok0XUYTtqGj5uBDW5bFIl/fGNaW2X00jMrckhaKk=;
	b=HKkiOAGgSYnyoGkhOX3hxNZNci9C5eB/S3YwxPzGE3CsKB1z7oJAvBZttRvYx5RSQl3v
	 p1CBRi4jdxALbVofmQzwm9yiUyseHsNK+wa83x7Wh7mWHq9w47D+dKLQkhETB1KGmPySa
	 WErZutB7zNjDn9mPnX6VJWdVfsFVHvI95xMeSN1I2TsdNDKps3hE+iOKEQjk+mnkJCJnH
	 edkxQHN6DRvexOp/aTpo4VuRoo+2bTBR9YvVJXtV3D7h3GfJEU421TzqAMySDo/ph5dj0
	 ENaIpE8Go6WU2pCOtFKPRpVUZ8E5CNz2yOL8mnZbfS4MZQELly30xPNK3baTLxrQpyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=starfivetech.com;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649332;
	bh=qk5Ok0XUYTtqGj5uBDW5bFIl/fGNaW2X00jMrckhaKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aSsbmLJQ052KoNeOTLbvpQ7gGou7kYu2Rr5W3t1xP8IJSF07Ui4H/zoQWS9oXKJ0D
	 +GJsuVUWEap+Hj181JlmYs4UwQQDgo8vcDE3zWBw3WPkQ3vviH9g/9YbgNaZKjBKsm
	 kfadk55ruXoMi8as8wHtZ3F8woLvZt1e2cUSCS/amWqt/aTr+A3aQpQPbBxOTCDxqn
	 oDDpPuDTDJiMXQh5xko5NQnSvXJcdKbP+4hMZD+LSGvglOSjNMc58lPVPSKgaqOCnu
	 oLDhKfj3d9XiKOMMKxG1zpFJUQLu6jUzX0rtAHhijRCmcyv/8N228Ie5kR8WaIT1dn
	 CVqWMIur4FlhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E60A40707;
	Mon,  7 Dec 2026 13:15:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A9EBA2FF
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:09:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C24D4056B
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:09:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aV1a7YgaEijM for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 08:09:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 53F744055F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::703"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::703;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20703.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::703])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 53F744055F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 08:09:49 +0000 (UTC)
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0728.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:18::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Mon, 7 Dec
 2026 07:55:06 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%7])
 with mapi id 15.21.0639.017; Mon, 7 Dec 2026 07:55:06 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: u-boot@lists.u-boot-project.org
Cc: trini@konsulko.com, gsmecher@t0.technology,
 Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 1/2] xyz-modem: Ask for the data blocks after the YMODEM header
Date: Mon,  7 Dec 2026 15:54:44 +0800
Message-ID: <20261207075445.2033253-2-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207075445.2033253-1-joshua.yeong@starfivetech.com>
References: <20261207075445.2033253-1-joshua.yeong@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: NT0PR01CA0021.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::9) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0728:EE_
X-MS-Office365-Filtering-Correlation-Id: 44b0a687-6c6b-4b0d-fbe7-08df5437686d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|52116014|18002099003|22082099003|38350700014|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|56012099006|261102123227099003|10067099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: yuoTT9OXyub7tY6/FbLpNXB45BN+KzMv5VlWgn7epBNaSQ3JCPAlRgEtnm2g/KyrVp7VVItLJveeTX5k6JXZ8GjjEmLFctjWJvJ+cmV2xh/dJl2zjq41PGJE+HhzK879fk1Wj4BTihw5KEqAVs710ZSCbb4OI0ZWK7SwLy+VcRdNxESo8aObuhWCXiP5OadvhIxQZlZtZ87TUEwAg2os6MK+2HmaT+EPshvTUxn9FzUASrMiVIcs36j0vTZTO/Axh9m8Tk3dtM/Y1Hy84FUqYWCZrxrI9pCcUlboe9UX8jfaUnlBCvAHb1Qi5VnAV7WQjxsQzwXjhy2ciWFg8GZxaC/wNZ+gsf929rz+X/MrVT1jlDEU4j7wAJxjIdgZE7ivfuEQFQDaLWSdmb9Qo/5Pv/PUJRj9qEZ8T07Ncr6pIlMnC6vyH0gVOFI+ACLBn2rp/xe7uPOXFk54kDxtMHFbeKzfo9h5I8wtUekF1acThRFufeZL6nxfW6ZRdUbaqeE0pgMCACLyFR4FeDFr78R0lvEegZr3PQcjYt1pWWDNAs6/g6geQHnC7rd4FqyR1VRi
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(52116014)(18002099003)(22082099003)(38350700014)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(56012099006)(261102123227099003)(10067099003)(261009223027099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?zzdRZ+fv/5IFnrtwBjFptB0TthmGsaTfYBcsEjpbNuDNAiqHRUzK+ILTHYwp?=
 =?us-ascii?Q?MVof971CYWhsyhdtQeO9wmSnvrjQTz2HOWO15QFrtXBY0EiZoplASQPSORmV?=
 =?us-ascii?Q?R7ScE3a/73iZy82cnViJrU4nfk1jOPqfGq7wVBZegHQQidczsUanZWMoPfQj?=
 =?us-ascii?Q?TSkjnoB5cTzUeaOl+Gqrd1fW5WjcT4ZIHRr5oT2cQr+sPsmbgJszHAXAiXhh?=
 =?us-ascii?Q?BrtOOU6cQTyckmGIVKAJQAZtQgJ42Nh3QaCj79TLfPgIGBI16/jPEkAPgcWZ?=
 =?us-ascii?Q?6Z1SpQQ55kUZ/DSvo0XJ7u9XK56qoHHjcd9RF+bx5C17wrP3c+P6KDdVd/i2?=
 =?us-ascii?Q?zHHavUIoFkhkVsoxz27sTZ7KtA6rHX0jOIeyNG2s6/lBkPebjjJLYGhThiDF?=
 =?us-ascii?Q?AZgvKKa4a+4kLyasp/auaH5L8ev17Wf5RU9NurBELJv+JYiFAsSE6rgJArA2?=
 =?us-ascii?Q?ygdq9bawns7f3a5nHCJDGffSBjqraukv+5151xyrIp7i/9p66hq9sv9KExAC?=
 =?us-ascii?Q?/Y9arneu1riIEstuAXPOgX/N4+Zez0CtKyaS4rIlEFh8GcdP1DOvfuysM2o6?=
 =?us-ascii?Q?dvbCJuxJWw/SXFWcNyrDC1CnB9Po8e3MmlwQksBmMAkBdBcGsnCg5K3TC4rW?=
 =?us-ascii?Q?75rCv/lhmrNJSpSkjZyj4kggNmAWlAwkMdbttzYyXT0B8Q7v08VkJJJyyQHN?=
 =?us-ascii?Q?PFpSGdioXKUbs5WTGIkPCS9XfvIjsMUkWAh9ELQHVCQ/pQSGtg3aQ34m26fn?=
 =?us-ascii?Q?kraHTAdXr+yMXWjwPlYVnFlHQXvVqSB1yZ9qlciaqXVL+jUo5DZW0qzz9pfn?=
 =?us-ascii?Q?ktl2yRIT45MSy08IlQh6jYmKeAs3pteeh1UUM1tKIJRii8Qx3oCZvXe3Xdz7?=
 =?us-ascii?Q?vnfMEUYt/L81VaOyF9cPP5YzehtEzTocrQ+gAZFJ4Fm3/iEst2JpmyrTwzH/?=
 =?us-ascii?Q?2uh8QzIS7yICRM1duAtC+2PJq1m5apZsnVJtO1thiYGndabcGMqVNmYHA+9w?=
 =?us-ascii?Q?qP8jehLtaKiiuvmIhrEBzflKtlMieRlcbx3ICS/WJHb3bCVG37irMCwiAMOY?=
 =?us-ascii?Q?hcpf1hr2KIiqC8Rw2FE+/IvA2B5RgXftr6m8M4TA9xbqJa9Y7yaD5HXq355q?=
 =?us-ascii?Q?hjrl7YFgFLcoMt3Rwk8azgw4x9u+iDW0wPWM0mBVYEmfkTmXsB49INi/in/M?=
 =?us-ascii?Q?NMmjz1LkpGZseDTIcELK6m5Nx8LlaI94nsDLTYcFd7NfptY8vmAyVXsT/2dY?=
 =?us-ascii?Q?u8F1HdiEFMZvKtoa6Vg7YrqVZBZmzi+kS9IXSOS3cl4UIw7NEdAd4FIS4A5R?=
 =?us-ascii?Q?0dsgmsaa4WInBvvruYZVeT298j1bjebDd5hP5Vc96+FY1iOnrH1pdLsKAV5D?=
 =?us-ascii?Q?XyK46ojMkatr/M6e/3fw5JJoXHB/RKognYdmafVeB/PC8uxZnlU3j4Ri4XZM?=
 =?us-ascii?Q?HsBqZhECLlcbS4047bVdeYadC+MmxEXk0EQquoqp8MW1Vgp5//OztAiOKXp+?=
 =?us-ascii?Q?bL9mZYpL5i0hiKMvYmK0BId5Z0LYUlLFExbiNOqzpjZBAm6VbX+Zw8sFXHH+?=
 =?us-ascii?Q?/ClBNhMQNK2loexAWtyhv06V8SLsQwB3+fqreRn2n7FpBamGdfQTZHHm36tg?=
 =?us-ascii?Q?wpYEZVN+TJaVblGkiTUmVbaNIHYgoibo8qDL4lPfVlmB+/jrCCBmpKflzj3J?=
 =?us-ascii?Q?04jEGfqzeLPHM41+uG+QnVQ+yBRDf0EyRMF7QhhS+VlTTibzjHdLyX5o64Hj?=
 =?us-ascii?Q?GXk2ShM+YfCSUtMjFwvYg6uo88YaKwg=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 44b0a687-6c6b-4b0d-fbe7-08df5437686d
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:55:06.3431 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jXQrbVsQU9impb8WMz7OK1S7/j/RqrImXeVXtDBjn2DelVa+dVsbCdEuvK2mEtE2ZhCqGQJD3uC9bxNfY0h0VE7/S5Me/HxoXVcDYIu+Q/M=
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In YMODEM the receiver acknowledges the header block and then polls
again, with 'C' (or NAK in checksum mode), for the first data block:

  receiver: C           sender: header block
  receiver: ACK, C      sender: data block 1 ...

Senders such as lrzsz's sb wait for that second poll before they send
any data. xyzModem acknowledges the header but never sends it, so both
ends wait: the header search times out after xyzModem_CHAR_TIMEOUT,
xyzModem_flush() waits for another xyzModem_CHAR_TIMEOUT, 250 ms pass,
and only then does xyzModem_stream_read() poll, from its retry path.
That is 4.25 s of every such transfer with the default 2 s timeout, for
SPL and loady alike.

Send the poll right after the deferred ACK of the header, so that it is
paced by the caller in the same way as the ACK. X-modem has no header
block and is unaffected.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 common/xyzModem.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/common/xyzModem.c b/common/xyzModem.c
index f10da6f20d8..c4232d5bcff 100644
--- a/common/xyzModem.c
+++ b/common/xyzModem.c
@@ -53,7 +53,7 @@ static struct
   unsigned char next_blk;	/* Expected block */
   int len, mode, total_retries;
   int total_SOH, total_STX, total_CAN;
-  bool crc_mode, at_eof, tx_ack;
+  bool crc_mode, at_eof, tx_ack, tx_poll;
   bool first_xmodem_packet;
   ulong initial_time, timeout;
   unsigned long file_length, read_length;
@@ -271,6 +271,12 @@ xyzModem_get_hdr (void)
       CYGACC_COMM_IF_PUTC (*xyz.__chan, ACK);
       xyz.tx_ack = false;
     }
+  if (xyz.tx_poll)
+    {
+      /* Ask for the data; Y-modem senders wait for this after the header */
+      CYGACC_COMM_IF_PUTC (*xyz.__chan, (xyz.crc_mode ? 'C' : NAK));
+      xyz.tx_poll = false;
+    }
   while (!hdr_found)
     {
       res = CYGACC_COMM_IF_GETC_TIMEOUT (*xyz.__chan, &c);
@@ -452,6 +458,7 @@ xyzModem_stream_open (connection_info_t * info, int *err)
   xyz.crc_mode = true;
   xyz.at_eof = false;
   xyz.tx_ack = false;
+  xyz.tx_poll = false;
   xyz.mode = info->mode;
   xyz.total_retries = 0;
   xyz.total_SOH = 0;
@@ -493,6 +500,7 @@ xyzModem_stream_open (connection_info_t * info, int *err)
 	      parse_num ((char *) xyz.bufp, &xyz.file_length, NULL, " ");
 	      /* The rest of the file name data block quietly discarded */
 	      xyz.tx_ack = true;
+	      xyz.tx_poll = true;
 	    }
 	  xyz.next_blk = 1;
 	  xyz.len = 0;
-- 
2.43.0

