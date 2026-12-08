Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52050606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 04:36:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UsX+T/KJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y1OiMXtr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2769660A87;
	Tue,  8 Dec 2026 04:36:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rVC2O1pFw0Cp; Tue,  8 Dec 2026 04:36:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6843060A81
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796704563;
	b=LbZrcbAo9oMDx19A6xCXCEWqpnMwJHRHlnHEJROZxVaDXeByr94PF1fgBcSc8IwjmMD4
	 QNKDmWt/f7o+0ifIvtdbwsHR6dOdYVz57RgrI/Y2f86epjyZRIXVkIhNyhGsLQZ3puMA3
	 +bvD+cZ07eeMnBVZxGPE2KCjgdJwGjuUnXQyccArVE94EB7PrV1f0N/h4ealQJl0UJq02
	 5Bssy6fiGDpT7TsnNNjc9iTRN6mTkVAPr67N+UWoomE1B9Zg8r67DU1EXi327mbA8k5ue
	 KPKHXEsceVfOGLEBSxZ80PR7vbNcSyXkPnfZc2bCMafK22ntAAi7B6BJVNslhRbQFMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796704563;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hiVwV2eooaCxsIuTo9rSJXxrTHuo0RoDWB4UWqE6Y2U=;
	b=kX7mSCuasMdPwsdlLxI0otUYyBFQhxAObHZU3c/OQdu445YT4Rvn7/0ug6N0E+n2JRgK
	 esW9kR1q/I4IHvgzDsJUzJbwFN3Lauv6Mf2WJmpg+kV6N7bHOBUHgr9Yhysy2efftcV5u
	 69NXpScD0nTY6+PF8owXIXnUZwLZxxoMneS9+zkYtfwBsTtLnrbuSsn9XjOZ+mlu4IPq8
	 J44Fgcqs0HuIubGVw1SDfCFKNt3kMweD2G+qbLOIll+sYMyLHaz312QgaS3xgPsSH4C6b
	 SsdIRWSSGXaw2ZWGyoNO4DU4/X9X7lK9bL434vW3Ri8f3T7URpvW33UDGcfX4sjtFMw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796704563;
	bh=hiVwV2eooaCxsIuTo9rSJXxrTHuo0RoDWB4UWqE6Y2U=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UsX+T/KJ3PHU/mf3EyiNwrgeKMj9KzrVkJ8Woy29JMZYKQiOI+sQoJ8bM/YX+s8+X
	 VdZmDBIn85lnUUF5Xp1eOHzMdgxfp0jvSeA8ar2FHpsVeqMIi7uMILVP8llLRr3Ndn
	 suoW/3cFJDaPByl1xDbXhwvT9bj9gosyUJmYb2EWiuhjzSN6GXxtDBNFjmgj1ryDO4
	 7fxSDdBPgcqjw38hwV5MbnDXmJy3bVE5Tkqok6mylV8GWBSS3Y0CdH80HqbFCCXHBc
	 Ba+7Nbs8kUsHDb4vywIDdfDl02f2jpCzoWUdrKBeszAVzBbwzxlrHe1ZMacOwGbYrP
	 oCdrypDj8Sztg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6843060A81;
	Tue,  8 Dec 2026 04:36:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EBBFD95F
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D197580C98
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zz0_T-ZtdoZP for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 03:52:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2187880AA6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::82d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::82d; helo=mail-qt1-x82d.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=y1OiMXtr
Received: from mail-qt1-x82d.google.com (mail-qt1-x82d.google.com
 [IPv6:2607:f8b0:4864:20::82d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2187880AA6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 03:52:58 +0000 (UTC)
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-55d2d380f6aso41911901cf.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 19:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796701977; x=1797306777;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hiVwV2eooaCxsIuTo9rSJXxrTHuo0RoDWB4UWqE6Y2U=;
 b=y1OiMXtr6l3dcbOXhKxFJFG67/RcR4IekmzUMTgxHF6L8T/iKsEF6+BlmBY1PRBn5m
 2f82WDm5HZVaIn0nADxHQbw4ktbs/epdvmuc31FnG+m+AGWrpVvHr/hzdQk1kbIdGfgz
 phNtGAzEB2no3DVPVGjYp8Nnw5lSTSDDxyNFJHOVzxasKhbQbqrtYiH2Osfvoml7Htbb
 fuuNxClfg7G/pHVOVp0YF9RKjFnjEFpRAvG/b4F+2Tvy1h0FXrN+Q/QYURq/HMZ2iLZw
 U1yLkRSL9NqXWXbJcIJ3+1YuxezPe2zmsR/9cZR8Xp7sOo2ueXgOkY+HXsuK0Tpq7s+d
 SQLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796701977; x=1797306777;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hiVwV2eooaCxsIuTo9rSJXxrTHuo0RoDWB4UWqE6Y2U=;
 b=EpWQm/5PEpajB3wTIU1UtrGDPPRcd4hQRQdhQPlPnJSq9NBaZxLPKKS30KTskvw35l
 nbSLEYiRWs42pweZGxXsTbmlheix6ZkRJj3w6FmEBjPfxQeIwMqkpsZZ2aqIWvIPY1r1
 9MpE8NWYLKjV9cWq7s/UttDYdBX1+7rQy5sFKTA5BRMfsQt7polW/jBGT+a8uPwx4DrY
 0Ipw9hLE947GErsYUiuXvFKL816VVx02BqFuM0j1aM1Hi7xjTya17NXwaQhA8q5nXQHH
 3EQc5yni0MNpXdZFUq74wj5UGChpQCoTeDghXI4H3Sa2jVrcNOOHh6YTUUY07TA6ky0O
 blFA==
X-Gm-Message-State: APuU4Z+rusklh0IJdR1vli/MWhqupQvK6fqY0o2lR4qtpM61ShrspyKh
 MOVNcVlpbLgLF5zKox5ZRwDNOMOyAsD57LNkZZlZfBWYq7fh0OCbtJSRF9mXTxzCzGk=
X-Gm-Gg: AZFdTZcMgRBL0KrlBXWPOPrN7+dXa1FQeXq1qi0xrQMi7tsj/n/Lmh/jL3Sef4sdK1U
 xTHYBbgMMs9IDD3e3WN4KEp0xGOCOZKBvvisJoexYsKS7yxkWYWtwc2Agrm509mLvpMM9tXkiOU
 W5pyE9GojvJkvrvO98FeLbdLq4LwDNEDDCehMk1m6SV00dbsrNaitiY/+TtNtrUyHAJhUn9LsWw
 Lc+BUxusJTNcvQ2TW4ExyQq6kUgp95PDo9wdn9uG+C4QOE1N9YzMIfSI42tNuAXC8FmF4kmIswg
 s0GPCZxtnYnkngVrq7FcsvHJ93QZnOGdhYHyiRrtMYSG7NpASHkMSsHpApnl6XyhcqFofmrtIQK
 F5iJ7n87w6Hhg0kOGMI1g5IxD/fNbZbFf/1wPs6LN13wsYxs6FZpR8zTYvzawWblQNg4wwS0nkB
 ZOZNu2PjMe9w8zEjvF7isZqWn1EmJJimcMpiDpCbEkwOCrEpuk6peOceEuYPMlBzHabXrmMhTLI
 LNXrxsZ4+HlboE3hRyqYkrNQe4mr3Odw8M03OpC/s0hPr3ak9SUpp1Mcy6re7df1wvjcr40mZi8
 /idt5qcHrzQLTreuFBX28PmuK++L+VvvidKDKVO9BjUZOGEErj08ERnzbktFB6XbmQ2iC9fILff
 QGXEMgSj41tqMcazLdFXjwvseBdZMzhZMLSfRYRnhYcTpP4aCLGgzBQ64OGAZ/MRc4dP/PIRm5B
 N2gi8YLnUVnUS3a1BMpYHqQaUP3hU9ZFhWlRtP
X-Received: by 2002:a05:622a:4c87:b0:536:7bde:d29e with SMTP id
 d75a77b69052e-55e38d5c329mr175961951cf.35.1796701977470; 
 Mon, 07 Dec 2026 19:52:57 -0800 (PST)
Received: from MacBookPro14-2 (ool-944bab15.dyn.optonline.net. [148.75.171.21])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921e05972e8sm105206596d6.25.2026.12.07.19.52.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 19:52:57 -0800 (PST)
From: Shi Liang <dolphine1209@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: dario.binacchi@amarulasolutions.com, michael@amarulasolutions.com,
 trini@konsulko.com, james.hilliard1@gmail.com
Subject: [PATCH] mtd: rawnand: fix Toshiba 43 nm SLC detection on GoFlex Home
Date: Mon,  7 Dec 2026 22:52:49 -0500
Message-ID: <20261208035249.264075-1-dolphine1209@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 04:35:49 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Toshiba NAND on the Seagate GoFlex Home returns the ID
98 da 90 15 76 14 03 00. The TC58NVG1S3H entry matches the first
five bytes and bypasses Toshiba's extended-ID decoder, which
previously selected a 64-byte OOB and a 1-bit ECC requirement per
512 bytes. The five-byte match instead selects a 128-byte OOB and
an 8-bit ECC requirement per 512 bytes.

Add an eight-byte entry before the TC58NVG1S3H entry to restore
the correct geometry and ECC requirement for the GoFlex Home chip.

Fixes: 1dee9a4539b7 ("mtd: rawnand: add Toshiba TC58NVG1S3H")
Signed-off-by: Shi Liang <dolphine1209@gmail.com>
---
 drivers/mtd/nand/raw/nand_ids.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/mtd/nand/raw/nand_ids.c b/drivers/mtd/nand/raw/nand_ids.c
index 966972beca2..62ab77c0fdc 100644
--- a/drivers/mtd/nand/raw/nand_ids.c
+++ b/drivers/mtd/nand/raw/nand_ids.c
@@ -32,6 +32,10 @@ struct nand_flash_dev nand_flash_ids[] = {
 		{ .id = {0x98, 0xd1, 0x90, 0x15, 0x76, 0x14, 0x01, 0x00} },
 		  SZ_2K, SZ_128, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_512),
 		  2 },
+	{"Toshiba 43nm SLC 2G 3.3V 8-bit",
+		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76, 0x14, 0x03, 0x00} },
+		  SZ_2K, SZ_256, SZ_128K, 0, 8, 64, NAND_ECC_INFO(1, SZ_512),
+		  2 },
 	{"TC58NVG1S3H 2G 3.3V 8-bit",
 		{ .id = {0x98, 0xda, 0x90, 0x15, 0x76} },
 		  SZ_2K, SZ_256, SZ_128K, 0, 5, 128, NAND_ECC_INFO(8, SZ_512),
-- 
2.53.0

