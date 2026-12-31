Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40D4606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 11:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NptXxfeJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tfhRG0Ew
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DB7940643;
	Thu, 31 Dec 2026 11:05:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aJ2CxP3rioZq; Thu, 31 Dec 2026 11:05:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2087340629
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798715116;
	b=CwHxgDSNU6R7F5nFuQxdV1lmeKkw4keuzJplp6KL5q03K7XIbPp9/FkxVS4zxnR/qYF/
	 bjiHES3kQ6hg/wgbm3aE3PKsB5YIDni0//OlLckwudiyfHT9qQXaJYxm7KwFrxzJ9qaq8
	 81YPrzB6LFqUq6GcVekXM1Qf4vWCheIyIxbmVHHSSslFjm31AwgnwlDJNoY1xC3TUY4K9
	 LQBZUf9sA/4Ij21LCNV8JQ46YHkFC/zMsQ4Q+Ogwi4bpOQgMukQyvoNckksD2OLohCYQo
	 guaQFeA4A/LMVjNGDAm4HC0gQvgk4s3LKEBe9EnRNhdp34yHj0n8kvgrn/qiJBgvxoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798715116;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KULeEf3yrvl2zELpInac2BaXHPKm6g+gciatA4jWYQc=;
	b=opd6nlm6tkZdSmpI0S3PuqF8sl0KtYXPxp8A842rkN7CC+teGKwcaqkXJ+5om/9oGxUM
	 xp8d0issiB0A/5/8VYb6dgIWSam6GvtWHXLDNdN/IyQHxDRhWAD2LhhnsImKDmjS5kMmm
	 SY93S7lJD0/ZipuNuiN0tlEmY297Y9sY1UcnxZFm1FJ8w64dUTNxWZsz1LUOK9narv1Mf
	 Pn6YlzXgKuaueF82CAu24IndeqfpRkunksFYAcONvY7l4HrLqtJOs19q78JkmuhYh8GPO
	 Bvi75U5ypyFg0eXikbqraul36up9oMrgLZT29VQnCJC7pT3UwamCNgHEJn5GGFSX1OA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798715116;
	bh=KULeEf3yrvl2zELpInac2BaXHPKm6g+gciatA4jWYQc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NptXxfeJ3Rg0hv7lQdyqGPewSNhLE8huwMA8NNlag2+Voh/HihxdIFn35i12exw7b
	 1ictP7AiYlMDmJjlePi4AiUNcXsBwieZFpLitPw6E6ffpDJbzA8OISZHPPB2Hq5GXr
	 NoLqEenKxkId+ZuRseRTsk4xXsiZNDIbpLYImoJGvR1Es6GpsFePRX8nNwJ+A6Qy7b
	 ECxlhmUzQ86mR+rEweYmMlWE43rubWCdDxvfe8LSPFV5omsodqFZxFbHl9nTkVir9S
	 UKIHYh48StJvU9nMXEnEXYRPnqpkx2FRkefH0yQBvhDER9ruuHf/AJ9VY+xwUyYRUm
	 epMQoOB1IoN/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2087340629;
	Thu, 31 Dec 2026 11:05:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 17B0633E
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 152BA4018B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xTgVDZFJEn_H for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 11:05:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1F4894019B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=massimo.pegorer+oss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tfhRG0Ew
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F4894019B
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 11:05:10 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso68625835e9.3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 03:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798715109; x=1799319909;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KULeEf3yrvl2zELpInac2BaXHPKm6g+gciatA4jWYQc=;
 b=tfhRG0Ew/3II+h0Lw3H4JYU/qGQ58kYJ8kbjDZcNTrPU0xa/AdUYv1rjhycDAJP5q0
 dG4Kcg1JEHViNcfYfXrQd4thXIP2HN5TjXKGzcHo6L9mx7i2ZQN2CPwJ9Rj+W4r7KXPR
 SJ2UMBkIkCqXixxgEkPVwryStSkvoEacEAZio0/09CTRlRIsRCgehcge9khaFKpHYkIk
 YcwpvRGSlbXX0OCxN3uR9uGUgiyf7jhEofM4qgj44HApPEaAu4/jaSQdom28BqUb2Nke
 gHzC3yi3+8yrxPR1UDz8sSTlGCLQN0rRX5eLLi78+ABSeGeCxmxFluPcS5j6F1tyBjQj
 dU5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798715109; x=1799319909;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:sender:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KULeEf3yrvl2zELpInac2BaXHPKm6g+gciatA4jWYQc=;
 b=xI8TrFiZ7Bx0bU8V8R/z0mcaZLcmNPtILy40fBRn8BM3KnEL0ReslzMoC6uHYPShqD
 nUtVSrGMG4uPMrURcFAR7eqn6m/ciVdAiI1ryp8SSxiI0mfd8pU5cQUiUeGhQ/Nv/cqF
 Sa5Z7K2T1YZp1kWkL28/cgDb7jPWOWTtLm60eBgpKJ3n9fQK3euJepWk+1KOWAb2knBY
 CMrjeD5dTR0BKOYTzEQKyqSYwk6p54lhZiE+O0UvGkV8nmOgqS9JulvE48vrU03ExaBs
 MT0DeUT6gXvAGbCt6oS+Mn56lCtXNuEgm4OMH9HYv8/94/cJU6foFmocANOliB0wOK8U
 3msQ==
X-Gm-Message-State: AB4q+uEJd5NcLuDe3WfXPNOudUbvwb7VIm6bNoTJx1iemHQmGsy+LQNZ
 Hn9QmbKupqn80OAVxyITyaWZR2iQZFG5xXCocRtTVyQ8W0MeFKnZpfqw
X-Gm-Gg: AZFdTZduZBR/Z7k5aGYrDtpXqM45Q6RB2Qi2Ry8H0nlYZXT6cfgd2JsHIHoTbYSk1VH
 oRsoTF3ly86DS2me2KbqbkI63kQ9etR+kuHFA2v6L6GOu1FTzJXt6LVDeQoqBQWoxil+OOu8Abh
 FbqOsRg2SQYYG6E0l4ld+xIA2eUQWHR6MelWP0VIXFtJn0m5Zb7go3iuwkowF+w0EvogOs0Wzsw
 t8WirnbwAO9qnrFhsf9KVTa27HQHooH+mikq+2qeJQxUbFVRwZ1IKX6FcUpgAitMlSfju6wMZLX
 Fm+LNQglvKOFjoFUY9Jid6RrarasdglI9ZmWRBzi2H7+4CNHDPrsmHZT5f5OVANho58v7jYFR0H
 pY2ZQD2tlcnwiuN6oFiOC3reScGoO4lXGQVaSonLSe+mQIubB2oAvsJMQ99dDqoQX27o4UazbDm
 vyqZjogb1nTXzyxwvDCZkWz4gqlc+g+6lrQMvn0dVgP4foqtIM12kt9i16qou1ui3he95WbHbJl
 K2k2DJYvkHdxtOBnMvas3jwUxae3TAttF4lkvXJYSP9bvtTQjBq77QARdMSBPvB6qTCzJ9mDVxS
 YKoXzIwWGIucu76wPsXTDgwDd4AD/M7UTBFu51k57J4wcXWSia7jEvQDoaE+
X-Received: by 2002:a05:600c:3b0e:b0:4bf:4458:fe80 with SMTP id
 5b1f17b1804b1-4bf445902c7mr68932135e9.26.1798715108598; 
 Thu, 31 Dec 2026 03:05:08 -0800 (PST)
Received: from [127.0.1.1] ([151.71.179.72]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm1140929985e9.2.2026.12.31.03.05.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 03:05:08 -0800 (PST)
Sender: Massimo Pegorer <massimo.pegorer@gmail.com>
From: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
Date: Thu, 31 Dec 2026 12:05:04 +0100
Subject: [PATCH 1/3] block: legacy: Drop blk_{read,write}_devnum()
 functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-blkleg-v1-1-d621136318a0@gmail.com>
References: <20261231-blkleg-v1-0-d621136318a0@gmail.com>
In-Reply-To: <20261231-blkleg-v1-0-d621136318a0@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Jan Kehren <jan.kehren@emteria.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>
X-Mailer: b4 0.15.2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The blk_{read,write}_devnum() functions are no longer used anywhere in
the source tree. Drop them. This commit completes the previous commit
94a846298ed5 ("dm: blk: Drop blk_{read,write}_devnum()"), which already
dropped the functions declarations from the header file and the Device
Model based implementations, too.

Signed-off-by: Massimo Pegorer <massimo.pegorer+oss@gmail.com>
---
 drivers/block/blk_legacy.c | 35 -----------------------------------
 1 file changed, 35 deletions(-)

diff --git a/drivers/block/blk_legacy.c b/drivers/block/blk_legacy.c
index 7ef7115165b..0685cbe7fe1 100644
--- a/drivers/block/blk_legacy.c
+++ b/drivers/block/blk_legacy.c
@@ -220,41 +220,6 @@ struct blk_desc *blk_get_devnum_by_uclass_idname(const char *uclass_idname, int
 	return desc;
 }
 
-ulong blk_read_devnum(enum uclass_id uclass_id, int devnum, lbaint_t start,
-		      lbaint_t blkcnt, void *buffer)
-{
-	struct blk_driver *drv = blk_driver_lookup_type(uclass_id);
-	struct blk_desc *desc;
-	ulong n;
-	int ret;
-
-	if (!drv)
-		return -ENOSYS;
-	ret = get_desc(drv, devnum, &desc);
-	if (ret)
-		return ret;
-	n = desc->block_read(desc, start, blkcnt, buffer);
-	if (IS_ERR_VALUE(n))
-		return n;
-
-	return n;
-}
-
-ulong blk_write_devnum(enum uclass_id uclass_id, int devnum, lbaint_t start,
-		       lbaint_t blkcnt, const void *buffer)
-{
-	struct blk_driver *drv = blk_driver_lookup_type(uclass_id);
-	struct blk_desc *desc;
-	int ret;
-
-	if (!drv)
-		return -ENOSYS;
-	ret = get_desc(drv, devnum, &desc);
-	if (ret)
-		return ret;
-	return desc->block_write(desc, start, blkcnt, buffer);
-}
-
 int blk_select_hwpart_devnum(enum uclass_id uclass_id, int devnum, int hwpart)
 {
 	struct blk_driver *drv = blk_driver_lookup_type(uclass_id);

-- 
2.34.1

