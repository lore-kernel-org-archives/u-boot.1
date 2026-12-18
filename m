Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B2A606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 23:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u6iXD8o8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dx6DxAgf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98571411D6;
	Fri, 18 Dec 2026 23:52:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RL8yI9AesfxD; Fri, 18 Dec 2026 23:52:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E27B5411C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797637945;
	b=SH+sAzu+KizSfe2v2dxksHVzFvaM0yP87mw5e6G2182C3E7rvyTocdF5OTeR3LoMEABM
	 2ObI/ChSxnIlNWguyzbPvWRyjlyD2sZFaQgrGTmByJzo4HbU5SSDp+N8sOIXwJCJMlLya
	 BQWmG1mgw44er/HqLF8c8FmK2UbHlfCQSb4nTGJPGyecRyikcMjEcXNTA/yxTaKxbzU2g
	 UIyH6SqcSjudR6lxOY6d2R5uVjNmqRseg3f6aCF04DkhChev/tpPCO27yUKNPebLfrYyr
	 SsVEX7keKFDLTd2A75EqVybveW4mVBeHGkgGANMXYtJ7X4+1k/KaEKGA9ZaZBiBecQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797637945;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=S0wMyvUqpTLH9ccEycSS0N28gblnHfkBlB0qM0GvHwg=;
	b=Wn5O/dEM6bLG7hU9379MWM3WNrri0/BoH9s0ZiCbYJIwTE2lYA/tkx80xzCBF1QLRAt0
	 q2E8E4z+n+XHEFeJ4Sy5xC9d8jQgAxO12/2FAeGXK4X/VGwzODg9zAkY9UVsPRtty0dkP
	 ltr9ZL8PoGuVVODh7/SFDAz6n6vhrie4P5TM10/smQNCbZphIhXQB0auQUeAD2WvnCo/1
	 XHfNj9YrliJIE/OJwGi3qQqY1uOd/+kd2PoxV11/kHapMW0o0fKnI3NRY7sQtOINHM9BB
	 QGeIL1jHFEyUm/cOIGu5vujJuMq726LijBmqK1YwOkw2ewkrk+VXSTubM+s/xnzF8fQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797637945;
	bh=S0wMyvUqpTLH9ccEycSS0N28gblnHfkBlB0qM0GvHwg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u6iXD8o8Juy3TpdOwQsIZYy6jjFM5wK7qZXYsT6csrIU1MDNDP4E/lSq29Cneaie3
	 7Sfgc6j/p2l7eNcYVvOw0Qu3EDIzhxSandBtAOHB5LpAQPHNiwLymJpZevmToXpGJG
	 CUhG+W6bIkLv+ApHL4OfGBxbx/nXBnICJ+X2GqaoYsGw4hCyHh8pU8BigYj49titGy
	 hBCwBUz7gd8tzDzfA79xyfwa5EorKxC4MERRiF1uxe3Pf4ht36KNkeLZm0yh0LiO8v
	 mgIXfZOE782P4vpn5BDB/sqF/cN8iaLq01HWNbIznrUlKtjmJ8Zha05j/tHaOBpE04
	 xhW/lVMFp1ctw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E27B5411C4;
	Fri, 18 Dec 2026 23:52:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id CDE5030A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF8E8400F8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sb6I2q6N3sGu for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 23:52:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2265140070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=dx6DxAgf
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2265140070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:15 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71dfdc6c0a2so1517195eaf.2
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:52:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797637935; x=1798242735;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S0wMyvUqpTLH9ccEycSS0N28gblnHfkBlB0qM0GvHwg=;
 b=dx6DxAgf1kUcFZuHBrgHoz2pPzK3br9B2yuCzSZXE1xzg9tG54TrdSsUQW1BqbkblR
 VtPlZC66v5lW8V9o6kwPh+OdUhPPrZwpISw6VkTdkmM94sjjgGIAgh9YxfmLXdllMEOn
 ohML/4hyYKWzoi0hOHvTyoT7aMl31Ywz6rlspIJgtMSKZ5txPevJwjBOcRgxHP7vUzxI
 boQzH8sl9IrNcTS3KXoovsYYWhIvv0sGDBf+rx+LqC3TK54NGxRBiKlxTa06AqbuMzJ6
 17hpVpybgpW97x4SDIPd4g7LTuStmwpy5BtXB4J6uNzOLG03e9TXShcaPFReHcbtB52b
 +MpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797637935; x=1798242735;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S0wMyvUqpTLH9ccEycSS0N28gblnHfkBlB0qM0GvHwg=;
 b=jPff11Fm9qiqRZ3q9YXrjk6VK4p6El8inV9//wLEot2YXSKaqQZqGLXDHDdpqYAVgh
 Iq0FAR/ANk+oVUt0e5v/VIXcz1f04Dga6CuCUhRR6WmZEVkDm6/eWOl3GG7AdNlje5BH
 C8v9g4YQEu27bkRSPeojBGyqpxr9JvE+SLHzpsJaWIA+okjVY2Td6DEjCpt73jd+3NE6
 E31Qxao3pUo2kC+XF8wxxYJvlmW1sufZAslTTugrVF/LksH8Iws4bJzf9Lw71nPZ2vbK
 Ag2laL47U2ACxGN3Zgg3LL6KADZiTtDB3ZL8jNnWkfEKxjwDgfJH7y8+iD4KaoUnafgB
 to7A==
X-Forwarded-Encrypted: i=1;
 AL+hErHQXHysTQAN6QoR1demvXYi5nH6KA498DfhJOsdtU8oQVnnBJXqgQpICGMVitIk2SLigrPfjmE=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEIXrw71wNaWzjUY1ZEYMMHz50zCL1jN8DawuroYeFnGBoIDLpS
 5isVskH2ybO/M/4+14EUGQLqPrugUQBfMhXOTg5/6reIG5j/3vSXifosn5QNbDzm77k=
X-Gm-Gg: AZFdTZfpoDIUuf2uarCPUINkQ4Xq+iacGnEFV+H5+HtoYzMtrcZ3vM1+AP6JKTXRoQW
 SsMU8LNWrzMTm12PkTfRFcUUiUDhjDqOxx9pTPlCndUW73oxaC/PCu4Praznx/ymkqG5mQb2Yzc
 cxZAnlvNOtCpeumgq34JRYWl6JV4uUkLJTcTN/4nPYcHftdBCZMUFLDx9RCh7pPhFppfQcKTur2
 FxMHqx2Tx9yrH1MY733HwtzesbZ+rq/D0+kdu0vl40LeZUQ++4uB6Sl8RMmt0D4afMo/g7IPcAF
 5aT7oVHzQOddVRFz+fOcMmhtkr5MjBAvjz+vPKQgpqoX2z/HYiM4vK8s3TNk6tOpC76bs0oplxb
 po6thrLzd3In1iu8afMM2jFTxDynHp3Nlw6Jfc8xxYoVSGvZuvzyQ8PHrH4nyOpwSG4XXeuTGz0
 fTkFTxIdYh7oyxJu+NjYf7mqUH866VO/m8fwH/QiZVEt6ZC2jywCzMDpm7qtk9X31XLaUqSCIMc
 p0jVpVrLEB41J5sxs8dY79a9+VkHMvqOW5amOwTtUsjG09gZU/A8gU6yxwPvxzR08G+tPRlf3bd
 qA6DRCmNNQLWOWaz0wm0WD7Tdz3xhkdyuYbj8PNd8PIrWyNqw0TJMmadqfbZWQ+o/2C8Fd3uyi5
 I
X-Received: by 2002:a05:6820:1791:b0:724:6236:8339 with SMTP id
 006d021491bc7-725da69d46dmr5030880eaf.68.1797637934938; 
 Fri, 18 Dec 2026 15:52:14 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e5827905fsm236235eaf.0.2026.12.18.15.52.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:52:14 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 18 Dec 2026 17:51:44 -0600
Subject: [PATCH 4/4] clk: mediatek: name void and same-block parents in clk
 dump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mtk-clk-mux-index-check-v1-4-5923f0b60818@baylibre.com>
References: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
In-Reply-To: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
To: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>
Cc: Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 u-boot@lists.u-boot-project.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1233; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=WP7PVICbbaewDeyzubRYWYZrT34W7zejR9vJfGMBI9A=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrJcckeEEoG+p/YHqq66IaaB9kK1896sIztlwVI
 SQHulZwNueJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayXHJBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/A9PoH/iBMwVOlXK0yZD/cwBPnyHvlsqqBQaHoGIccwoK
 kdsGcf4Plb/dYbHAyXKHQBZ6ZQfQ3bVSBZiddLhFP4wIToCP4/x30t+a50aEiLGJU55IQ9XhrDR
 xDu40UxMUYz+ZsHxe4x8kPQBWdSYngcicL/UNabf9EK95M8WWo1km//TFaP8r4flv5x5CjFjKom
 eGn2FvvGtCshmeyHTmBT26CTQuXnFsRFj+puIeB0ynKBsScJNihrRa1tB24oaoJleqKxvkIBcmG
 XIvTX7SgFQ+3Ib6KWpeMTit0B2nno3HwUQqGzb/Q7EzzaKB4djoC9DOgAYz92xMhGavEA4l1Cy7
 ZADI=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Print VOID_PARENT as "void" and a parent without a CLK_PARENT_* type as
"self-<id>" in clk dump, instead of "default-<id>" for both.

A parent without a type used to be looked up by rules that depended on
the clock tree, so "default" was the only fitting name. Now every parent
in another block has an explicit type, which leaves only two cases: a
clock in the same block, or VOID_PARENT for an input that the driver does
not implement.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/clk/mediatek/clk-mtk.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 799eb9393ea..e7269cf8bf4 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -406,7 +406,14 @@ static void mtk_clk_print_parent(const char *prefix, int parent, u32 flags)
 		parent_type_str = "ext";
 		break;
 	default:
-		parent_type_str = "default";
+		/* VOID_PARENT: an input the driver does not implement */
+		if (parent < 0) {
+			printf("%svoid", prefix);
+			return;
+		}
+
+		/* No parent type: a clock in the same block */
+		parent_type_str = "self";
 		break;
 	}
 

-- 
2.53.0

