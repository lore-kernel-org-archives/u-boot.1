Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8593B606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 23:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cJ1NPV1d;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gw82XHQ3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 632B461047;
	Fri, 18 Dec 2026 23:52:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id edfPUEGEZIsT; Fri, 18 Dec 2026 23:52:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B20B61010
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797637940;
	b=c5GnkcTLjYGrrFkH/kZjlfAm8s8xOKetYZvofFHfzN2yMiR3vQhHPNpn5OPdRuf6mIpM
	 WlXZcV6QZ1xu/+ZFtbHqULxMMHRK4pX7bXE/TBncUpJg7VPiJDxYcPWqzkPDA+wcIM96q
	 qpO03iM9m1sZwiI/JxrH0r7REn7EPlqbwRbGtsSpyXwg5m1yFbjsNPGGTUBZ+hqDFKFda
	 758Wy/hSyo2tFSe9IAt78x4iGqhYivgJXqx9U+AsibbrJB82JL5spPkK3fioX1X7tdYZI
	 Q/qWjiczlk5Lw4iyDEhQ+eHb25LJD+ovXqaAnfTadP+SLSWqnTHdi6SRIDYoZnfGyhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797637940;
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
	bh=WG6OZCmJRFJ6p9cfbeS6bQ6p+mnOXe12EnYHVxwa+4w=;
	b=LYxu40r6ApZZ0NeNxgqfV9pp9YkBfXVkhCR/o4sxxSNwrmg+SdzV/s1TT4huptuB6id3
	 79SM1dc2k+ppB4cCYEnYrSWF2txOYR3ybCzkf36GZdQUQrKQhk3CL4TWqTLJmU5wcVpLy
	 dPaNWkR/dFG56oWja/sw73uJPNvhsDib8q84wVAg97AO4HoJajI/6e0LHuwqd+g96zKPZ
	 5GnEaAiky1qGbOWcS+UrvNFIduvNew3pfQUllJleK7P5RaqphxBf8pdiOkkA5hzhi40zF
	 Q5rJY32/JI+Q5vbLaK1V/5gOFPctnbtgA6RpZQOX8ZxR8trof9P0kT4UZAn+yvlTbfQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797637940;
	bh=WG6OZCmJRFJ6p9cfbeS6bQ6p+mnOXe12EnYHVxwa+4w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cJ1NPV1dJEexix4dgb/uOlmV4yzekTjJr/gGlayx/IdBl2L3JLNJu6iXqXK35NuyW
	 E3vPhrHNHgh0mxyDLD0x3uE2VbzY28Vm51ZzflZBwQbQSqyBFGVzh3u4Czw5P1shf6
	 2183K9tngwBseCSB++AxkJ6cvMGCIwyB0YjGiQ9jsd2o6uNWdvhy7oK9i9ckyV7GT2
	 iu1bjmn08u24dBYCAWq1rwquJAQ+hw2G4MpGSoyAIore+sQmHzGOCGtdVaDmFSPq2Z
	 q0tK/03X+1RYt4p2P5qyea2qFKyVqu2r6u5z4iTA6G4K8zkqk3Le3bWovxpCFpvdb7
	 24+ByQS9TEhaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B20B61010;
	Fri, 18 Dec 2026 23:52:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D901D199
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D5323400F8
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mYYcCcDp6fIp for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 23:52:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2F2E540070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2f; helo=mail-oo1-xc2f.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=gw82XHQ3
Received: from mail-oo1-xc2f.google.com (mail-oo1-xc2f.google.com
 [IPv6:2607:f8b0:4864:20::c2f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2F2E540070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:13 +0000 (UTC)
Received: by mail-oo1-xc2f.google.com with SMTP id
 006d021491bc7-721a72788bcso922802eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797637933; x=1798242733;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WG6OZCmJRFJ6p9cfbeS6bQ6p+mnOXe12EnYHVxwa+4w=;
 b=gw82XHQ3A+vVKHbC3P6w9vEIiXRGNGyon47SLH/9FhrLQNnWarnH7kOBKCaO17JeQ7
 zkCVgpW6X4wTNUwKw0b4v/cK0WMfOOp0wIpjDjxXAbIUK4sBiPBSgFG5h8r7/q8euOzz
 ueX2zalbsnl8arvHqfXH9RYltgdUqK9Jzwr7/4i7ZMqqSxPiu7KYZbvXM673CifrQPaC
 UX3603Me6RnHn4iI2yxtnFgSCDoYpS2TmaW/lcFQw6Jhbp/9Y4aycZ7TXtMwacNgrsKV
 nwWUDXVjb1mjfLChrVSxxJqZ/TU08RpFHrerP6CMyDr+nob8GbaiJF96fp/T8TTI5vrd
 trlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797637933; x=1798242733;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WG6OZCmJRFJ6p9cfbeS6bQ6p+mnOXe12EnYHVxwa+4w=;
 b=1yL8K/PEIlQ7AurggT8ma+9MRc6uk+JKoAekPb9hWt3isGJ3aAhQK+/O6KPN6i9IiR
 FUEVcrOu7fFFfdVOHUFHJ1mmuvq3zVOtDvNtfFdPgT/msTGyS46OzTOytjuMKuEQfgqj
 MU5Z5gmyR2u6LRkraB5VxemR2vx9kpDJ5dBcgI7Aqq9p7WWMAYqtaVnjV6ngysTsrLvv
 FADGzjMAEiCFg+xvy6lnUs4wp1W79StOe/FcY2R3jeM+GROA/whrS5+tYOl1Xt64dx9A
 3jwdRAWLV9MiBAApg9P04f43G/fsJucM/fsh8uYY4DyjuhgBciseIvqcQOsEW6K3Wvww
 JGpw==
X-Forwarded-Encrypted: i=1;
 AL+hErG/OlcELVqeScbXpNVvhJp5n2y/km1D3Anxwm26+xEeum5RJkrx/U3VQzDw9QL5jOa38Hc3R5Q=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEo3NFkd6J8uCOfr/drMMbH3ITHwGoZKUrElWcr9S70uAVBsq8P
 WCHR8N1GLASXYATLTQjDvxnCJkZMKzVaXm3dAHD0xLZTWz90lMVvteTYK1rWlBs9GR4JcXBBtIZ
 4Covu27Q=
X-Gm-Gg: AZFdTZc8cHN4AXo4s0t/XjF+WtlD+T+BlPD8fKxKeSjHC0tIAY+cGKLLmLca5OHKOCN
 Qalokg+mZFDlFLELm0DdCyipY3TpIaUXK5w+nX/OHgnygvCNl22Q4+csMIsG9DbgpNuQrc3+jEG
 y5tMvA6Ex9wOT1Ean7UGPYclGlM4LywgHV75ru5axScZeKUrUPvqfqwIF5B/LmRYNi1hVvOSEJ7
 GUwCgAbLv3qNTy5lVNkiUSsspuqtXcp2Tm7/xfg3TM6YMHuYTIx1yYoX7dAxufcQIAsrA6rvD2h
 FyaalbAnVOQEMxALfBg890KdAnEPc5EdAGTFgaPcIpnmHqukuqpjkEcf6XMWN7FcIbtSuR7dToo
 pn5d/6TbzTg5J0tg+ZQGL+twunkm5kLp05+/DyUFOeOKoWDNqidDR4ayK+Bua2cvcQyGNc+L8Jq
 z8c8LnfY2fQALaJ3MkclCq8he391vuFeNwd3huXJL0J51dQZhIgV9nsiDWp2PRIcW+Rk37f35op
 NTgQT2tpCDOn5Glf47w7qosLtassU+QKK5FuJxI4NDxCVSTU96kl7sRuk0VMjzjI/pkPxQuDpp+
 cSJrB2jF7xq/EPg/8RPPghPUsccCnw4g8sQAUDTpl48Z6k9rkfJj8as=
X-Received: by 2002:a05:6820:458:b0:723:7b11:8f7d with SMTP id
 006d021491bc7-725d6f0618amr4101017eaf.75.1797637932978; 
 Fri, 18 Dec 2026 15:52:12 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e5827905fsm236235eaf.0.2026.12.18.15.52.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:52:12 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 18 Dec 2026 17:51:42 -0600
Subject: [PATCH 2/4] clk: mediatek: reject negative clock IDs before the ID
 map lookup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mtk-clk-mux-index-check-v1-2-5923f0b60818@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1033; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=iqsJLtMEKAaG58mKO6u+YHbEJdgZRa8laYmDXSBSlcw=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrJccaH2GgA//hjHuwprMUzIWDYdbdjWe5KF+ka
 jlNzNjCK7OJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayXHGhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/Aur0H/1SICBd7h+D/7ZdETlIfd5EEGStKz/LjyoM5Foo
 ZgP0ffRPh81W19DPUzcsN0Djl73IG1+Kuzycn63MOI1keOtFFqxNettIfywV4tUuZE40CevKHAu
 w51yEBQsmMpu35FYwYsOC6HA0YNC5SoPFCKOvuyHgjiGXfbJ7hDYwykir7EcQjoX2GxAdGwt7/C
 Wtw7d88L6JNOjC3iuq7JVEK4R76dsh61qu/bNxmYNyC0m2qWGybQ/06ArCOAv4K949O8z8f03bN
 wQzNQ3aMk80Fhxh30Hk8cVyYz4XDTXz4KbrIaN7ahajt+GB8GGN88Ul82WcMRdEoA8mMf5Gzant
 J7Bo=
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return -ENOENT from mtk_common_clk_of_xlate() for a negative clock ID
before it is used to index id_offs_map, instead of reading before the
start of the map.

A negative ID reaches this function when a mux parent lookup resolves
VOID_PARENT (or from a devicetree clock specifier of 0x80000000 or more).

Fixes: b1358915728b ("clk: mediatek: add of_xlate ops")
Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index b5c2a499a5f..696ff46ef4e 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -110,7 +110,7 @@ static const int mtk_common_clk_of_xlate(struct clk *clk,
 
 	/* Remap the clk ID to the one expected by driver */
 	if (tree->id_offs_map) {
-		if (id >= tree->id_offs_map_size)
+		if (id < 0 || id >= tree->id_offs_map_size)
 			return -ENOENT;
 
 		id = tree->id_offs_map[id];

-- 
2.53.0

