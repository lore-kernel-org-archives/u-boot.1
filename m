Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B55606A333
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0i56xdUN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc header.a=rsa-sha256 header.s=zmail header.b=ZZuO2mUv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A310B407CD;
	Mon,  7 Dec 2026 18:10:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XYE7MQuiIEf2; Mon,  7 Dec 2026 18:10:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E52B840800
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667018;
	b=kCYzVJBPSPdpI7Oc0kp27mvtxVwkEAC8MamjTP7dJ9kljdvClVyHvUgT2EV6c+36hokd
	 Yd0fh7fhCGce4fJ3qLjnuulT0gkqu7Mm9Arvs5aa/xvsinQVGXkLo9Mkmx4Q4mmELTBku
	 +8p8yQl3WBwinP7uxmJO+v75fE6dfQ6u3bs4vE7WPFfeaMgEKggT7Osue8Nbq0jgUqeml
	 f3AD13oowiNMSzIlV7MBl07fgsAdpbhNK41yg5Vk741bCQWQ5JBs+31A7JxkxV6g7/0ST
	 TJQbwCgXrD3A6orO7zzXVwdskZ1RolflSP1jYALfV5umaY+xO4iXP9uClA6et7rbXwQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667018;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zL9U4DntJbuf3ccIgzJECw6RKEvSxDEhdDVTLXh02mI=;
	b=BJ8LNgxtOdHd4Hr4pYEc4xQbWWywZkkNAVLWKJTHLmNN8DnN5ByOB+Jvc+sn2At6/hwj
	 DlgD2Ot4K6xyj1nsSpMsH5resO4wxHQ1OAiRed8kN5D5Au7E6mk65IC1fjQSdMGtQ092i
	 40v71wO6FHRMO6OU6yPgkvwxJ+A0gJSaX0im0o9tWyZ5rwbqXOLfEesDT+fM70eh5+EOK
	 Elmmd5lMoGwboSDHWb9AVHnKaq2ItP3DL59lINgT7Ifs5JpBAor4eVffmJ5QkiicDOkuv
	 AacuK0TjGe4iYznCkLv0MCUSQkGTgXZmgSmTHNJbv/4NXDB14Wh69CmVfWs/WC6GZAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667018;
	bh=zL9U4DntJbuf3ccIgzJECw6RKEvSxDEhdDVTLXh02mI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0i56xdUNgMdKuAWMqKAEdlVqBxzYpbaT0PArHxZzkZhBfy/GRltaeQAx1p9wYncEW
	 L0SUTnh3meQQj9m/klhJxLRKGQIHQxOP00p53/y7aglazKwAmQBH0Eli68AWKQBRXM
	 obkSJ4PAa+JE8q/mzMF2YJusl8DSP3tGNmpKeLGyOV08CSXxNtcxv76CHiLkJexJcU
	 Lhgegvl3sTx6ln9sjnn23Gh6vqJRI+UH4Ypxz73d963NaGYXFRjrV4X5fTDQvqo7sZ
	 TV6OUf7ahKvZ0KbwE56i3rWp8t6xrlKaDKh1x/Sg9Y50CUFxseFE19ukKH6bLUUV9q
	 Kv8smOfthzIeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E52B840800;
	Mon,  7 Dec 2026 18:10:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B16225C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:10:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0147780F4C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:10:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tVNYlS26e4_D for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5792280E54
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.180.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.180.15;
 helo=sender6-op-o15.zoho.com; envelope-from=me@ziyao.cc; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=ziyao.cc
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=ziyao.cc header.i=@ziyao.cc
 header.a=rsa-sha256 header.s=zmail header.b=ZZuO2mUv
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com
 [165.173.180.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5792280E54
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:10:14 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=ZZuO2mUv6wEqS1IAjI7xrtgH2t1ay4RJHoU23b2AZDzdHzustD5dSrvzUzIorbMLOxhF164v45fq0VdT6+YlSa/OKwWeubVeI6KmRKWaKlCh9NmE3L8H391eEGdQS5NO+IOOYootY1eM7YvMpLj9NKgHsez9bVFFJtFnqIZ+P+8=;
 c=relaxed/relaxed; s=zmail; d=ziyao.cc; v=1;
 bh=zL9U4DntJbuf3ccIgzJECw6RKEvSxDEhdDVTLXh02mI=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796667006802284.2629679529417;
 Mon, 7 Dec 2026 10:10:06 -0800 (PST)
From: Yao Zi <me@ziyao.cc>
To: Tom Rini <trini@konsulko.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Simon Glass <sjg@chromium.org>
Subject: [PATCH v8 12/20] board_f: Add LoongArch path of mon_len calculation
Date: Mon,  7 Dec 2026 18:07:52 +0000
Message-ID: <20261207180800.860744-13-me@ziyao.cc>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207180800.860744-1-me@ziyao.cc>
References: <20261207180800.860744-1-me@ziyao.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gd->mon_len is calculated in the same way as SH and RISC-V.

Signed-off-by: Yao Zi <me@ziyao.cc>
Reviewed-by: Simon Glass <sjg@chromium.org>
Acked-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---

New patch since v4, to ensure U-Boot correctly reserves its own space
for relocation, even without SYS_MONITOR_BASE enabled through
MTD_NOR_FLASH.
---
 common/board_f.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/common/board_f.c b/common/board_f.c
index 2f26b4644cae..22650d9d003c 100644
--- a/common/board_f.c
+++ b/common/board_f.c
@@ -292,7 +292,7 @@ static int setup_mon_len(void)
 	gd->mon_len = (ulong)_end - (ulong)_init;
 #elif defined(CONFIG_NIOS2) || defined(CONFIG_XTENSA)
 	gd->mon_len = CONFIG_SYS_MONITOR_LEN;
-#elif defined(CONFIG_SH) || defined(CONFIG_RISCV)
+#elif defined(CONFIG_SH) || defined(CONFIG_RISCV) || defined(CONFIG_LOONGARCH)
 	gd->mon_len = (ulong)(__bss_end) - (ulong)(_start);
 #elif defined(CONFIG_SYS_MONITOR_BASE)
 	/* TODO: use (ulong)__bss_end - (ulong)__text_start; ? */
-- 
2.56.0

